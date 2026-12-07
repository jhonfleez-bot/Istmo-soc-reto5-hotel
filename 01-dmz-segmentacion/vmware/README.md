# VMware: Segmento dmz-soc

## Guía de adaptación

1. Crear o seleccionar el segmento de LAN privado llamado `dmz-soc`.
2. Conectar el adaptador adicional de UBU-SOC a `dmz-soc` mediante la red `ens37`.
3. Conectar `port3` del FortiGate-VM al mismo segmento `dmz-soc`.
4. Mantener `port2` en la red de gestión VMnet1 y no cambiar su dirección ni sus opciones de acceso `ping https ssh http`.
5. Verificar el inventario de interfaces y las MAC para evitar una asignación incorrecta entre `port1`, `port2` y `port3`.

## Archivos reales esperados

No corresponde subir archivos de configuración de VMware en este repositorio.

Rutas/elementos de origen:

- Configuración de red virtual de VMware Workstation: fuera del sistema de archivos Ubuntu habitual; se conserva en el entorno VMware del equipo anfitrión.
- Evidencias: capturas de Virtual Machine Settings y del Editor de redes virtuales.

## Copiado de evidencias

```bash
mkdir -p evidencias
cp -p "/ruta/local/a/capturas/vmware-*.png" evidencias/
```

Ocultar:

- Direcciones o identificadores sensibles que no formen parte de la documentación.
- Capturas con sesiones abiertas, tokens, nombres de usuario o datos personales.

Sección del documento: **3.1, 3.2 y 3.4**; incidentes relacionados en **9.1**.
