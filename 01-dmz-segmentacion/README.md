# Objetivo 1 – Aislamiento de la Superficie de Ataque (Segmentación DMZ)

Esta sección reúne las evidencias y notas operativas del aislamiento del honeypot Cowrie en la DMZ (`172.16.10.0/24`):

- **Segmentación:** subred DMZ `172.16.10.0/24` separada de la LAN corporativa `10.0.10.0/24`.
- **Enrutamiento PBR en `UBU-SOC`:** `ens33` (`10.0.10.10`) para gestión SIEM/SOAR y `ens37` (`172.16.10.20`) con tabla de enrutamiento dedicada (`tabla 100`) para el tráfico DMZ.
- **Documentación ilustrada:** consulta [`evidencias/README.md`](evidencias/README.md) para ver el detalle de las **Figuras 002 a 005**.

Véase también la sección 3 de [`docs/Documentacion_Tecnica_Final.md`](../docs/Documentacion_Tecnica_Final.md).
