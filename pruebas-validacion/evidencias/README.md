# Evidencias – Pruebas de Validación de Extremo a Extremo (Escenarios A, B y C)

Demostración integral del ciclo completo **Detección -> Correlación SIEM -> Orquestación SOAR -> Contención Perimetral -> Notificación** en los tres escenarios operacionales del Reto 5.

---

## Figura 106 – Escenario A: Intrusión SSH desde la WAN hacia el honeypot (`root@svr04`)

![Figura 106](figura-106-consola-de-windows-ssh-p-2222-a.png)

* **Qué se observa en la captura:** Consola del host atacante Windows (`10.207.142.120`) ejecutando `ssh -p 2222` contra la IP WAN del FortiGate (`10.207.142.247`), obteniendo acceso al shell simulado `root@svr04`, ejecutando `whoami` y cerrando sesión con `exit`.
* **Qué se realizó:** Se ejecutó una intrusión controlada desde la red externa para validar la redirección DNAT hacia la DMZ (`172.16.10.20:2222`) y la captura interactiva de comandos.

---

## Figura 107 – Escenario A: Alerta de ejecución de comando (`regla 100102`) en Wazuh Events

![Figura 107](figura-107-wazuh-events-alertas-de-la-regla-100102.png)

* **Qué se observa en la captura:** Consola *Wazuh Events* mostrando la alerta de la **regla `100102` (Nivel 11, MITRE `T1059.004`)** con el comando `whoami` y la IP real del atacante **`10.207.142.120`** preservada gracias a `nat disable`.
* **Qué se realizó:** Se comprobó la trazabilidad forense exacta desde la captura en Cowrie hasta la indexación en Wazuh.

---

## Figura 108 – Escenario A: Bloqueo activo de `10.207.142.120` en FortiGate

![Figura 108](figura-108-fortigate-diagnose-user-banned-ip-list-con.png)

* **Qué se observa en la captura:** Salida de `diagnose user banned-ip list` en la CLI de FortiGate confirmando el bloqueo activo de **`10.207.142.120`** (`cause: Administrative`, vigencia de 5 minutos).
* **Qué se realizó:** Se verificó que el playbook de Shuffle invocó exitosamente la API REST de FortiOS para cortar cualquier nuevo intento de conexión desde la IP atacante.

---

## Figura 109 – Escenario A: Notificación por correo electrónico de la regla `100102`

![Figura 109](figura-109-gmail-alerta-soar-wazuh-regla-100102-con.png)

* **Qué se observa en la captura:** Mensaje recibido en Gmail con asunto **`Alerta SOAR Wazuh - Regla 100102`** detallando el comando `whoami` ejecutado desde `10.207.142.120` (destinatario ocultado).
* **Qué se realizó:** Se confirmó el cierre completo del flujo de notificación automática para intrusiones interactivas en el honeypot.

---

## Figura 110 – Escenario B: Coincidencia CTI (`regla 100104`) y bloqueo automático

![Figura 110](figura-110-inyeccion-del-evento-simulado-desde-185-220.png)

* **Qué se observa en la captura:** Inyección de evento procedente de la IP maliciosa **`185.220.101.1`** (registrada en la lista CDB `ioc-atacantes`), disparo de la **regla crítica `100104` (Nivel 13)**, envío al webhook de Shuffle y registro **`BLOQUEO EXITOSO`** en `active-responses.log` (identificador de webhook ocultado).
* **Qué se realizó:** Se validó la correlación instantánea contra listas de inteligencia de amenazas y la doble vía de respuesta (Active Response + SOAR).

---

## Figura 111 – Escenario B: Confirmación de cuarentena para `185.220.101.1` en FortiGate

![Figura 111](figura-111-fortigate-diagnose-user-banned-ip-list-con.png)

* **Qué se observa en la captura:** Comando `diagnose user banned-ip list` en FortiGate exhibiendo la dirección **`185.220.101.1`** dentro de la tabla de direcciones bloqueadas (`Administrative`).
* **Qué se realizó:** Se corroboró la contención perimetral automática frente a indicadores conocidos de ciberinteligencia.

---

## Figura 112 – Escenario B: Alerta de correo electrónico para coincidencia CTI (`regla 100104`)

![Figura 112](figura-112-gmail-alerta-soar-wazuh-regla-100104-con.png)

* **Qué se observa en la captura:** Correo electrónico **`Alerta SOAR Wazuh - Regla 100104`** recibido en Gmail reportando la detección de `185.220.101.1` en `ioc-atacantes` (destinatario ocultado).
* **Qué se realizó:** Se verificó la alerta temprana al personal del SOC ante actividad de fuentes maliciosas catalogadas.

---

## Figura 113 – Escenario C: Notificación SOAR por detección de malware en VirusTotal (`regla 87105`)

![Figura 113](figura-113-gmail-alerta-soar-wazuh-regla-87105-con.png)

* **Qué se observa en la captura:** Correo **`Alerta SOAR Wazuh - Regla 87105`** en Gmail notificando la detección positiva del binario `dropper_test.exe` por **65 motores de VirusTotal** tras ser detectado por FIM (destinatario ocultado).
* **Qué se realizó:** Se validó la integración completa entre monitoreo de integridad de archivos, inteligencia de reputación de malware y notificación automatizada SOAR.
