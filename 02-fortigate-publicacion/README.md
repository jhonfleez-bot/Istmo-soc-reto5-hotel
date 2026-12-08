# Objetivo 2 – Publicación Controlada y Contención Perimetral (FortiGate-VM)

## Descripción del objetivo cumplido

Exponer el servicio SSH trampa (`TCP/2222`) hacia Internet/WAN mediante traducción de destino (DNAT) en FortiGate-VM (`VIP-Ubuntu-Cowrie` con `extip 0.0.0.0` por DHCP en `port1` hacia `172.16.10.20:2222` en `port3`) bloqueando todo salto lateral hacia la LAN.

## Criterios técnicos verificados

- Interfaces configuradas: `port1` (WAN DHCP), `port2` (LAN `10.0.10.1/24`), `port3` (DMZ `172.16.10.1/24`).
- Objeto `VIP-Ubuntu-Cowrie` redirigiendo `TCP/2222` hacia `172.16.10.20:2222`.
- Políticas `LAN-a-WAN` (accept con NAT), `WAN-a-DMZ-Cowrie` (accept con log) y `DMZ-a-LAN-Deny` (deny).

## Evidencias documentadas (7 figuras)

### Figura 6

![Figura 6](evidencias/figura-006-cli-de-fortigate-show-system-interface-port1.png)

Figura 6. CLI de FortiGate: show system interface port1 (modo DHCP, alias Wan, rol wan).

### Figura 7

![Figura 7](evidencias/figura-007-cli-de-fortigate-show-system-interface-port2.png)

Figura 7. CLI de FortiGate: show system interface port2 (10.0.10.1/24, alias Lan, rol lan).

### Figura 8

![Figura 8](evidencias/figura-008-cli-de-fortigate-show-system-interface-port3.png)

Figura 8. CLI de FortiGate: show system interface port3 (172.16.10.1/24, alias DMZ-Cowrie, rol dmz).

### Figura 9

![Figura 9](evidencias/figura-009-cli-de-fortigate-get-system-interface-physical.png)

Figura 9. CLI de FortiGate: get system interface physical con port1 en 10.207.142.247/24 (DHCP), port2 en 10.0.10.1/24 y port3 en 172.16.10.1/24, todos en estado up.

### Figura 10

![Figura 10](evidencias/figura-010-fortigate-gui-interfaces-dmz-cowrie-port3-172.png)

Figura 10. FortiGate (GUI): interfaces DMZ-Cowrie (port3) 172.16.10.1/24, Lan (port2) 10.0.10.1/24 con PING, HTTPS, SSH y HTTP, y Wan (port1) 192.168.100.122/24; la dirección WAN depende de la red puenteada en que se ejecute el laboratorio.

### Figura 11

![Figura 11](evidencias/figura-011-fortigate-gui-objeto-virtual-ip-vip-ubuntu.png)

Figura 11. FortiGate (GUI): objeto Virtual IP VIP-Ubuntu-Cowrie en Wan (port1), TCP 2222 hacia 172.16.10.20:2222; Ubuntu_App se conserva de la línea base.

### Figura 12

![Figura 12](evidencias/figura-012-fortigate-gui-politicas-dmz-a-lan-deny.png)

Figura 12. FortiGate (GUI): políticas DMZ-a-LAN-Deny (3) de port3 a port2 con acción DENY, LAN-a-WAN (1) con NAT y WAN-a-DMZ-Cowrie (2) con VIP-Ubuntu-Cowrie, TCP-2222 y NAT desactivado.
