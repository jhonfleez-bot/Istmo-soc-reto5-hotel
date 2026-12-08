# Entregable 6: Informe Forense Inicial y Cadena de Custodia

## 1. Objetivo de la Preservación Forense
Garantizar la integridad, autenticidad y trazabilidad de las evidencias digitales generadas durante el incidente simulado en el **Hotel Casa Bahía**, permitiendo reconstruir la línea de tiempo del atacante y sustentar acciones de auditoría o reporte.

## 2. Fuentes de Evidencia Recolectadas
1. **Registros estructurados del Honeypot (`cowrie.json`):** Conexiones, credenciales probadas, comandos ejecutados y descargas.
2. **Grabaciones de sesión TTY de Cowrie:** Reproducción exacta de la interacción de terminal del atacante en la DMZ.
3. **Alertas correlacionadas del SIEM (`alerts.json` y `ossec.log`):** Registro de reglas `100101`–`100104` y consultas de `wazuh-integratord` a VirusTotal y Shuffle.
4. **Registros de Respuesta Activa y Perímetro (`active-responses.log` y CLI FortiGate):** Ejecución de `fortigate-ban.py` y salida de `diagnose user banned-ip list`.
5. **Muestras capturadas:** Artefacto descargado durante la validación (`eicar.com`).

## 3. Verificación de Integridad (SHA-256)
Para preservar la evidencia sin alterar los registros en producción, se realiza exportación de solo lectura y cálculo de resumen criptográfico SHA-256 (`sha256sum`):

| ID Evidencia | Archivo / Artefacto | Origen | Hash SHA-256 / Referencia |
| :--- | :--- | :--- | :--- |
| **EV-01** | Muestra de prueba `eicar.com` | Descarga en Cowrie / Kali | `275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f` |
| **EV-02** | Exportación `cowrie.json` del incidente | Contenedor `cowrie-honeypot` | Verificado mediante `sha256sum` al cierre de adquisición |
| **EV-03** | Extracto `alerts.json` (Reglas `100101`–`100104`, `87105`) | Contenedor `wazuh.manager` | Verificado mediante `sha256sum` al cierre de adquisición |
| **EV-04** | Salida `diagnose user banned-ip list` | `FortiGate-VM` | Documentado en `figura-098`, `figura-108` y `figura-111` |

## 4. Registro de Cadena de Custodia
| Fecha y Hora | Acción Realizada | Entregado por | Recibido por | Ubicación Segura |
| :--- | :--- | :--- | :--- | :--- |
| `2026-12-07 20:25` | Recolección inicial de `cowrie.json`, alertas Wazuh y captura de tráfico | `Jonathan Rodriguez (Arquitecto SOC)` | `Joncole Leon (Analista SOC)` | `UBU-SOC` (volumen cifrado) |
| `2026-12-07 20:40` | Adquisición, sanitización de credenciales y empaquetado de evidencias | `Joncole Leon (Analista SOC)` | `Carlos Bernal (Líder GRC)` | Repositorio Git + respaldo local |
| `2026-12-08 14:05` | Verificación de integridad y cierre de paquete de auditoría para defensa | `Jonathan Rodriguez` / `Carlos Bernal` | Docente EID1067 | `repo_reto5_final.zip` / GitHub `main` |
