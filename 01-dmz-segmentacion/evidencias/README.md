# Evidencias – Objetivo 1: Segmentación de Red y Aislamiento DMZ

Registro visual de la creación del segmento aislado `dmz-soc` (`172.16.10.0/24`) en VMware Workstation, configuración multi-interfaz en `UBU-SOC` y verificación de direccionamiento en la red LAN.

---

## Figura 002 – Adaptador de red 2 de `UBU-SOC` conectado al segmento `dmz-soc`

![Figura 002](figura-002-vmware-adaptador-de-red-2-de-ubu.png)

* **Qué se observa en la captura:** Configuración de máquina virtual en VMware Workstation mostrando el *Network Adapter 2* de `UBU-SOC` asociado al segmento de LAN privado **`dmz-soc`** (mapeado en Ubuntu como la interfaz `ens37`).
* **Qué se realizó:** Se dotó al servidor Ubuntu de una segunda interfaz física virtual dedicada exclusivamente al plano de exposición del honeypot en la DMZ (`172.16.10.20/24`).

---

## Figura 003 – Adaptador de red 3 de FortiGate-VM (`port3`) conectado a `dmz-soc`

![Figura 003](figura-003-vmware-adaptador-de-red-3-de-fortigate.png)

* **Qué se observa en la captura:** Configuración de hardware virtual del **FortiGate-VM** vinculando el *Network Adapter 3* (`port3`) al mismo segmento aislado **`dmz-soc`**.
* **Qué se realizó:** Se estableció el enlace directo de capa 2 entre el firewall perimetral y el contenedor del honeypot sin compartir dominio de difusión con la red LAN (`10.0.10.0/24`).

---

## Figura 004 – Verificación ICMP dual en `UBU-SOC` hacia gateways LAN y DMZ

![Figura 004](figura-004-ubu-soc-ping-a-10-0-10.png)

* **Qué se observa en la captura:** Ejecución de `ping` hacia `10.0.10.1` y `ping -I ens37` hacia `172.16.10.1` desde `UBU-SOC`, ambos completados con **0% de pérdida de paquetes**.
* **Qué se realizó:** Se validó la conectividad bidireccional simultánea y el enrutamiento basado en políticas (PBR) entre el servidor Ubuntu y las dos puertas de enlace del FortiGate-VM.

---

## Figura 005 – Configuración IPv4 del endpoint Windows Server 2022 (`10.0.10.15`)

![Figura 005](figura-005-windows-server-2022-ipconfig-all-con-ipv4.png)

* **Qué se observa en la captura:** Salida de `ipconfig /all` en `WIN-D6N5FO12O31` confirmando la dirección IPv4 `10.0.10.15`, puerta de enlace `10.0.10.1`, servidor DNS `8.8.8.8` y dirección física `00-0C-29-AF-70-61`.
* **Qué se realizó:** Se certificó el direccionamiento estático del servidor interno dentro de la zona LAN protegida antes de instalar el agente de telemetría Wazuh.
