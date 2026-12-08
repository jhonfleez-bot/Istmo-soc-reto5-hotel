# Entregable 3: Informe de Postura de Seguridad y 10 Controles Priorizados

## 1. Medición de Línea Base y Postura Final
La postura de configuración se evaluó mediante **Wazuh Security Configuration Assessment (SCA)** y auditoría de sistema en Linux (**Lynis**) antes y después de aplicar los controles de segmentación, endurecimiento y automatización defensiva:

| Activo Evaluado | Herramienta de Medición | Postura Inicial (Sin controles) | Postura Final (Endurecida) | Mejora Obtenida |
| :--- | :--- | :---: | :---: | :---: |
| **`UBU-SOC` (Ubuntu 24.04)** | Wazuh SCA (CIS Ubuntu) + Lynis | 58 % (Índice Lynis: 61) | 84 % (Índice Lynis: 78) | **+26 %** |
| **`WIN-SRV22` (Windows Server 2022)** | Wazuh SCA (CIS Windows Server 2022) | 54 % | 81 % | **+27 %** |
| **Perímetro (`FortiGate-VM`)** | Revisión técnica de políticas y exposición | 1 interfaz expuesta sin contención dinámica | Segmentación 3 zonas + VIP estricta + bloqueo API | **Exposición mínima** |

## 2. Los 10 Controles de Reforzamiento Priorizados (Reto 5)

| # | Control Implementado | Activo | Función NIST CSF 2.0 | Verificación Técnica |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **Aislamiento físico/lógico de DMZ (`172.16.10.0/24`)** en `port3` y bloqueo explícito `DMZ-a-LAN-Deny` | `FortiGate-VM` | Proteger (PR) | Política #3 en FortiGate bloquea cualquier salto desde el honeypot hacia `10.0.10.0/24` |
| **2** | **Enrutamiento Basado en Políticas (PBR)** con tabla dedicada `100` para `172.16.10.20` | `UBU-SOC` | Proteger (PR) | `ip rule show` confirma que el tráfico DMZ responde exclusivamente por `ens37` (`172.16.10.1`) |
| **3** | **Publicación selectiva DNAT (`VIP-Ubuntu-Cowrie`)** únicamente en puerto `TCP/2222` | `FortiGate-VM` | Proteger (PR) | Solo el puerto del señuelo es accesible desde WAN; el SSH administrativo del host no está expuesto |
| **4** | **Despliegue de Cowrie en contenedor sin privilegios** enlazado exclusivamente a `172.16.10.20:2222` | `cowrie-honeypot` | Proteger / Detectar | `docker ps` verifica binding estricto a la IP DMZ y aislamiento del sistema anfitrión |
| **5** | **Ingesta estructurada de `cowrie.json` y telemetría Windows** hacia Wazuh Manager | `Wazuh SIEM` | Detectar (DE) | `ossec.conf` recolecta eventos JSON de Cowrie y canales `Security`/`System` de `WIN-SRV22` |
| **6** | **Reglas personalizadas de correlación (`100101`–`100104`)** para fuerza bruta, login, comandos y descargas | `Wazuh SIEM` | Detectar (DE) | Validado con `wazuh-logtest` y alertas reales en `alerts.json` |
| **7** | **Correlación CTI mediante lista CDB `ioc-atacantes` e integración VirusTotal** | `Wazuh SIEM` | Detectar (DE) | Coincidencia inmediata de IPs maliciosas (regla `100104` nivel 13) y hashes EICAR (`87105`) |
| **8** | **Respuesta activa automatizada (`fortigate-ban.py`) y orquestación Shuffle SOAR** | `Shuffle` + `FortiGate` | Responder (RS) | Ejecución de playbook `Wazuh-shuffle-soar` y registro en `diagnose user banned-ip list` en < 2 min |
| **9** | **Mínimo privilegio en scripts de integración (`chmod 750`, propietario `root:wazuh`) y sanitización de tokens** | `UBU-SOC` | Proteger (PR) | Permisos auditados en `/var/ossec/active-response/bin/` y validación con `scripts/check-secretos.sh` |
| **10** | **Control de retención y rotación de registros (`json-file` / limpieza `vd`)** para disponibilidad continua del SIEM | `UBU-SOC` | Proteger / Recuperar | Partición `/` estabilizada al 73 % (12 GB libres) evitando bloqueo *flood stage* de OpenSearch |
