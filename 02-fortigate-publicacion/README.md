# Objetivo 2 – Publicación controlada con DNAT

Este objetivo conserva la trazabilidad al redirigir el puerto TCP publicado al honeypot de la DMZ.

- Dirección WAN de `port1`: dinámica por DHCP; cambia con la red.
- VIP: `extip 0.0.0.0`.
- DMZ: `172.16.10.20:2222`.
- `port2` conserva `allowaccess ping https ssh http`.

Véase la sección 4 del documento técnico.
