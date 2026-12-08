# Objetivo 3 – Monitorización del Endpoint Corporativo (Windows Server 2022)

## Descripción del objetivo cumplido

Integrar el servidor corporativo Windows Server 2022 (`10.0.10.15`) al SIEM mediante el agente Wazuh para detectar intentos de intrusión RDP/SMB, creación de usuarios, ejecución de procesos sospechosos y cambios críticos.

## Criterios técnicos verificados

- Agente Wazuh activo y conectado al manager `10.0.10.10:1514`.
- Recolección continua de canales `Security`, `System` y `Application`.
- Visibilidad centralizada del estado del endpoint en Wazuh Dashboard.

## Evidencias documentadas (3 figuras)

### Figura 21

![Figura 21](evidencias/figura-021-wazuh-discover-evento-del-agente-001-win.png)

Figura 21. Wazuh Discover: evento del agente 001 (WIN-D6N5FO12O31, 10.0.10.15) "Wazuh agent started" enviado al manager.

### Figura 22

![Figura 22](evidencias/figura-022-wazuh-discover-evento-de-windows-16384-software.png)

Figura 22. Wazuh Discover: evento de Windows 16384 (Software Protection Platform Service) del agente 10.0.10.15.

### Figura 23

![Figura 23](evidencias/figura-023-wazuh-threat-hunting-el-panel-de-agentes.png)

Figura 23. Wazuh Threat Hunting: el panel de agentes muestra WIN-D6N5FO12O31 y wazuh.manager con 23 alertas en la última hora.
