# Objetivo 1 – Segmentación de Red DMZ y Enrutamiento PBR

## Descripción del objetivo cumplido

Aislar la red DMZ (`172.16.10.0/24`) respecto a la LAN corporativa (`10.0.10.0/24`) en VMware y configurar enrutamiento basado en políticas (PBR, tabla `100` para `172.16.10.20`) en `UBU-SOC` (`ens33` en LAN y `ens37` en DMZ) para evitar tráfico asimétrico.

## Criterios técnicos verificados

- Subredes `10.0.10.0/24` (LAN) y `172.16.10.0/24` (DMZ) separadas en interfaces dedicadas.
- Regla `ip rule` activa (`from 172.16.10.20 lookup 100`) y ruta por defecto hacia `172.16.10.1`.
- Sin comunicación directa no autorizada entre DMZ y LAN.

## Evidencias documentadas (4 figuras)

### Figura 2

![Figura 2](evidencias/figura-002-vmware-adaptador-de-red-2-de-ubu.png)

Figura 2. VMware: adaptador de red 2 de UBU-SOC conectado al Segmento de LAN dmz-soc (corresponde a ens37).

### Figura 3

![Figura 3](evidencias/figura-003-vmware-adaptador-de-red-3-de-fortigate.png)

Figura 3. VMware: adaptador de red 3 de FortiGate-VM (port3) conectado al Segmento de LAN dmz-soc.

### Figura 4

![Figura 4](evidencias/figura-004-ubu-soc-ping-a-10-0-10.png)

Figura 4. UBU-SOC: ping a 10.0.10.1 y ping -I ens37 a 172.16.10.1, ambos con 0% de pérdida de paquetes.

### Figura 5

![Figura 5](evidencias/figura-005-windows-server-2022-ipconfig-all-con-ipv4.png)

Figura 5. Windows Server 2022: ipconfig /all con IPv4 10.0.10.15, puerta de enlace 10.0.10.1, DNS 8.8.8.8 y MAC 00-0C-29-AF-70-61.
