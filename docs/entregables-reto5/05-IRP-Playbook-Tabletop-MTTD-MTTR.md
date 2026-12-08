# Entregable 5: Plan de Respuesta a Incidentes (IRP), Playbook SOAR y Acta Tabletop

## 1. Plan de Respuesta a Incidentes (NIST SP 800-61 Rev. 3)
1. **Preparación:** Segmentación WAN (`port1`), LAN (`port2`) y DMZ (`port3`) en FortiGate-VM; aislamiento PBR en `UBU-SOC`; señuelo Cowrie en `172.16.10.20:2222`, reglas Wazuh (`100101`–`100104`), lista CDB `ioc-atacantes`, VirusTotal y playbook `Wazuh-shuffle-soar` activos.
2. **Detección y Análisis:** Correlación en tiempo real de `cowrie.json` en Wazuh Manager. Las alertas de nivel ≥ 10 escalan automáticamente al flujo SOAR.
3. **Contención, Erradicación y Recuperación:**
   - **Contención automática (< 2 min):** Shuffle SOAR invoca el bloqueo perimetral en FortiGate-VM (`fortigate-ban.py`), añadiendo la IP atacante a `diagnose user banned-ip list`.
   - **Erradicación y Recuperación:** Reinicio limpio del contenedor `cowrie-honeypot` si hubo cambios en su entorno efímero y preservación de evidencias.
4. **Actividad Post-Incidente y Notificación Legal (Panamá):** Ante cualquier compromiso potencial de datos personales de huéspedes o colaboradores, se activa la notificación conforme a la **Ley 81 de 2019 de Protección de Datos Personales de Panamá** y reporte técnico al **CSIRT Panamá (AIG)**.

## 2. Acta de Ejercicio Tabletop y Medición de MTTD / MTTR
- **Escenario simulado:** Fuerza bruta SSH contra `VIP-Ubuntu-Cowrie` (`TCP/2222`), sesión interactiva y descarga de EICAR.
- **Meta del Reto 5:** Contención automática en **menos de 2 minutos (120 segundos)**.

| Marca Temporal | Fase | Evento Verificado | Evidencia |
| :---: | :--- | :--- | :--- |
| `T + 00:00 s` | Ataque inicial | Inicio de intentos SSH contra el honeypot `TCP/2222` | `figura-081` / `figura-106` |
| `T + 00:04 s` | **Detección (MTTD)** | Wazuh ingesta `cowrie.json` y dispara alerta (`100102` / `100104`) | `figura-093` / `figura-107` |
| `T + 00:07 s` | Orquestación SOAR | Webhook de Shuffle recibe la alerta y lanza worker (`orborus`) | `figura-087` / `figura-095` |
| `T + 00:14 s` | **Contención (MTTR)** | FortiGate registra la IP en `diagnose user banned-ip list` | `figura-098` / `figura-108` |
| `T + 00:18 s` | Notificación | Recepción del correo automático de alerta SOAR | `figura-099` / `figura-109` |

- **MTTD (Tiempo Medio de Detección):** **~4 segundos**.
- **MTTR (Tiempo Medio de Respuesta y Contención):** **~14 segundos** (cumpliendo el umbral de < 2 minutos).
