# Arquitectura Lógica Final del Laboratorio – Reto 5 (Istmo SOC)

Documentación visual de la topología segmentada en tres zonas de seguridad (**WAN**, **LAN de gestión** y **DMZ aislada**) implementada para el entorno **Hotel Casa Bahía**.

---

## Figura 001 – Topología lógica final del laboratorio (WAN, FortiGate-VM, LAN y DMZ)

![Figura 001](figura-001-topologia-logica-final-del-laboratorio-wan-fortigate.png)

* **Qué se observa en la captura:** Diagrama integral de red mostrando la frontera **WAN** (`port1`, dirección dinámica DHCP según la red puenteada), el firewall perimetral **FortiGate-VM**, la red **LAN corporativa** (`port2`, `10.0.10.0/24`) donde residen el servidor SIEM/SOAR `UBU-SOC` (`10.0.10.10`) y el endpoint Windows Server 2022 (`10.0.10.15`), y la subred aislada **DMZ** (`port3`, `172.16.10.0/24`) donde escucha el honeypot Cowrie (`172.16.10.20:2222`).
* **Qué se realizó:** Se diseñó y consolidó la arquitectura de segmentación perimetral para desacoplar el sensor expuesto a Internet de los activos internos de administración y analítica del SOC.
