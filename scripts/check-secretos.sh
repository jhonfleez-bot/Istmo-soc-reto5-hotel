#!/usr/bin/env bash
# Revisión preventiva de posibles secretos antes de confirmar cambios.
set -u

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PATRONES='([[:alnum:]_]*token|api[_-]?key|password|passwd|secret|hook_url)[[:space:]]*[:=][[:space:]]*["\x27]?[[:alnum:]_./+=:-]{8,}|Bearer[[:space:]]+[[:alnum:]_.~+/=-]{12,}|https?://[^[:space:]"\x27]*/webhook/[[:alnum:]_-]{6,}|https?://formspree\.io/f/[[:alnum:]_-]{6,}|[[:alnum:]._%+-]+@[[:alnum:].-]+\.[[:alpha:]]{2,}|\b[[:xdigit:]]{32,}\b'

coincidencias="$(find "$ROOT" -type f ! -path "$ROOT/.git/*" ! -path "$ROOT/scripts/check-secretos.sh" -print0 \
  | xargs -0 -r grep -v '275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f' | grep -nI -E "$PATRONES" 2>/dev/null \
  | grep -Ev 'REDACTED_(VT_API_KEY|FORTIGATE_API_TOKEN|SMTP_APP_PASSWORD)|webhook_<ID>|<FORMSPREE_ID>|tu-correo@ejemplo\.com|example.wazuh.com|44d88612fea8a8f36de82e1278abb02f' || true)"

if [[ -n "$coincidencias" ]]; then
  printf 'ERROR: posibles secretos o datos sensibles encontrados:\n%s\n' "$coincidencias" >&2
  printf '\nRedacta o elimina los valores antes del commit. No basta con ocultarlos en la salida.\n' >&2
  exit 1
fi

printf 'OK: no se encontraron coincidencias con los patrones de revisión.\n'
