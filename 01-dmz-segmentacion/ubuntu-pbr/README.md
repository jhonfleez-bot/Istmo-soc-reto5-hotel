# PBR en Ubuntu y Netplan

## Archivos esperados

No se crea ni se modifica ningún archivo de Netplan en este repositorio. Se admitirá una copia sanitizada de los YAML reales únicamente si se añaden manualmente desde Ubuntu.

RUTA DE ORIGEN: `/etc/netplan/*.yaml`

Comando exacto para copiar desde Ubuntu:

```bash
mkdir -p 01-dmz-segmentacion/ubuntu-pbr/netplan
for f in /etc/netplan/*.yaml; do
  cp -p "$f" "01-dmz-segmentacion/ubuntu-pbr/netplan/$(basename "$f")"
  bash scripts/check-secretos.sh || break
done
```

## Comandos PBR documentados

```bash
sudo ip rule add from 172.16.10.20 lookup 100
sudo ip route add default via 172.16.10.1 dev ens37 table 100
ip rule show
ip route show table 100
```

Resultado esperado:

```text
100: from 172.16.10.20 lookup 100 proto static
default via 172.16.10.1 dev ens37 proto static metric 20101
```

## Secretos que deben ocultarse

- Tokens o claves incluidas accidentalmente en YAML auxiliares.
- Contraseñas Wi-Fi, usuarios o datos internos no necesarios.
- Direcciones públicas sensibles o rutas que no correspondan a la topología publicada.

Sección del documento: **3.3**.
