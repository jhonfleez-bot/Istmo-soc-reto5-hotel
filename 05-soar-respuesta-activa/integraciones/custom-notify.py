#!/usr/bin/env python3
import sys
import json
import urllib.request

ENDPOINT_URL = "https://formspree.io/f/<FORMSPREE_ID>"

with open(sys.argv[1], "r") as f:
    alert = json.loads(f.read())

rule_id = str(alert.get("rule", {}).get("id", ""))
if rule_id not in ("100103", "100104"):
    sys.exit(0)

level = alert.get("rule", {}).get("level", "")
desc = alert.get("rule", {}).get("description", "")
src_ip = alert.get("data", {}).get("src_ip", "N/A")
shasum = alert.get("data", {}).get("shasum", "N/A")
ts = alert.get("timestamp", "")

payload = {
    "email": "tu-correo@ejemplo.com",
    "_subject": f"[SOC] Alerta {rule_id} - IP {src_ip}",
    "regla": f"{rule_id} (Nivel {level})",
    "descripcion": desc,
    "ip_atacante": src_ip,
    "sha256": shasum,
    "fecha_hora": ts,
}

req = urllib.request.Request(
    ENDPOINT_URL,
    data=json.dumps(payload).encode("utf-8"),
    headers={
        "Content-Type": "application/json",
        "Accept": "application/json",
        "User-Agent": "Wazuh-Custom-Notify/1.0",
    },
    method="POST",
)

with urllib.request.urlopen(req, timeout=15) as resp:
    if resp.status not in (200, 201, 202):
        raise RuntimeError(f"Respuesta HTTP inesperada: {resp.status}")
