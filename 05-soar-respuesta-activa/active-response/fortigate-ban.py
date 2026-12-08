#!/usr/bin/env python3
import os, sys, time, json, ssl, urllib.request, urllib.error
from datetime import datetime, timezone

FG_TOKEN = os.environ.get('FORTIGATE_API_TOKEN', 'REDACTED_FORTIGATE_API_TOKEN')
FG_URL = f'https://10.0.10.1/api/v2/monitor/user/banned/add_users?access_token={FG_TOKEN}'
LOG_FILE = '/var/ossec/logs/active-responses.log'

def log_msg(text):
    with open(LOG_FILE, 'a') as f:
        f.write(f'{datetime.now(timezone.utc).isoformat()} fortigate-ban: {text}\n')

try:
    raw = sys.stdin.readline()
    if not raw:
        sys.exit(0)
    msg = json.loads(raw)
    if msg.get('command') != 'add':
        sys.exit(0)

    alert = msg.get('parameters', {}).get('alert', {})
    src_ip = alert.get('data', {}).get('src_ip', '')
    if not src_ip or src_ip.startswith(('127.', '10.0.10.')):
        sys.exit(0)

    lock_file = f'/tmp/fg_ban_{src_ip}.lock'
    now = time.time()
    if os.path.exists(lock_file) and (now - os.path.getmtime(lock_file)) < 60:
        sys.exit(0)
    with open(lock_file, 'w') as lf:
        lf.write(str(now))

    payload = json.dumps({'ip_addresses': [src_ip], 'expiry': 300}).encode('utf-8')
    ctx = ssl._create_unverified_context()

    for attempt in range(2):
        try:
            req = urllib.request.Request(FG_URL, data=payload, method='POST')
            req.add_header('Authorization', f'Bearer {FG_TOKEN}')
            req.add_header('Content-Type', 'application/json')
            with urllib.request.urlopen(req, context=ctx, timeout=5) as resp:
                log_msg(f'BLOQUEO EXITOSO en FortiGate para IP {src_ip} (HTTP {resp.status}, expiry=300s)')
                sys.exit(0)
        except urllib.error.HTTPError as he:
            if he.code == 429 and attempt == 0:
                time.sleep(2)
                continue
            log_msg(f'ERROR HTTP {he.code} en FortiGate para {src_ip}: {he.reason}')
            sys.exit(0)
except Exception as e:
    log_msg(f'ERROR inesperado en fortigate-ban: {e}')
