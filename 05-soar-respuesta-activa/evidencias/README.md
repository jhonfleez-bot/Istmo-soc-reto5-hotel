# Evidencias – Objetivo 5: Orquestación SOAR y Respuesta Activa

Registro cronológico completo de la implementación de contención automatizada en FortiGate (`fortigate-ban.py`), pruebas de canales de notificación, evaluación técnica de n8n, despliegue final de **Shuffle SOAR** y mantenimiento de almacenamiento en `UBU-SOC`.

---

## Figura 034 – Creación del script de bloqueo perimetral `fortigate-ban.py`

![Figura 034](figura-034-creacion-del-script-fortigate-ban-py-en.png)

* **Qué se observa en la captura:** Código fuente de `/var/ossec/active-response/bin/fortigate-ban.py` (con el token de API redactado) que extrae `src_ip` del JSON de alerta recibido por `stdin` y envía una petición `POST` al endpoint `/api/v2/monitor/user/banned/add_users` del FortiGate (`10.0.10.1`).
* **Qué se realizó:** Se desarrolló el ejecutable personalizado de *Active Response* de Wazuh para poner en cuarentena automática las direcciones IP agresoras en el firewall perimetral.

---

## Figura 035 – Permisos de ejecución y propiedad `root:wazuh` (`750`) en `fortigate-ban.py`

![Figura 035](figura-035-permisos-del-script-root-wazuh-modo-750.png)

* **Qué se observa en la captura:** Salida de `ls -la /var/ossec/active-response/bin/fortigate-ban.py` confirmando propietario `root:wazuh` y permisos `-rwxr-x---` (`0750`).
* **Qué se realizó:** Se ajustaron los privilegios exigidos por el demonio `wazuh-execd` para ejecutar scripts personalizados de respuesta activa de forma segura.

---

## Figura 036 – Configuración de `<command>` y `<active-response>` en `ossec.conf`

![Figura 036](figura-036-bloque-command-active-response-en-ossec-conf.png)

* **Qué se observa en la captura:** Bloques XML `<command>` y `<active-response>` en `/var/ossec/etc/ossec.conf` enlazando el ejecutable `fortigate-ban.py` al disparo de la regla crítica `100104`.
* **Qué se realizó:** Se automatizó la invocación inmediata del script de bloqueo cada vez que Wazuh detecta una IP listada en `ioc-atacantes`.

---

## Figura 037 – Reinicio de demonios de Wazuh tras habilitar Active Response

![Figura 037](figura-037-reinicio-de-los-demonios-de-wazuh-tras.png)

* **Qué se observa en la captura:** Ejecución de `/var/ossec/bin/wazuh-control restart` aplicando la nueva política de respuesta activa sin errores en `wazuh-execd`.
* **Qué se realizó:** Se activó la suscripción de eventos en tiempo real entre el motor de análisis y el módulo ejecutor de contramedidas.

---

## Figura 038 – Diagnóstico de códigos HTTP `429` y `403` en `active-responses.log`

![Figura 038](figura-038-active-responses-log-errores-http-429-y.png)

* **Qué se observa en la captura:** Líneas de `/var/ossec/logs/active-responses.log` registrando respuestas `HTTP 429` (limitación de tasa) y `HTTP 403` (permisos insuficientes) durante las primeras llamadas API hacia FortiGate para `10.51.54.144`.
* **Qué se realizó:** Se identificaron las restricciones de perfil REST API y control de intentos fallidos en FortiOS para ajustar los permisos del administrador API.

---

## Figura 039 – Prueba directa de API REST con `curl` (`401 Unauthorized`)

![Figura 039](figura-039-llamada-de-validacion-con-curl-y-access.png)

* **Qué se observa en la captura:** Prueba aislada mediante `curl -k` contra el endpoint de FortiOS pasando el parámetro de token en la URL (token redactado), devolviendo `401 Unauthorized`.
* **Qué se realizó:** Se aisló la validación de autenticación REST fuera de Wazuh para verificar la validez de la llave API y el formato de cabecera `Authorization: Bearer`.

---

## Figura 040 – Verificación de tabla vacía en FortiGate (`diagnose user banned-ip list`)

![Figura 040](figura-040-diagnose-user-banned-ip-list-en-fortigate.png)

* **Qué se observa en la captura:** Consola CLI de FortiGate ejecutando `diagnose user banned-ip list` sin registros activos antes de corregir los permisos del token API.
* **Qué se realizó:** Se estableció el punto de control base en el firewall para corroborar cuándo un bloqueo API surtía efecto real en el plano de datos.

---

## Figura 041 – Parámetros SMTP en el integrador inicial `custom-notify.py`

![Figura 041](figura-041-parametros-smtp-del-integrador-custom-notify-py.png)

* **Qué se observa en la captura:** Configuración inicial del script `/var/ossec/integrations/custom-notify.py` empleando `STARTTLS` en el puerto `587` (con dirección de correo redactada).
* **Qué se realizó:** Se implementó un primer prototipo de notificación por correo electrónico directo desde Wazuh Manager.

---

## Figura 042 – Error `SMTPServerDisconnected` al probar `custom-notify.py`

![Figura 042](figura-042-prueba-con-tmp-test-alert-json-smtpserverdisconnected.png)

* **Qué se observa en la captura:** Ejecución manual de `custom-notify.py` con `/tmp/test_alert.json` arrojando `smtplib.SMTPServerDisconnected: Connection unexpectedly closed`.
* **Qué se realizó:** Se diagnosticó el cierre abrupto de la sesión SMTP saliente desde el entorno virtualizado hacia servidores externos.

---

## Figura 043 – Segundo intento de envío por `SMTP_SSL` (puerto `465`)

![Figura 043](figura-043-segundo-intento-con-smtp-ssl-puerto-465.png)

* **Qué se observa en la captura:** Prueba alternativa utilizando `smtplib.SMTP_SSL` en el puerto `465/TCP` reproduciendo la misma desconexión de transporte.
* **Qué se realizó:** Se confirmó que el bloqueo afectaba tanto a `STARTTLS` (`587`) como a `SSL/TLS` implícito (`465`) en la salida de red local.

---

## Figura 044 – Resolución DNS de `smtp.gmail.com` desde el contenedor Manager

![Figura 044](figura-044-resolucion-dns-de-smtp-gmail-com-desde.png)

* **Qué se observa en la captura:** Consulta de resolución desde `single-node-wazuh.manager-1` obteniendo la IP `192.178.219.109` para `smtp.gmail.com`.
* **Qué se realizó:** Se descartó un fallo de resolución DNS, acotando la incidencia al filtrado de puertos SMTP salientes en el proveedor de red.

---

## Figura 045 – Inspección de tráfico saliente (`Forward Traffic`) en FortiGate

![Figura 045](figura-045-forward-traffic-en-fortigate-sesiones-de-ubu.png)

* **Qué se observa en la captura:** Vista *Log & Report > Forward Traffic* en la GUI de FortiGate confirmando que las sesiones originadas en `UBU-SOC` (`10.0.10.10`) son aceptadas por la política `LAN-a-WAN (1)`.
* **Qué se realizó:** Se verificó que el firewall perimetral permitía el tránsito saliente de Ubuntu y que la restricción SMTP era externa al laboratorio, motivando la adopción de webhooks HTTPS (`443/TCP`).

---

## Figura 046 – Configuración del endpoint HTTPS en Formspree ("Aviso Wazuh")

![Figura 046](figura-046-endpoint-formspree-del-proyecto-aviso-wazuh-usado.png)

* **Qué se observa en la captura:** Panel web del proyecto **"Aviso Wazuh"** en Formspree proporcionando un endpoint de recepción HTTPS para despacho de correos electrónicos.
* **Qué se realizó:** Se habilitó un canal de notificación resiliente sobre HTTPS (`443/TCP`) para entregar alertas al analista SOC evitando bloqueos de puertos SMTP.

---

## Figura 047 – Saneamiento inicial de Docker (`996.4 MB` recuperados)

![Figura 047](figura-047-saneamiento-de-docker-996-4-mb-recuperados.png)

* **Qué se observa en la captura:** Limpieza de artefactos huérfanos de Docker liberando `996.4 MB` y dejando `8.0 GB` disponibles (`79%` de uso) en `/dev/sda2`.
* **Qué se realizó:** Se preparó capacidad de almacenamiento en `UBU-SOC` antes de desplegar la pila de orquestación SOAR.

---

## Figura 048 – Conflicto de puerto `9200` al iniciar Shuffle (`port is already allocated`)

![Figura 048](figura-048-despliegue-de-shuffle-error-bind-for-0.png)

* **Qué se observa en la captura:** Error de Docker `Bind for 0.0.0.0:9200 failed: port is already allocated` al intentar levantar `shuffle-opensearch`.
* **Qué se realizó:** Se detectó la colisión entre OpenSearch de Shuffle y el indexador de Wazuh (`single-node-wazuh.indexer-1`) que ya ocupaba `9200/TCP` en el mismo host.

---

## Figura 049 – Auditoría de almacenamiento y memoria RAM en `UBU-SOC`

![Figura 049](figura-049-recursos-en-ubu-soc-5-1-gb.png)

* **Qué se observa en la captura:** Salida de `df -h`, `docker system df` y `free -h` mostrando `5.1 GB` libres en disco (`87%` usado), `9.78 GB` reclamables y `3.5 GiB` de memoria RAM disponible.
* **Qué se realizó:** Se evaluó la huella de recursos del servidor para decidir la estrategia más estable de orquestación SOAR.

---

## Figura 050 – Fijación de DNS estáticos (`dns.conf`) y prueba de descarga de imagen

![Figura 050](figura-050-fijacion-de-dns-estaticos-dns-conf-y.png)

* **Qué se observa en la captura:** Configuración de servidores DNS estáticos en `systemd-resolved` y diagnóstico de resolución al descargar `n8nio/n8n:latest`.
* **Qué se realizó:** Se aseguraron resolutores DNS independientes de DHCP para evitar interrupciones en la descarga de imágenes y llamadas webhook.

---

## Figura 051 – Pérdida de salida a Internet (`Destination Host Unreachable` hacia `8.8.8.8`)

![Figura 051](figura-051-ping-a-8-8-8-8-desde.png)

* **Qué se observa en la captura:** Ejecución de `ping 8.8.8.8` desde `10.0.10.10` devolviendo `Destination Host Unreachable` con `100%` de pérdida de paquetes.
* **Qué se realizó:** Se detectó una caída transitoria del enlace hacia la puerta de enlace `10.0.10.1` durante las pruebas de orquestación.

---

## Figura 052 – Tabla de vecinos ARP (`ip neigh`) mostrando gateways en estado `FAILED`

![Figura 052](figura-052-ip-route-ip-neigh-en-ubu-soc.png)

* **Qué se observa en la captura:** Salida de `ip route && ip neigh` en `UBU-SOC` donde tanto `10.0.10.1` (`ens33`) como `172.16.10.1` (`ens37`) aparecen con estado ARP **`FAILED`**.
* **Qué se realizó:** Se diagnosticó la pérdida de resolución ARP contra el FortiGate-VM para restablecer la conectividad de capa 2.

---

## Figura 053 – Limpieza de baneos y verificación de interfaces en FortiGate CLI

![Figura 053](figura-053-cli-de-fortigate-diagnose-user-banned-ip.png)

* **Qué se observa en la captura:** Comandos `diagnose user banned-ip clear` y `get system interface physical` en la consola del FortiGate-VM confirmando que las tres interfaces vuelven a estado `up`.
* **Qué se realizó:** Se purgó la lista de bloqueo y se restableció el plano de reenvío del firewall perimetral.

---

## Figura 054 – Recuperación de vecindad ARP (`REACHABLE` y `STALE`) en `UBU-SOC`

![Figura 054](figura-054-ubu-soc-ip-route-ip-neigh-con.png)

* **Qué se observa en la captura:** Nuevo resultado de `ip route && ip neigh` mostrando **`10.0.10.1 dev ens33 ... REACHABLE`** y **`172.16.10.1 dev ens37 ... STALE`**.
* **Qué se realizó:** Se confirmó la restauración completa del enlace LAN y DMZ entre Ubuntu y FortiGate-VM.

---

## Figura 055 – Editor de flujos de n8n (`http://10.0.10.10:5678`) en prueba de concepto

![Figura 055](figura-055-editor-de-n8n-en-http-10-0.png)

* **Qué se observa en la captura:** Interfaz web de **n8n** desplegada temporalmente en `http://10.0.10.10:5678` durante la fase de evaluación comparativa de motores de automatización.
* **Qué se realizó:** Se inició el diseño de un flujo de recepción de alertas de Wazuh mediante webhooks HTTP como prueba de concepto previa a Shuffle SOAR.

---

## Figura 056 – Nodo Webhook de n8n con URLs de prueba y producción

![Figura 056](figura-056-nodo-webhook-de-n8n-con-las-url.png)

* **Qué se observa en la captura:** Panel de configuración del nodo *Webhook* en n8n exhibiendo los endpoints HTTP `Test URL` y `Production URL` listos para recibir peticiones `POST` JSON.
* **Qué se realizó:** Se definió el punto de entrada HTTP para la prueba de concepto de integración con alertas del SIEM.

---

## Figura 057 – Nodo condicional `If` evaluando `data.src_ip`

![Figura 057](figura-057-nodo-if-condicion-sobre-el-campo-data.png)

* **Qué se observa en la captura:** Regla de filtrado en el nodo *If* verificando la existencia y validez del campo `data.src_ip` dentro del cuerpo JSON entrante.
* **Qué se realizó:** Se incorporó validación de esquema para evitar disparos vacíos cuando una alerta carece de IP de origen atacante.

---

## Figura 058 – Prueba sintética con `curl` contra el webhook (`HTTP/1.1 200 OK`)

![Figura 058](figura-058-prueba-con-curl-contra-el-webhook-http.png)

* **Qué se observa en la captura:** Envío de carga útil simulada de la regla `100103` con IP `198.51.100.77` mediante `curl`, recibiendo respuesta **`HTTP/1.1 200 OK`**.
* **Qué se realizó:** Se comprobó la recepción y el enrutamiento interno del payload JSON en el flujo de prueba.

---

## Figura 059 – Historial de ejecuciones de n8n (`756 ms`)

![Figura 059](figura-059-historial-de-ejecuciones-de-n8n-ejecucion-exitosa.png)

* **Qué se observa en la captura:** Registro de auditoría de ejecuciones mostrando el procesamiento completo del webhook en **`756 ms`** con estado exitoso.
* **Qué se realizó:** Se midió la latencia de procesamiento del flujo automatizado ante eventos entrantes.

---

## Figura 060 – Registro de envío en Formspree (`[n8n SOAR] Alerta IP 198.51.100.77`)

![Figura 060](figura-060-formspree-proyecto-aviso-wazuh-envio-n8n-soar.png)

* **Qué se observa en la captura:** Consola de Formspree en el proyecto *"Aviso Wazuh"* confirmando la recepción del envío **`[n8n SOAR] Alerta IP 198.51.100.77 - Regla 100103`**.
* **Qué se realizó:** Se validó el despacho efectivo de notificaciones por correo a través del puente HTTPS.

---

## Figura 061 – Recepción del aviso de Formspree en el correo móvil del analista

![Figura 061](figura-061-recepcion-del-aviso-de-formspree-en-el.png)

* **Qué se observa en la captura:** Vista de bandeja de entrada móvil mostrando la notificación recibida con los detalles de la IP atacante y la regla disparada (destinatario ocultado).
* **Qué se realizó:** Se confirmó la entrega de extremo a extremo de las alertas del SOC hacia el dispositivo del analista.

---

## Figura 062 – Flujo de prueba con Webhook, nodo `If` y HTTP Request a Formspree

![Figura 062](figura-062-flujo-n8n-webhook-nodo-if-y-http.png)

* **Qué se observa en la captura:** Lienzo del flujo conectando secuencialmente los nodos `Webhook -> If -> HTTP Request (Formspree)`.
* **Qué se realizó:** Se estructuró la rama de notificación automatizada antes de incorporar la acción de bloqueo perimetral.

---

## Figura 063 – Flujo bifurcado hacia Formspree y API de FortiGate

![Figura 063](figura-063-flujo-n8n-con-dos-nodos-http-request.png)

* **Qué se observa en la captura:** Flujo ampliado con dos nodos `HTTP Request` paralelos tras el condicional `If`: uno dirigido a Formspree y otro hacia la API REST del FortiGate.
* **Qué se realizó:** Se probó la ejecución simultánea de alerta al analista y contención en el firewall perimetral.

---

## Figura 064 – Ejecución `#10` (`Prueba 5`) con respuesta `HTTP 200` de FortiOS

![Figura 064](figura-064-ejecucion-10-prueba-5-exito-en-512.png)

* **Qué se observa en la captura:** Detalle de ejecución completada en **`512 ms`** mostrando la respuesta JSON de FortiOS con **`status: success`**, `http_status: 200` y acción `add_users`.
* **Qué se realizó:** Se confirmó el formato exacto de carga útil JSON y cabeceras aceptado por FortiOS para banear direcciones IP vía API.

---

## Figura 065 – Ejecución `#25` (`Prueba 7`) con error de resolución DNS externa

![Figura 065](figura-065-ejecucion-25-prueba-7-error-en-http.png)

* **Qué se observa en la captura:** Fallo en el nodo `HTTP Request1` con mensaje *"The DNS server returned an error, perhaps the server is offline"* durante una pérdida de salida WAN.
* **Qué se realizó:** Se documentó la sensibilidad de las integraciones en la nube frente a cortes de Internet, reforzando la necesidad de un motor SOAR local como Shuffle.

---

## Figura 066 – Registro `"BLOQUEO EXITOSO en FortiGate"` en `active-responses.log`

![Figura 066](figura-066-active-responses-log-eventos-bloqueo-exitoso-en.png)

* **Qué se observa en la captura:** Entradas de `/var/ossec/logs/active-responses.log` confirmando la ejecución satisfactoria de `fortigate-ban.py` con el mensaje **`BLOQUEO EXITOSO en FortiGate`** para la IP atacante.
* **Qué se realizó:** Se validó la contención nativa directa desde Wazuh Manager sobre el firewall perimetral sin depender de conectividad externa.

---

## Figura 067 – Diagnóstico en `ossec.log` sobre integrador `custom-n8n`

![Figura 067](figura-067-ossec-log-wazuh-integratord-no-encuentra-custom.png)

* **Qué se observa en la captura:** Mensajes de `wazuh-integratord` en `ossec.log` indicando ausencia del script `custom-n8n` y respuesta `HTTP 404` al invocar un webhook inactivo.
* **Qué se realizó:** Se auditó el comportamiento del integrador de Wazuh durante la transición entre prototipos.

---

## Figura 068 – Trazas de ejecución de `wazuh-integratord` en `ossec.log`

![Figura 068](figura-068-ossec-log-mensajes-de-wazuh-integratord-sobre.png)

* **Qué se observa en la captura:** Salida detallada del demonio `wazuh-integratord` despachando alertas de nivel alto hacia el módulo de integración configurado.
* **Qué se realizó:** Se verificó el disparo automático de webhooks desde Wazuh ante reglas personalizadas (`level >= 10`).

---

## Figura 069 – Panel Wazuh Threat Hunting con 94 alertas de severidad `>= 10`

![Figura 069](figura-069-wazuh-threat-hunting-94-alertas-con-rule.png)

* **Qué se observa en la captura:** Vista *Threat Hunting* filtrada por `rule.level >= 10` contabilizando **94 alertas** e incluyendo el evento `cowrie.session.file_upload` asociado a `eicar.com.txt`.
* **Qué se realizó:** Se auditó la trazabilidad de intentos de carga de archivos maliciosos capturados por el honeypot en el panel del SOC.

---

## Figura 070 – Prueba de transferencia `scp` con archivo EICAR desde Kali Linux

![Figura 070](figura-070-kali-linux-creacion-del-archivo-eicar-y.png)

* **Qué se observa en la captura:** Terminal de Kali Linux generando el archivo de prueba EICAR y ejecutando `scp -P 2222` hacia `10.244.70.227`, donde Cowrie registra el intento y responde `Operation unsupported`.
* **Qué se realizó:** Se simuló la fase de transferencia de herramientas (`MITRE T1105`) contra el honeypot expuesto en la WAN.

---

## Figura 071 – Retiro de `custom-n8n.py` fuera de `/var/ossec/integrations`

![Figura 071](figura-071-respaldo-de-custom-n8n-py-fuera-de.png)

* **Qué se observa en la captura:** Respaldo del script de prueba `custom-n8n.py` fuera del directorio activo de integraciones de Wazuh y verificación de `wazuh-analysisd`.
* **Qué se realizó:** Se limpió el directorio de integraciones del SIEM previo al despliegue definitivo de Shuffle SOAR.

---

## Figura 072 – Detención y eliminación del contenedor `n8n-soar`

![Figura 072](figura-072-detencion-y-eliminacion-del-contenedor-n8n-soar.png)

* **Qué se observa en la captura:** Comandos `docker stop` y `docker rm` eliminando el contenedor `n8n-soar` y comprobación de la memoria RAM liberada en `UBU-SOC`.
* **Qué se realizó:** Se descartó definitivamente n8n para concentrar los recursos de cómputo en la plataforma SOAR nativa **Shuffle**.

---

## Figura 073 – Ajuste de memoria Java en `shuffle-opensearch` (`docker-compose.yml`)

![Figura 073](figura-073-revision-de-la-definicion-del-servicio-shuffle.png)

* **Qué se observa en la captura:** Definición del servicio `shuffle-opensearch` en `~/laboratorio/Shuffle/docker-compose.yml` mostrando los parámetros `OPENSEARCH_JAVA_OPTS` (`-Xms512m -Xmx512m`).
* **Qué se realizó:** Se acotó el consumo de memoria JVM de OpenSearch para permitir su ejecución estable junto a Wazuh y Cowrie.

---

## Figura 074 – Saturación de partición `/dev/sda2` al `100%` durante el despliegue

![Figura 074](figura-074-particion-dev-sda2-40-gb-al-100.png)

* **Qué se observa en la captura:** Salida de `df -h` evidenciando `/dev/sda2` (`40 GB`) al **`100%` de capacidad** mientras se descargaban las imágenes de Shuffle.
* **Qué se realizó:** Se identificó la falta de espacio en disco como causa raíz del fallo de arranque de los contenedores SOAR.

---

## Figura 075 – Diagnóstico de espacio reclamable en Docker (`13.25 GB`)

![Figura 075](figura-075-docker-system-df-13-25-gb-reclamables.png)

* **Qué se observa en la captura:** Tabla de `docker system df` indicando **`13.25 GB` reclamables** en imágenes en desuso y caché de construcción.
* **Qué se realizó:** Se cuantificó el espacio recuperable antes de ejecutar la purga de imágenes innecesarias.

---

## Figura 076 – Purga de imágenes sin uso con `docker image prune -a -f`

![Figura 076](figura-076-docker-image-prune-a-f-563-6.png)

* **Qué se observa en la captura:** Ejecución de `docker image prune -a -f` recuperando `563.6 MB` adicionales de capas de imágenes no referenciadas.
* **Qué se realizó:** Se liberó espacio en disco preservando únicamente las imágenes activas de Wazuh, Cowrie y Shuffle.

---

## Figura 077 – Remapeo del puerto `9201:9200` en Shuffle OpenSearch

![Figura 077](figura-077-remapeo-del-puerto-9200-9200-a-9201.png)

* **Qué se observa en la captura:** Edición de `~/laboratorio/Shuffle/docker-compose.yml` cambiando el mapeo externo de OpenSearch de `9200:9200` a **`9201:9200`** y levantamiento exitoso con `docker-compose up -d`.
* **Qué se realizó:** Se resolvió definitivamente el conflicto de puertos con el indexador de Wazuh (`9200/TCP`).

---

## Figura 078 – Interfaz web de Shuffle SOAR operativa en el puerto `3001`

![Figura 078](figura-078-interfaz-web-de-shuffle-puerto-3001-lista.png)

* **Qué se observa en la captura:** Consola web de **Shuffle** accesible en `http://10.0.10.10:3001` lista para crear flujos de trabajo en la organización del SOC.
* **Qué se realizó:** Se completó el despliegue y acceso administrativo de la plataforma SOAR local.

---

## Figura 079 – Verificación de espacio libre tras optimización (`8.4 GB` libres)

![Figura 079](figura-079-df-h-44-gb-totales-8-4.png)

* **Qué se observa en la captura:** Salida de `df -h /` mostrando `44 GB` totales con **`8.4 GB` disponibles** (`80%` de uso).
* **Qué se realizó:** Se confirmó margen operativo suficiente en disco para los índices y workers de Shuffle.

---

## Figura 080 – Playbook `Wazuh-shufle-soar` con Webhook, HTTP y Email

![Figura 080](figura-080-shuffle-workflow-wazuh-shufle-soar-con-los.png)

* **Qué se observa en la captura:** Editor visual de Shuffle mostrando el playbook **`Wazuh-shufle-soar`** compuesto por el disparador `Webhook 1`, el nodo `Http 1` (API de FortiGate) y el nodo de correo electrónico.
* **Qué se realizó:** Se diseñó la automatización integral de contención perimetral y notificación al analista SOC.

---

## Figura 081 – Simulación de ataque SSH desde Kali Linux (`10.244.70.144`)

![Figura 081](figura-081-kali-linux-ssh-al-honeypot-10-244.png)

* **Qué se observa en la captura:** Terminal de Kali Linux (`eth0` en `10.244.70.144/24`) conectándose por SSH al puerto `2222` del honeypot (`10.244.70.227`) y ejecutando `whoami`.
* **Qué se realizó:** Se ejecutó tráfico hostil real desde una máquina atacante externa para validar la detección y orquestación completa.

---

## Figura 082 – Contenedores `shuffle-backend` y `shuffle-orborus` en ejecución

![Figura 082](figura-082-contenedores-shuffle-backend-y-shuffle-orborus-y.png)

* **Qué se observa en la captura:** Salida de `docker ps` y registros de `shuffle-orborus` supervisando la cola de ejecución de playbooks.
* **Qué se realizó:** Se auditó la comunicación interna entre el backend de Shuffle y su orquestador de contenedores `orborus`.

---

## Figura 083 – Despliegue de workers de Shuffle en modo Docker Swarm

![Figura 083](figura-083-registros-de-orborus-despliegue-del-worker-ghcr.png)

* **Qué se observa en la captura:** Logs de `orborus` desplegando dinámicamente contenedores `ghcr.io/shuffle/shuffle-worker` al activarse un flujo.
* **Qué se realizó:** Se verificó la capacidad de ejecución aislada de acciones del playbook mediante workers efímeros.

---

## Figura 084 – Ajuste de `SHUFFLE_SWARM_CONFIG` en `docker-compose.yml` y `.env`

![Figura 084](figura-084-ajuste-de-shuffle-swarm-config-en-docker.png)

* **Qué se observa en la captura:** Parámetro `SHUFFLE_SWARM_CONFIG=run` configurado en los archivos de despliegue de Shuffle para evitar errores de creación de servicios en hosts single-node.
* **Qué se realizó:** Se estabilizó el lanzamiento de workers de Shuffle mediante `docker run` directo en el demonio local.

---

## Figura 085 – Playbook `Wazuh-shuffle-soar` con Webhook activo (`running`)

![Figura 085](figura-085-flujo-wazuh-shuffle-soar-nodo-webhook-en.png)

* **Qué se observa en la captura:** Flujo `Wazuh-shuffle-soar` con el nodo disparador *Webhook* iniciado (`running`) y listo para recibir alertas desde Wazuh Manager.
* **Qué se realizó:** Se dejó en escucha permanente el endpoint local de integración SOAR.

---

## Figura 086 – Configuración del nodo HTTP hacia FortiOS (`$exec.data.src_ip`)

![Figura 086](figura-086-configuracion-del-nodo-http-en-shuffle-post.png)

* **Qué se observa en la captura:** Parámetros del nodo `Http 1` enviando una solicitud `POST` a `/api/v2/monitor/user/banned/add_users` del FortiGate (`10.0.10.1`) con el cuerpo JSON `{"ip_addresses": ["$exec.data.src_ip"]}`.
* **Qué se realizó:** Se parametrizó dinámicamente la extracción de la IP atacante desde la alerta recibida de Wazuh para ejecutar el baneo automático.

---

## Figura 087 – Ejecución en curso (`EXECUTING`) con `src_ip: 10.244.70.144`

![Figura 087](figura-087-ejecucion-executing-del-playbook-con-src-ip.png)

* **Qué se observa en la captura:** Monitor de ejecuciones de Shuffle mostrando el playbook en estado **`EXECUTING`** tras recibir la alerta de la regla `100101` con `src_ip: 10.244.70.144`.
* **Qué se realizó:** Se comprobó el disparo inmediato del flujo SOAR ante un inicio de sesión en el honeypot.

---

## Figura 088 – Ejecución completada (`FINISHED`) de los nodos `Webhook 1` y `Http 1`

![Figura 088](figura-088-ejecucion-finished-del-playbook-nodos-webhook-1.png)

* **Qué se observa en la captura:** Estado final **`FINISHED`** en el historial de Shuffle con ambos nodos (`Webhook 1` y `Http 1`) marcados en verde.
* **Qué se realizó:** Se confirmó el procesamiento sin errores de la cadena de automatización.

---

## Figura 089 – Inspección de respuesta `http_status: 400` durante ajuste de payload

![Figura 089](figura-089-resultado-del-nodo-http-1-respuesta-de.png)

* **Qué se observa en la captura:** Salida JSON del nodo `Http 1` mostrando `http_status: 400` de FortiOS antes de corregir el formato de comillas en la variable `$exec.data.src_ip`.
* **Qué se realizó:** Se depuró la serialización JSON del cuerpo `POST` usando el inspector de resultados de Shuffle.

---

## Figura 090 – Reinicio de Wazuh tras añadir la integración oficial con Shuffle

![Figura 090](figura-090-reinicio-de-wazuh-y-verificacion-de-wazuh.png)

* **Qué se observa en la captura:** Reinicio de `single-node-wazuh.manager-1` y verificación del proceso `wazuh-integratord` tras añadir `<name>shuffle</name>` en `ossec.conf`.
* **Qué se realizó:** Se enlazó el integrador nativo de Wazuh con la URL del webhook de Shuffle SOAR.

---

## Figura 091 – Eventos de `wazuh-integratord` asociados a Shuffle en `ossec.log`

![Figura 091](figura-091-ossec-log-eventos-de-wazuh-integratord-asociados.png)

* **Qué se observa en la captura:** Líneas de `/var/ossec/logs/ossec.log` confirmando el envío exitoso de alertas desde `wazuh-integratord` hacia el webhook local de Shuffle.
* **Qué se realizó:** Se validó la entrega interna de eventos entre contenedores Docker (`Wazuh -> Shuffle`).

---

## Figura 092 – Alertas `100101` y `100102` (`whoami`) registradas en `alerts.json`

![Figura 092](figura-092-alerts-json-alertas-de-las-reglas-100101.png)

* **Qué se observa en la captura:** Registros JSON completos en `alerts.json` capturando el acceso SSH (`100101`) y la ejecución del comando `whoami` (`100102`) por el atacante.
* **Qué se realizó:** Se corroboró la conservación forense de la IP real del atacante y los comandos introducidos en la sesión engañosa.

---

## Figura 093 – Visualización de reglas `100102` (`T1059.004`) y `100101` (`T1110`) en Wazuh

![Figura 093](figura-093-wazuh-security-alerts-regla-100102-t1059-004.png)

* **Qué se observa en la captura:** Panel *Wazuh Security Alerts* mostrando las alertas de nivel `11` (`T1059.004`) y nivel `10` (`T1110`) originadas en `10.244.70.144`.
* **Qué se realizó:** Se verificó la clasificación automática bajo el marco MITRE ATT&CK en el tablero del SOC.

---

## Figura 094 – Histórico de alertas del 03-dic (`10.207.142.144`) y evento `502`

![Figura 094](figura-094-wazuh-security-alerts-del-03-dic-reglas.png)

* **Qué se observa en la captura:** Listado cronológico de alertas en Wazuh Dashboard mostrando eventos `100101`, `100102` desde `10.207.142.144` y el evento `502` (*Wazuh server started*).
* **Qué se realizó:** Se auditó la continuidad operativa del monitoreo entre sesiones de prueba.

---

## Figura 095 – Carga útil recibida en el Webhook de Shuffle (`rule_id: 100101`)

![Figura 095](figura-095-ejecucion-del-playbook-con-origen-webhook-titulo.png)

* **Qué se observa en la captura:** Inspector de ejecución en Shuffle mostrando los campos parseados desde Wazuh (`title`, `rule_id: 100101`, `src_ip`).
* **Qué se realizó:** Se confirmó que Shuffle desestructura correctamente los metadatos de la alerta para alimentar los nodos siguientes.

---

## Figura 096 – Configuración del nodo de correo electrónico en Shuffle

![Figura 096](figura-096-configuracion-del-nodo-de-correo-asunto-alerta.png)

* **Qué se observa en la captura:** Formulario del nodo `email_1` configurado con asunto dinámico **`Alerta SOAR Wazuh - Regla $exec.rule`** y cuerpo descriptivo del incidente.
* **Qué se realizó:** Se estandarizó la plantilla de notificación ejecutiva enviada al equipo de respuesta ante incidentes.

---

## Figura 097 – Ejecución final exitosa de `Http 1` y `email_1` (`Email sent`)

![Figura 097](figura-097-ejecucion-final-nodo-http-y-nodo-email.png)

* **Qué se observa en la captura:** Resultado final del playbook en Shuffle mostrando tanto el bloqueo HTTP en FortiGate como el nodo `email_1` con estado **`Email sent`** (destinatario ocultado).
* **Qué se realizó:** Se validó la ejecución simultánea y exitosa de las dos acciones de respuesta del playbook SOAR.

---

## Figura 098 – Verificación de IP bloqueada en FortiGate (`192.168.100.120`)

![Figura 098](figura-098-fortigate-diagnose-user-banned-ip-list-con.png)

* **Qué se observa en la captura:** Salida de `diagnose user banned-ip list` en la CLI de FortiGate listando la IP **`192.168.100.120`** en cuarentena con causa `Administrative` y temporizador de 5 minutos.
* **Qué se realizó:** Se confirmó en el firewall perimetral el bloqueo efectivo ordenado por Shuffle SOAR.

---

## Figura 099 – Notificación móvil `"Alerta SOAR Wazuh - Regla 100102"` en Gmail

![Figura 099](figura-099-notificacion-movil-alerta-soar-wazuh-regla-100102.png)

* **Qué se observa en la captura:** Notificación emergente en teléfono móvil mostrando el correo **`Alerta SOAR Wazuh - Regla 100102`** entregado vía Gmail.
* **Qué se realizó:** Se evidenció la recepción inmediata de alertas críticas del SOC fuera de la consola web.

---

## Figura 100 – Limpieza adicional de imágenes (`213.1 MB`) y vacuum de journald

![Figura 100](figura-100-docker-image-prune-213-1-mb-recuperados.png)

* **Qué se observa en la captura:** Ejecución de `docker image prune` (`213.1 MB` recuperados) y `journalctl --vacuum-time` mientras `/dev/sda2` seguía reportando `100%` por crecimiento de logs JSON de contenedores.
* **Qué se realizó:** Se diagnosticó el origen del consumo de disco tras las pruebas intensivas de orquestación.

---

## Figura 101 – Identificación de directorios con mayor consumo en `/dev/sda2`

![Figura 101](figura-101-df-h-dev-sda2-al-100-y.png)

* **Qué se observa en la captura:** Salida de `df -h` y análisis `du` localizando el crecimiento acumulado dentro de `/var/lib/docker/containers/`.
* **Qué se realizó:** Se identificaron los archivos `*-json.log` de los contenedores activos como responsables de la saturación.

---

## Figura 102 – Truncado de registros en `/var/log` y purga de volúmenes huérfanos

![Figura 102](figura-102-truncate-de-logs-en-var-log-y.png)

* **Qué se observa en la captura:** Ejecución de `truncate -s 0` sobre bitácoras del sistema en `/var/log` y `docker volume prune -f`.
* **Qué se realizó:** Se depuraron registros rotados del sistema operativo sin detener los servicios del laboratorio.

---

## Figura 103 – Truncado de los archivos `*-json.log` de contenedores Docker

![Figura 103](figura-103-truncado-de-los-logs-json-de-contenedores.png)

* **Qué se observa en la captura:** Vaciado controlado (`truncate -s 0 /var/lib/docker/containers/*/*-json.log`) liberando bloques retenidos en el sistema de archivos.
* **Qué se realizó:** Se recuperó espacio crítico de forma segura manteniendo intactos los volúmenes persistentes de Wazuh, Cowrie y Shuffle.

---

## Figura 104 – Estado saludable del disco tras la limpieza (`76%` de uso)

![Figura 104](figura-104-df-h-tras-la-limpieza-dev-sda2.png)

* **Qué se observa en la captura:** Salida de `df -h` confirmando que `/dev/sda2` descendió del `100%` al **`76%` de ocupación**.
* **Qué se realizó:** Se restableció la salud del almacenamiento del servidor `UBU-SOC`.

---

## Figura 105 – Reinicio y verificación de `shuffle-opensearch` tras el saneamiento

![Figura 105](figura-105-reinicio-de-shuffle-opensearch-y-verificacion-del.png)

* **Qué se observa en la captura:** Reinicio controlado de `shuffle-opensearch` y comprobación con `docker ps` mostrando toda la pila SOAR en estado `Up`.
* **Qué se realizó:** Se garantizó que el motor de persistencia de Shuffle quedara plenamente operativo tras liberar el almacenamiento.
