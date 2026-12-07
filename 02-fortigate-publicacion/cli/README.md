# FortiGate CLI: interfaces, VIP y políticas

## Archivos esperados

En esta carpeta se esperan exclusivamente tres archivos de texto exportados o pegados manualmente desde comandos seguros de FortiOS:

- `interfaces.conf`
- `vip.conf`
- `politicas.conf`

RUTAS DE ORIGEN:

- Salida de `show system interface` en FortiGate.
- Salida de `show firewall vip` en FortiGate.
- Salida de `show firewall policy` en FortiGate.

Comandos exactos para obtener las fuentes; pegar la salida como texto plano, no ejecutar `show full-configuration`:

```bash
ssh admin@<FORTIGATE_MANAGEMENT_IP>
config system console
    set output standard
end
show system interface
show firewall vip
show firewall policy
```

Comandos exactos para copiarlos al repositorio desde la máquina Ubuntu que controle los archivos:

```bash
mkdir -p 02-fortigate-publicacion/cli
cp -p "/ruta/intercambio/interfaces.conf" 02-fortigate-publicacion/cli/interfaces.conf
cp -p "/ruta/intercambio/vip.conf" 02-fortigate-publicacion/cli/vip.conf
cp -p "/ruta/intercambio/politicas.conf" 02-fortigate-publicacion/cli/politicas.conf
bash scripts/check-secretos.sh
```

## Secretos y datos sensibles

- Ocultar contraseñas administrativas, claves API, hashes y certificados.
- Ocultar nombres de usuario, direcciones privadas no necesarias y datos identificables.
- No subir `show full-configuration`.
- Reemplazar cualquier dirección WAN histórica por una nota de DHCP variable; no fijarla como valor definitivo.

Sección del documento: **4.1 y 4.2**.
