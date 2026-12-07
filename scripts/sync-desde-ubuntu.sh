#!/usr/bin/env bash
# Copia los archivos de trabajo documentados desde Ubuntu al repositorio.
# No copia .env ni sobrescribe destinos existentes. Las fuentes faltantes se omiten.
set -u

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CONTAINER="single-node-wazuh.manager-1"
WARNINGS=0

copy_file() {
  local source="$1" relative="$2" target="$ROOT/$2"
  if [[ ! -f "$source" ]]; then
    printf 'AVISO: no existe la fuente; se omite: %s\n' "$source" >&2
    WARNINGS=$((WARNINGS + 1))
    return 0
  fi
  mkdir -p "$(dirname -- "$target")"
  if [[ -e "$target" ]]; then
    printf 'AVISO: destino ya existe; no se sobrescribe: %s\n' "$relative" >&2
    WARNINGS=$((WARNINGS + 1))
    return 0
  fi
  cp -p -- "$source" "$target"
  printf 'Copiado: %s -> %s\n' "$source" "$relative"
}

copy_docker_file() {
  local source="$1" relative="$2" target="$ROOT/$2"
  if ! command -v docker >/dev/null 2>&1; then
    printf 'AVISO: no se encuentra docker; se omite docker cp de %s\n' "$source" >&2
    WARNINGS=$((WARNINGS + 1))
    return 0
  fi
  if [[ -e "$target" ]]; then
    printf 'AVISO: destino ya existe; no se sobrescribe: %s\n' "$relative" >&2
    WARNINGS=$((WARNINGS + 1))
    return 0
  fi
  mkdir -p "$(dirname -- "$target")"
  if docker cp "$CONTAINER:$source" "$target"; then
    printf 'Copiado desde %s: %s -> %s\n' "$CONTAINER" "$source" "$relative"
  else
    rmdir --ignore-fail-on-non-empty "$(dirname -- "$target")" 2>/dev/null || true
    printf 'AVISO: falló docker cp de %s:%s\n' "$CONTAINER" "$source" >&2
    WARNINGS=$((WARNINGS + 1))
  fi
}

copy_directory() {
  local source="$1" relative="$2" target="$ROOT/$2"
  if [[ ! -d "$source" ]]; then
    printf 'AVISO: no existe la carpeta fuente; se omite: %s\n' "$source" >&2
    WARNINGS=$((WARNINGS + 1))
    return 0
  fi
  mkdir -p "$(dirname -- "$target")"
  if [[ -e "$target" ]]; then
    printf 'AVISO: destino ya existe; no se sobrescribe: %s\n' "$relative" >&2
    WARNINGS=$((WARNINGS + 1))
    return 0
  fi
  cp -a -- "$source" "$target"
  printf 'Copiada carpeta: %s -> %s\n' "$source" "$relative"
}

printf 'Repositorio destino: %s\n' "$ROOT"
printf 'Antes de confirmar cambios, elimina o redacta secretos y ejecuta scripts/check-secretos.sh.\n\n'

# Cowrie: configuración y orquestación del host.
copy_file "$HOME/laboratorio/cowrie/docker-compose.yml" "honeypot-cowrie/docker-compose.yml"
copy_directory "$HOME/laboratorio/cowrie/etc" "honeypot-cowrie/etc"

# Wazuh: archivos ubicados en el host Ubuntu.
copy_file "$HOME/laboratorio/wazuh-docker/single-node/docker-compose.yml" "04-siem-wazuh/docker/docker-compose.yml"
copy_file "$HOME/laboratorio/wazuh-docker/single-node/config/wazuh_cluster/wazuh_manager.conf" "04-siem-wazuh/config/wazuh_manager.conf"

# Wazuh: archivos internos del contenedor manager.
copy_docker_file "/var/ossec/etc/ossec.conf" "04-siem-wazuh/config/ossec.conf"
copy_docker_file "/var/ossec/etc/rules/local_rules.xml" "04-siem-wazuh/rules/local_rules.xml"
copy_docker_file "/var/ossec/etc/lists/ioc-atacantes" "04-siem-wazuh/lists/ioc-atacantes"
copy_docker_file "/var/ossec/active-response/bin/fortigate-ban.py" "05-soar-respuesta-activa/active-response/fortigate-ban.py"
copy_docker_file "/var/ossec/integrations/custom-notify.py" "05-soar-respuesta-activa/integraciones/custom-notify.py"

# Shuffle: nunca sincroniza .env; el archivo de exportación se indica explícitamente.
copy_file "$HOME/laboratorio/Shuffle/docker-compose.yml" "05-soar-respuesta-activa/shuffle/docker-compose.yml"
if [[ -n "${SHUFFLE_WORKFLOW_EXPORT:-}" ]]; then
  copy_file "$SHUFFLE_WORKFLOW_EXPORT" "05-soar-respuesta-activa/shuffle/Wazuh-shuffle-soar-export.json"
else
  printf 'AVISO: define SHUFFLE_WORKFLOW_EXPORT con la ruta del export sanitizado si deseas copiarlo.\n' >&2
  WARNINGS=$((WARNINGS + 1))
fi

# Netplan puede tener varios YAML; se copia solo cuando no exista el destino.
shopt -s nullglob
netplan_files=(/etc/netplan/*.yaml /etc/netplan/*.yml)
if ((${#netplan_files[@]} == 0)); then
  printf 'AVISO: no se encontraron YAML en /etc/netplan/.\n' >&2
  WARNINGS=$((WARNINGS + 1))
else
  for source in "${netplan_files[@]}"; do
    copy_file "$source" "01-dmz-segmentacion/ubuntu-pbr/netplan/$(basename -- "$source")"
  done
fi
shopt -u nullglob

printf '\nSincronización terminada. Avisos/omisiones: %d.\n' "$WARNINGS"
printf 'No se sincronizan .env, registros de Cowrie ni salidas CLI de FortiGate; estas últimas deben recopilarse manualmente con los comandos indicados en sus README.\n'
