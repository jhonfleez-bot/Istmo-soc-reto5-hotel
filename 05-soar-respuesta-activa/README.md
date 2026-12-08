# Objetivo 5 – Orquestación SOAR y Respuesta Activa Perimetral (Shuffle + FortiGate)

## Descripción del objetivo cumplido

Automatizar la respuesta ante incidentes conectando Wazuh con Shuffle SOAR (`Wazuh-shuffle-soar`) para clasificar alertas críticas, enviar notificaciones por correo y ejecutar el script `fortigate-ban.py` que bloquea la IP atacante vía API REST en FortiGate.

## Criterios técnicos verificados

- Integración saliente de Wazuh enviando alertas de nivel alto al webhook de Shuffle.
- Playbook SOAR ejecutando notificación y respuesta activa sin intervención manual.
- Bloqueo efectivo en FortiGate verificado mediante pérdida inmediata de conectividad del atacante.

## Evidencias documentadas (72 figuras)

### Figura 34

![Figura 34](evidencias/figura-034-creacion-del-script-fortigate-ban-py-en.png)

Figura 34. Creación del script fortigate-ban.py en /var/ossec/active-response/bin (token redactado).

### Figura 35

![Figura 35](evidencias/figura-035-permisos-del-script-root-wazuh-modo-750.png)

Figura 35. Permisos del script: root:wazuh, modo 750.

### Figura 36

![Figura 36](evidencias/figura-036-bloque-command-active-response-en-ossec-conf.png)

Figura 36. Bloque command / active-response en ossec.conf para fortigate-ban.

### Figura 37

![Figura 37](evidencias/figura-037-reinicio-de-los-demonios-de-wazuh-tras.png)

Figura 37. Reinicio de los demonios de Wazuh tras configurar la respuesta activa.

### Figura 38

![Figura 38](evidencias/figura-038-active-responses-log-errores-http-429-y.png)

Figura 38. active-responses.log: errores HTTP 429 y HTTP 403 al invocar la API del FortiGate para 10.51.54.144.

### Figura 39

![Figura 39](evidencias/figura-039-llamada-de-validacion-con-curl-y-access.png)

Figura 39. Llamada de validación con curl y access_token en URL: respuesta 401 Unauthorized (token redactado).

### Figura 40

![Figura 40](evidencias/figura-040-diagnose-user-banned-ip-list-en-fortigate.png)

Figura 40. diagnose user banned-ip list en FortiGate: lista de IP baneadas vacía.

### Figura 41

![Figura 41](evidencias/figura-041-parametros-smtp-del-integrador-custom-notify-py.png)

Figura 41. Parámetros SMTP del integrador custom-notify.py (STARTTLS, puerto 587; correo redactado).

### Figura 42

![Figura 42](evidencias/figura-042-prueba-con-tmp-test-alert-json-smtpserverdisconnected.png)

Figura 42. Prueba con /tmp/test_alert.json: SMTPServerDisconnected: Connection unexpectedly closed.

### Figura 43

![Figura 43](evidencias/figura-043-segundo-intento-con-smtp-ssl-puerto-465.png)

Figura 43. Segundo intento con SMTP_SSL (puerto 465) con el mismo resultado.

### Figura 44

![Figura 44](evidencias/figura-044-resolucion-dns-de-smtp-gmail-com-desde.png)

Figura 44. Resolución DNS de smtp.gmail.com desde el contenedor (192.178.219.109).

### Figura 45

![Figura 45](evidencias/figura-045-forward-traffic-en-fortigate-sesiones-de-ubu.png)

Figura 45. Forward Traffic en FortiGate: sesiones de UBU-SOC (10.0.10.10) aceptadas por la política LAN-a-WAN (1).

### Figura 46

![Figura 46](evidencias/figura-046-endpoint-formspree-del-proyecto-aviso-wazuh-usado.png)

Figura 46. Endpoint Formspree del proyecto "Aviso Wazuh" usado como canal alterno vía webhook HTTPS.

### Figura 47

![Figura 47](evidencias/figura-047-saneamiento-de-docker-996-4-mb-recuperados.png)

Figura 47. Saneamiento de Docker: 996.4 MB recuperados y /dev/sda2 con 8.0 GB libres (79%).

### Figura 48

![Figura 48](evidencias/figura-048-despliegue-de-shuffle-error-bind-for-0.png)

Figura 48. Despliegue de Shuffle: error "Bind for 0.0.0.0:9200 failed: port is already allocated".

### Figura 49

![Figura 49](evidencias/figura-049-recursos-en-ubu-soc-5-1-gb.png)

Figura 49. Recursos en UBU-SOC: 5.1 GB libres en disco (87%), 9.78 GB reclamables y 3.5 GiB de RAM disponible.

### Figura 50

![Figura 50](evidencias/figura-050-fijacion-de-dns-estaticos-dns-conf-y.png)

Figura 50. Fijación de DNS estáticos (dns.conf) y error de resolución al descargar n8nio/n8n:latest.

### Figura 51

![Figura 51](evidencias/figura-051-ping-a-8-8-8-8-desde.png)

Figura 51. ping a 8.8.8.8 desde 10.0.10.10: Destination Host Unreachable (100% de pérdida).

### Figura 52

![Figura 52](evidencias/figura-052-ip-route-ip-neigh-en-ubu-soc.png)

Figura 52. ip route && ip neigh en UBU-SOC: los gateways 10.0.10.1 (ens33) y 172.16.10.1 (ens37) aparecen en estado FAILED.

### Figura 53

![Figura 53](evidencias/figura-053-cli-de-fortigate-diagnose-user-banned-ip.png)

Figura 53. CLI de FortiGate: diagnose user banned-ip clear y revisión de las interfaces físicas (get system interface physical).

### Figura 54

![Figura 54](evidencias/figura-054-ubu-soc-ip-route-ip-neigh-con.png)

Figura 54. UBU-SOC: ip route && ip neigh con 10.0.10.1 REACHABLE y 172.16.10.1 STALE tras restablecer el FortiGate.

### Figura 55

![Figura 55](evidencias/figura-055-editor-de-n8n-en-http-10-0.png)

Figura 55. Editor de n8n en http://10.0.10.10:5678: creación del flujo de trabajo.

### Figura 56

![Figura 56](evidencias/figura-056-nodo-webhook-de-n8n-con-las-url.png)

Figura 56. Nodo Webhook de n8n con las URL de prueba y producción.

### Figura 57

![Figura 57](evidencias/figura-057-nodo-if-condicion-sobre-el-campo-data.png)

Figura 57. Nodo If: condición sobre el campo data.src_ip del cuerpo recibido.

### Figura 58

![Figura 58](evidencias/figura-058-prueba-con-curl-contra-el-webhook-http.png)

Figura 58. Prueba con curl contra el webhook: HTTP/1.1 200 OK (regla 100103, IP 198.51.100.77).

### Figura 59

![Figura 59](evidencias/figura-059-historial-de-ejecuciones-de-n8n-ejecucion-exitosa.png)

Figura 59. Historial de ejecuciones de n8n: ejecución exitosa en 756 ms.

### Figura 60

![Figura 60](evidencias/figura-060-formspree-proyecto-aviso-wazuh-envio-n8n-soar.png)

Figura 60. Formspree (proyecto "Aviso Wazuh"): envío "\[n8n SOAR\] Alerta IP 198.51.100.77 - Regla 100103".

### Figura 61

![Figura 61](evidencias/figura-061-recepcion-del-aviso-de-formspree-en-el.png)

Figura 61. Recepción del aviso de Formspree en el correo móvil (dirección de destino ocultada).

### Figura 62

![Figura 62](evidencias/figura-062-flujo-n8n-webhook-nodo-if-y-http.png)

Figura 62. Flujo n8n: Webhook, nodo If y HTTP Request hacia Formspree.

### Figura 63

![Figura 63](evidencias/figura-063-flujo-n8n-con-dos-nodos-http-request.png)

Figura 63. Flujo n8n con dos nodos HTTP Request: Formspree y FortiGate.

### Figura 64

![Figura 64](evidencias/figura-064-ejecucion-10-prueba-5-exito-en-512.png)

Figura 64. Ejecución \#10 ("Prueba 5"): éxito en 512 ms con respuesta de FortiOS status success (HTTP 200, action add_users).

### Figura 65

![Figura 65](evidencias/figura-065-ejecucion-25-prueba-7-error-en-http.png)

Figura 65. Ejecución \#25 ("Prueba 7"): error en HTTP Request1, "The DNS server returned an error, perhaps the server is offline".

### Figura 66

![Figura 66](evidencias/figura-066-active-responses-log-eventos-bloqueo-exitoso-en.png)

Figura 66. active-responses.log: eventos "BLOQUEO EXITOSO en FortiGate" para la IP atacante.

### Figura 67

![Figura 67](evidencias/figura-067-ossec-log-wazuh-integratord-no-encuentra-custom.png)

Figura 67. ossec.log: wazuh-integratord no encuentra custom-n8n y curl desde el contenedor al webhook de n8n devuelve HTTP 404.

### Figura 68

![Figura 68](evidencias/figura-068-ossec-log-mensajes-de-wazuh-integratord-sobre.png)

Figura 68. ossec.log: mensajes de wazuh-integratord sobre la integración custom-n8n.

### Figura 69

![Figura 69](evidencias/figura-069-wazuh-threat-hunting-94-alertas-con-rule.png)

Figura 69. Wazuh Threat Hunting: 94 alertas con rule.level \>= 10; el listado incluye cowrie.session.file_upload de eicar.com.txt.

### Figura 70

![Figura 70](evidencias/figura-070-kali-linux-creacion-del-archivo-eicar-y.png)

Figura 70. Kali Linux: creación del archivo EICAR y transferencia por scp al puerto 2222 del honeypot (10.244.70.227); Cowrie responde "Operation unsupported".

### Figura 71

![Figura 71](evidencias/figura-071-respaldo-de-custom-n8n-py-fuera-de.png)

Figura 71. Respaldo de custom-n8n.py fuera de integrations y reinicio; analysisd advierte que la lista ioc-atacantes no se pudo cargar y la regla 100104 se ignora.

### Figura 72

![Figura 72](evidencias/figura-072-detencion-y-eliminacion-del-contenedor-n8n-soar.png)

Figura 72. Detención y eliminación del contenedor n8n-soar y revisión de memoria libre.

### Figura 73

![Figura 73](evidencias/figura-073-revision-de-la-definicion-del-servicio-shuffle.png)

Figura 73. Revisión de la definición del servicio shuffle-opensearch y sus opciones de memoria Java en docker-compose.yml.

### Figura 74

![Figura 74](evidencias/figura-074-particion-dev-sda2-40-gb-al-100.png)

Figura 74. Partición /dev/sda2 (40 GB) al 100 % de uso durante el despliegue de Shuffle (port is already allocated).

### Figura 75

![Figura 75](evidencias/figura-075-docker-system-df-13-25-gb-reclamables.png)

Figura 75. docker system df: 13.25 GB reclamables en imágenes.

### Figura 76

![Figura 76](evidencias/figura-076-docker-image-prune-a-f-563-6.png)

Figura 76. docker image prune -a -f: 563.6 MB recuperados.

### Figura 77

![Figura 77](evidencias/figura-077-remapeo-del-puerto-9200-9200-a-9201.png)

Figura 77. Remapeo del puerto 9200:9200 a 9201:9200 en docker-compose.yml y nuevo docker-compose up -d.

### Figura 78

![Figura 78](evidencias/figura-078-interfaz-web-de-shuffle-puerto-3001-lista.png)

Figura 78. Interfaz web de Shuffle (puerto 3001): lista de workflows vacía en la organización.

### Figura 79

![Figura 79](evidencias/figura-079-df-h-44-gb-totales-8-4.png)

Figura 79. df -h /: 44 GB totales, 8.4 GB libres (80 %) en UBU-SOC.

### Figura 80

![Figura 80](evidencias/figura-080-shuffle-workflow-wazuh-shufle-soar-con-los.png)

Figura 80. Shuffle: workflow "Wazuh-shufle-soar" con los nodos Webhook 1, Http 1 y el nodo de correo electrónico.

### Figura 81

![Figura 81](evidencias/figura-081-kali-linux-ssh-al-honeypot-10-244.png)

Figura 81. Kali Linux: ssh al honeypot (10.244.70.227:2222) con whoami y direccionamiento del atacante (eth0 10.244.70.144/24).

### Figura 82

![Figura 82](evidencias/figura-082-contenedores-shuffle-backend-y-shuffle-orborus-y.png)

Figura 82. Contenedores shuffle-backend y shuffle-orborus y registros de orborus.

### Figura 83

![Figura 83](evidencias/figura-083-registros-de-orborus-despliegue-del-worker-ghcr.png)

Figura 83. Registros de orborus: despliegue del worker ghcr.io/shuffle/shuffle-worker en modo swarm.

### Figura 84

![Figura 84](evidencias/figura-084-ajuste-de-shuffle-swarm-config-en-docker.png)

Figura 84. Ajuste de SHUFFLE_SWARM_CONFIG en docker-compose.yml y .env.

### Figura 85

![Figura 85](evidencias/figura-085-flujo-wazuh-shuffle-soar-nodo-webhook-en.png)

Figura 85. Flujo "Wazuh-shuffle-soar": nodo Webhook en estado running.

### Figura 86

![Figura 86](evidencias/figura-086-configuracion-del-nodo-http-en-shuffle-post.png)

Figura 86. Configuración del nodo HTTP en Shuffle: POST a la API de FortiOS con ip_addresses tomado de \$exec.data.src_ip.

### Figura 87

![Figura 87](evidencias/figura-087-ejecucion-executing-del-playbook-con-src-ip.png)

Figura 87. Ejecución EXECUTING del playbook con src_ip 10.244.70.144 y regla 100101.

### Figura 88

![Figura 88](evidencias/figura-088-ejecucion-finished-del-playbook-nodos-webhook-1.png)

Figura 88. Ejecución FINISHED del playbook: nodos Webhook 1 y Http 1.

### Figura 89

![Figura 89](evidencias/figura-089-resultado-del-nodo-http-1-respuesta-de.png)

Figura 89. Resultado del nodo HTTP 1: respuesta de FortiOS con http_status 400 en una de las pruebas.

### Figura 90

![Figura 90](evidencias/figura-090-reinicio-de-wazuh-y-verificacion-de-wazuh.png)

Figura 90. Reinicio de Wazuh y verificación de wazuh-integratord tras añadir la integración con Shuffle.

### Figura 91

![Figura 91](evidencias/figura-091-ossec-log-eventos-de-wazuh-integratord-asociados.png)

Figura 91. ossec.log: eventos de wazuh-integratord asociados a la integración con Shuffle.

### Figura 92

![Figura 92](evidencias/figura-092-alerts-json-alertas-de-las-reglas-100101.png)

Figura 92. alerts.json: alertas de las reglas 100101 y 100102 con el comando whoami ejecutado por el atacante.

### Figura 93

![Figura 93](evidencias/figura-093-wazuh-security-alerts-regla-100102-t1059-004.png)

Figura 93. Wazuh Security Alerts: regla 100102 (T1059.004, nivel 11) y 100101 (T1110, nivel 10) desde 10.244.70.144.

### Figura 94

![Figura 94](evidencias/figura-094-wazuh-security-alerts-del-03-dic-reglas.png)

Figura 94. Wazuh Security Alerts del 03-dic: reglas 100101 y 100102 desde 10.207.142.144 y evento 502 (Wazuh server started).

### Figura 95

![Figura 95](evidencias/figura-095-ejecucion-del-playbook-con-origen-webhook-titulo.png)

Figura 95. Ejecución del playbook con origen webhook: título y rule_id 100101 recibidos desde Wazuh.

### Figura 96

![Figura 96](evidencias/figura-096-configuracion-del-nodo-de-correo-asunto-alerta.png)

Figura 96. Configuración del nodo de correo: asunto "Alerta SOAR Wazuh - Regla \$exec.rule" y cuerpo del mensaje.

### Figura 97

![Figura 97](evidencias/figura-097-ejecucion-final-nodo-http-y-nodo-email.png)

Figura 97. Ejecución final: nodo HTTP y nodo email_1 con "Email sent" (destinatario ocultado).

### Figura 98

![Figura 98](evidencias/figura-098-fortigate-diagnose-user-banned-ip-list-con.png)

Figura 98. FortiGate: diagnose user banned-ip list con la IP 192.168.100.120 bloqueada (causa Administrative, 5 minutos).

### Figura 99

![Figura 99](evidencias/figura-099-notificacion-movil-alerta-soar-wazuh-regla-100102.png)

Figura 99. Notificación móvil "Alerta SOAR Wazuh - Regla 100102" recibida en Gmail.

### Figura 100

![Figura 100](evidencias/figura-100-docker-image-prune-213-1-mb-recuperados.png)

Figura 100. docker image prune: 213.1 MB recuperados y vacuum de journals (0 B); el disco continúa al 100 %.

### Figura 101

![Figura 101](evidencias/figura-101-df-h-dev-sda2-al-100-y.png)

Figura 101. df -h: /dev/sda2 al 100 % y listado de mayores consumos de espacio.

### Figura 102

![Figura 102](evidencias/figura-102-truncate-de-logs-en-var-log-y.png)

Figura 102. truncate de logs en /var/log y docker volume prune -f: 0 B recuperados; el disco sigue al 100 %.

### Figura 103

![Figura 103](evidencias/figura-103-truncado-de-los-logs-json-de-contenedores.png)

Figura 103. Truncado de los logs JSON de contenedores y docker system df; /dev/sda2 aún al 100 % (227 MB libres).

### Figura 104

![Figura 104](evidencias/figura-104-df-h-tras-la-limpieza-dev-sda2.png)

Figura 104. df -h tras la limpieza: /dev/sda2 al 76 % de uso.

### Figura 105

![Figura 105](evidencias/figura-105-reinicio-de-shuffle-opensearch-y-verificacion-del.png)

Figura 105. Reinicio de shuffle-opensearch y verificación del contenedor en ejecución.
