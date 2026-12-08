# Reto 5 – Hotel Casa Bahía (Istmo SOC)

Repositorio de documentación, evidencias y auxiliares operativos para el despliegue validado de defensa perimetral, decepción activa y orquestación SOAR.

## Arquitectura

- **FortiGate-VM:** DNAT controlado desde la WAN hacia Cowrie en la DMZ.
- **DMZ:** red `172.16.10.0/24`; Cowrie escucha en el puerto TCP `2222` de `UBU-SOC` (`172.16.10.20`).
- **LAN:** red `10.0.10.0/24`; Wazuh, Shuffle SOAR y el endpoint Windows Server 2022 (`10.0.10.15`).
- **Wazuh 4.8.0:** ingesta de Cowrie y Windows, correlación CTI y VirusTotal.
- **Shuffle SOAR:** recepción de alertas, notificación y contención perimetral.

La IP WAN de **FortiGate `port1` cambia con la red porque obtiene dirección por DHCP**. Los ejemplos históricos muestran direcciones de sesión, pero no representan una IP definitiva. El objeto VIP utiliza `extip 0.0.0.0` para responder a cualquier dirección asignada en `port1`.

En FortiGate, `port2` mantiene `allowaccess ping https ssh http`; no se debe alterar ni recomendar su cambio.

## Índice

- [`docs/`](docs/) — documentación técnica completa, arquitectura, índice maestro de 130 figuras e incidentes.
- [`01-dmz-segmentacion/`](01-dmz-segmentacion/) — aislamiento VMware y enrutamiento PBR en Ubuntu.
- [`02-fortigate-publicacion/`](02-fortigate-publicacion/) — interfaces, VIP DNAT y políticas de firewall.
- [`03-endpoint-windows/`](03-endpoint-windows/) — agente Wazuh en Windows Server 2022.
- [`04-siem-wazuh/`](04-siem-wazuh/) — Docker, configuración, reglas locales, listas CDB e integración VirusTotal.
- [`05-soar-respuesta-activa/`](05-soar-respuesta-activa/) — scripts de respuesta activa, integraciones y playbooks SOAR.
- [`06-objetivo-excelencia/`](06-objetivo-excelencia/) — inteligencia de amenazas (CTI/VirusTotal) y contención perimetral autónoma.
- [`honeypot-cowrie/`](honeypot-cowrie/) — despliegue contenedorizado de Cowrie en la DMZ.
- [`pruebas-validacion/`](pruebas-validacion/) — escenarios de validación de extremo a extremo (Escenarios A, B y C).
- [`scripts/`](scripts/) — sincronización desde Ubuntu y revisión preventiva de secretos.

## Flujo de trabajo Ubuntu -> GitHub

1. Ejecutar en Ubuntu los comandos documentados en cada carpeta.
2. Revisar secretos potencialmente sensibles antes de copiar.
3. Ejecutar `bash scripts/sync-desde-ubuntu.sh` para copiar o extraer los archivos permitidos.
4. Ejecutar `bash scripts/check-secretos.sh` antes de cada confirmación.
5. Confirmar únicamente archivos sanitizados en una rama de trabajo.
6. Abrir una solicitud de incorporación de cambios hacia `main`.

Los archivos reales de configuración y código se incorporan manualmente desde la máquina virtual tras una revisión de seguridad.

## Referencia

Documento técnico maestro: [`docs/Documentacion_Tecnica_Final.md`](docs/Documentacion_Tecnica_Final.md) e índice completo de evidencias en [`docs/indice-de-figuras.md`](docs/indice-de-figuras.md).
