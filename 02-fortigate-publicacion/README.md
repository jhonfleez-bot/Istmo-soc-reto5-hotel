# Objetivo 2 – Publicación Controlada con DNAT y Políticas FortiGate

Configuración del firewall perimetral FortiGate-VM para publicar el honeypot de forma controlada y preservar la atribución forense:

- **Interfaces:** `port1` (`Wan`, DHCP), `port2` (`Lan`, `10.0.10.1/24`) y `port3` (`DMZ-Cowrie`, `172.16.10.1/24`).
- **DNAT:** objeto `VIP-Ubuntu-Cowrie` (`extip 0.0.0.0`, `TCP 2222 -> 172.16.10.20:2222`) con **NAT origen desactivado** en la política `WAN-a-DMZ-Cowrie`.
- **Aislamiento estricto:** política explícita `DMZ-a-LAN-Deny` (`port3 -> port2`, acción `DENY`).
- **Documentación ilustrada:** consulta [`evidencias/README.md`](evidencias/README.md) para ver el detalle de las **Figuras 006 a 012**.

Véase también la sección 4 de [`docs/Documentacion_Tecnica_Final.md`](../docs/Documentacion_Tecnica_Final.md).
