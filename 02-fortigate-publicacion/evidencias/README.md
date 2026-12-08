# Evidencias – Objetivo 2: Publicación Controlada con DNAT y Políticas FortiGate

Documentación visual de la configuración CLI y GUI de FortiOS: definición de zonas (`Wan`, `Lan`, `DMZ-Cowrie`), objeto `VIP-Ubuntu-Cowrie` con preservación de IP atacante (`nat disable`) y control estricto entre zonas.

---

## Figura 006 – Configuración CLI de `port1` (`Wan`) en FortiGate-VM

![Figura 006](figura-006-cli-de-fortigate-show-system-interface-port1.png)

* **Qué se observa en la captura:** Salida de `show system interface port1` en FortiOS mostrando `set mode dhcp`, `set alias "Wan"` y `set role wan`.
* **Qué se realizó:** Se configuró la interfaz externa del firewall para obtener direccionamiento dinámico desde la red puenteada anfitriona y servir como punto de entrada WAN.

---

## Figura 007 – Configuración CLI de `port2` (`Lan`) en FortiGate-VM

![Figura 007](figura-007-cli-de-fortigate-show-system-interface-port2.png)

* **Qué se observa en la captura:** Salida de `show system interface port2` con dirección `10.0.10.1 255.255.255.0`, alias `"Lan"`, rol `lan` y acceso administrativo habilitado (`ping https ssh http`).
* **Qué se realizó:** Se estableció la puerta de enlace interna de la red de gestión donde operan Wazuh, Shuffle SOAR y el servidor Windows.

---

## Figura 008 – Configuración CLI de `port3` (`DMZ-Cowrie`) en FortiGate-VM

![Figura 008](figura-008-cli-de-fortigate-show-system-interface-port3.png)

* **Qué se observa en la captura:** Salida de `show system interface port3` configurada con `172.16.10.1 255.255.255.0`, alias `"DMZ-Cowrie"` y `set role dmz`.
* **Qué se realizó:** Se habilitó la interfaz de la zona desmilitarizada encargada de aislar el plano de recepción del honeypot SSH.

---

## Figura 009 – Estado operativo de interfaces físicas (`get system interface physical`)

![Figura 009](figura-009-cli-de-fortigate-get-system-interface-physical.png)

* **Qué se observa en la captura:** Tabla de estado físico en CLI confirmando `port1` en `10.207.142.247/24` (DHCP), `port2` en `10.0.10.1/24` y `port3` en `172.16.10.1/24`, las tres en estado **`up`**.
* **Qué se realizó:** Se verificó la operatividad simultánea y la asignación IP correcta en las tres interfaces de red del FortiGate-VM.

---

## Figura 010 – Vista GUI de interfaces `DMZ-Cowrie`, `Lan` y `Wan` en FortiGate

![Figura 010](figura-010-fortigate-gui-interfaces-dmz-cowrie-port3-172.png)

* **Qué se observa en la captura:** Panel *Network > Interfaces* en la interfaz web de FortiOS exhibiendo `DMZ-Cowrie (port3)` (`172.16.10.1/24`), `Lan (port2)` (`10.0.10.1/24`) y `Wan (port1)` (`192.168.100.122/24`, variable según la red puenteada).
* **Qué se realizó:** Se auditó visualmente la separación de zonas y los permisos administrativos activos en cada puerto del firewall.

---

## Figura 011 – Objeto Virtual IP `VIP-Ubuntu-Cowrie` (`TCP 2222 -> 172.16.10.20:2222`)

![Figura 011](figura-011-fortigate-gui-objeto-virtual-ip-vip-ubuntu.png)

* **Qué se observa en la captura:** Vista *Policy & Objects > Virtual IPs* mostrando el objeto **`VIP-Ubuntu-Cowrie`** sobre `Wan (port1)` con redirección de puerto `TCP 2222` hacia la IP mapeada `172.16.10.20:2222` (junto a `Ubuntu_App` de la línea base).
* **Qué se realizó:** Se creó la regla DNAT pública que expone únicamente el servicio SSH engañoso hacia la red externa sin revelar la topología interna.

---

## Figura 012 – Políticas de firewall `DMZ-a-LAN-Deny`, `LAN-a-WAN` y `WAN-a-DMZ-Cowrie`

![Figura 012](figura-012-fortigate-gui-politicas-dmz-a-lan-deny.png)

* **Qué se observa en la captura:** Tabla *Firewall Policy* con las tres reglas activas: `LAN-a-WAN (1)` con NAT, `WAN-a-DMZ-Cowrie (2)` hacia `VIP-Ubuntu-Cowrie` (`TCP-2222`) con **NAT desactivado** para conservar la IP origen real del atacante, y **`DMZ-a-LAN-Deny (3)`** bloqueando cualquier tránsito desde `port3` hacia `port2`.
* **Qué se realizó:** Se aplicó el principio de mínimo privilegio garantizando tanto la trazabilidad forense de intrusos como la contención absoluta ante un eventual compromiso de la DMZ.
