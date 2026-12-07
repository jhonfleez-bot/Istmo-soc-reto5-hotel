#!/usr/bin/env bash
# Revisión preventiva de posibles secretos antes de confirmar cambios.
set -u

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
# Detecta asignaciones plausibles de secretos, tokens Bearer, URL de webhook no
# reemplazadas, direcciones de correo y cadenas hexadecimales largas.
PATRONES='(api[_-]?key|access[_-]?token|password|passwd|secret|hook_url)[[:space:]]*[:=][[:space:]]*["\x27]?[[:alnum:]_./+=:-]{8,}|Bearer[[:space:]]+[[:alnum:]_.~+/=-]{12,}|https?://[^[:space:]"\x27]*/webhook/[[:alnum:]_-]{6,}|[[:alnum:]._%+-]+@[[:alnum:].-]+\.[[:alpha:]]{2,}|\b[[:xdigit:]]{32,}\b'

# Se analiza el árbol de trabajo (incluidos archivos ignorados como .env), pero
# no el directorio Git ni este propio script. Los patrones documentados con
# placeholders explícitos se filtran para que no sean falsos positivos.
coincidencias="$(find "$ROOT" -type f ! -path "$ROOT/.git/*" ! -path "$ROOT/scripts/check-secretos.sh" -print0 \
  | xargs -0 -r grep -nI -E "$PATRONES" 2>/dev/null \
  | grep -Ev 'REDACTED_(VT_API_KEY|FORTIGATE_API_TOKEN|SMTP_APP_PASSWORD)|webhook_<ID>' || true)"

if [[ -n "$coincidencias" ]]; then
  printf 'ERROR: posibles secretos o datos sensibles encontrados:\n%s\n' "$coincidencias" >&2
  printf '\nRedacta o elimina los valores antes del commit. No basta con ocultarlos en la salida.\n' >&2
  exit 1
fi

printf 'OK: no se encontraron coincidencias con los patrones de revisión.\n'
