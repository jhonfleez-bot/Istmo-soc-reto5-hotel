# Evidencias – Anexo A: Línea Base Previa a la Segmentación DMZ

Capturas de referencia de la arquitectura inicial (dos zonas: WAN y LAN `10.0.10.0/24`) antes de incorporar la subred aislada DMZ (`172.16.10.0/24`).

---

## Figura 126 – Interfaces físicas en FortiGate-VM durante la línea base

![Figura 126](figura-126-interfaces-fisicas-en-fortigate-vm-gui-lan.png)

* **Qué se observa en la captura:** Vista GUI de interfaces en FortiGate-VM mostrando únicamente `Lan (port2)` en `10.0.10.1/24` y `Wan (port1)` antes de configurar `port3` (`DMZ-Cowrie`).
* **Qué se realizó:** Se documentó el punto de partida de red perimetral previo al aislamiento del honeypot.

---

## Figura 127 – Interfaces de `UBU-SOC` y redes puente de Docker en la línea base

![Figura 127](figura-127-interfaces-de-ubu-soc-ens33-10-0.png)

* **Qué se observa en la captura:** Salida de `ip addr` en `UBU-SOC` mostrando `ens33` (`10.0.10.10/24`), `ens37` (`172.16.10.20/24`) y los bridges internos de Docker (`172.19.0.1/16` y `172.21.0.1/16`).
* **Qué se realizó:** Se registró el inventario de interfaces virtuales del servidor Ubuntu durante la transición hacia la DMZ.

---

## Figura 128 – Políticas de firewall iniciales (`LAN-a-WAN` y `WAN-a-LAN-Cowrie`)

![Figura 128](figura-128-politicas-de-firewall-en-fortigate-vm-lan.png)

* **Qué se observa en la captura:** Tabla de políticas en FortiGate-VM donde el tráfico entrante hacia Cowrie aún apuntaba hacia la LAN (`WAN-a-LAN-Cowrie`) antes de ser reemplazado por `WAN-a-DMZ-Cowrie` y `DMZ-a-LAN-Deny`.
* **Qué se realizó:** Se conservó evidencia comparativa del riesgo arquitectónico mitigado al desacoplar el honeypot de la red corporativa interna.

---

## Figura 129 – Objetos Virtual IP iniciales (`Ubuntu_App` y `Honeypot_SSH`)

![Figura 129](figura-129-objetos-virtual-ip-ubuntu-app-y-honeypot.png)

* **Qué se observa en la captura:** Lista de *Virtual IPs* en FortiGate mostrando los objetos iniciales `Ubuntu_App` y `Honeypot_SSH` (`TCP 2222`) sobre `Wan (port1)`.
* **Qué se realizó:** Se documentó la evolución de las reglas DNAT hacia el objeto final `VIP-Ubuntu-Cowrie` (`172.16.10.20:2222`).

---

## Figura 130 – Prueba base de tránsito saliente hacia Internet (`ping 8.8.8.8`)

![Figura 130](figura-130-prueba-de-transito-desde-ubu-soc-ping.png)

* **Qué se observa en la captura:** Ejecución de `ping 8.8.8.8` desde `UBU-SOC` con **0% de pérdida de paquetes** (`150.182 / 244.939 / 341.248 ms`) atravesando `LAN-a-WAN` con NAT habilitado.
* **Qué se realizó:** Se certificó la conectividad externa base del servidor SOC antes de desplegar los servicios de inteligencia de amenazas y orquestación.
