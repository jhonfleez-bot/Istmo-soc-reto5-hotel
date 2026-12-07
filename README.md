# Reto 5 – Hotel Casa Bahía (Istmo SOC)

Repositorio de documentación, evidencias y auxiliares operativos para el despliegue validado de defensa perimetral, decepción activa y orquestación SOAR.

## Arquitectura

- **FortiGate-VM:** DNAT controlado desde la WAN hacia Cowrie en la DMZ.
- **DMZ:** red `172.16.10.0/24`; Cowrie escucha en el puerto TCP 2222 de UBU-SOC.
- **LAN:** red `10.0.10.0/24`; Wazuh, Shuffle y el endpoint Windows 2022.
- **Wazuh 4.8.0:** ingesta de Cowrie y Windows, correlación CTI y VirusTotal.
- **Shuffle SOAR:** recepción de alertas, notificación y contención perimetral.

La IP WAN de **FortiGate port1 cambia con la red porque obtiene DHCP**. Los ejemplos históricos pueden mostrar una dirección de sesión, pero no representan una dirección definitiva. El VIP usa `extip 0.0.0.0` para cualquier dirección recibida por port1.

En FortiGate, `port2` mantiene `allowaccess ping https ssh http`; no se debe alterar ni recomendar su cambio.

## Índice

- [`docs/`](docs/) — documentación, arquitectura e incidentes.
- [`01-dmz-segmentacion/`](01-dmz-segmentacion/) — aislamiento VMware y PBR Ubuntu.
- [`02-fortigate-publicacion/`](02-fortigate-publicacion/) — interfaces, VIP y políticas.
- [`03-endpoint-windows/`](03-endpoint-windows/) — agente Wazuh en Windows Server 2022.
- [`04-siem-wazuh/`](04-siem-wazuh/) — Docker, configuración, reglas, listas e integración VirusTotal.
- [`05-soar-respuesta-activa/`](05-soar-respuesta-activa/) — scripts, integración y playbooks.
- [`06-objetivo-excelencia/`](06-objetivo-excelencia/) — objetivo pendiente.
- [`honeypot-cowrie/`](honeypot-cowrie/) — ubicaciones reales de despliegue de Cowrie.
- [`pruebas-validacion/`](pruebas-validacion/) — escenarios de validación de extremo a extremo.
- [`scripts/`](scripts/) — sincronización y revisión de secretos.
- [`evidencias-global/`](evidencias-global/) — convenciones de capturas.

## Flujo de trabajo Ubuntu -> GitHub

1. Ejecutar en Ubuntu los comandos documentados en cada carpeta.
2. Revisar secretospotencialmente sensibles antes de copiar.
3. Ejecutar `bash scripts/sync-desde-ubuntu.sh` para copiar o extraer los archivos permitidos.
4. Ejecutar `bash scripts/check-secretos.sh` antes de cada confirmación.
5. Confirmar únicamente archivos sanitizados en una rama de trabajo.
6. Abrir una solicitud de incorporación de cambios hacia `main`.

Los archivos reales de configuración y código no se crean en este repositorio por generación automática; se incorporan manualmente desde la máquina virtual después de una revisión de seguridad.

## Referencia

Documento técnico fuente: `docs/Documentacion_Tecnica_Final_Reto5_Hotel_Casa_Bahía_Istmo_SOC.docx`.
