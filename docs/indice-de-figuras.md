# Índice de figuras

Cada figura del documento y la carpeta del repositorio donde está guardada.

| N.º | Archivo (ruta en el repositorio) | Descripción |
|---|---|---|
| 1 | `docs/arquitectura/figura-001-topologia-logica-final-del-laboratorio-wan-fortigate.png` | Topología lógica final del laboratorio: WAN, FortiGate-VM, LAN de gestión y DMZ (la IP de port1 mostrada es la de la sesión del 5-dic; cambia con la red). |
| 2 | `01-dmz-segmentacion/evidencias/figura-002-vmware-adaptador-de-red-2-de-ubu.png` | VMware: adaptador de red 2 de UBU-SOC conectado al Segmento de LAN dmz-soc (corresponde a ens37). |
| 3 | `01-dmz-segmentacion/evidencias/figura-003-vmware-adaptador-de-red-3-de-fortigate.png` | VMware: adaptador de red 3 de FortiGate-VM (port3) conectado al Segmento de LAN dmz-soc. |
| 4 | `01-dmz-segmentacion/evidencias/figura-004-ubu-soc-ping-a-10-0-10.png` | UBU-SOC: ping a 10.0.10.1 y ping -I ens37 a 172.16.10.1, ambos con 0% de pérdida de paquetes. |
| 5 | `01-dmz-segmentacion/evidencias/figura-005-windows-server-2022-ipconfig-all-con-ipv4.png` | Windows Server 2022: ipconfig /all con IPv4 10.0.10.15, puerta de enlace 10.0.10.1, DNS 8.8.8.8 y MAC 00-0C-29-AF-70-61. |
| 6 | `02-fortigate-publicacion/evidencias/figura-006-cli-de-fortigate-show-system-interface-port1.png` | CLI de FortiGate: show system interface port1 (modo DHCP, alias Wan, rol wan). |
| 7 | `02-fortigate-publicacion/evidencias/figura-007-cli-de-fortigate-show-system-interface-port2.png` | CLI de FortiGate: show system interface port2 (10.0.10.1/24, alias Lan, rol lan). |
| 8 | `02-fortigate-publicacion/evidencias/figura-008-cli-de-fortigate-show-system-interface-port3.png` | CLI de FortiGate: show system interface port3 (172.16.10.1/24, alias DMZ-Cowrie, rol dmz). |
| 9 | `02-fortigate-publicacion/evidencias/figura-009-cli-de-fortigate-get-system-interface-physical.png` | CLI de FortiGate: get system interface physical con port1 en 10.207.142.247/24 (DHCP), port2 en 10.0.10.1/24 y port3 en 172.16.10.1/24, todos en estado up. |
| 10 | `02-fortigate-publicacion/evidencias/figura-010-fortigate-gui-interfaces-dmz-cowrie-port3-172.png` | FortiGate (GUI): interfaces DMZ-Cowrie (port3) 172.16.10.1/24, Lan (port2) 10.0.10.1/24 con PING, HTTPS, SSH y HTTP, y Wan (port1) 192.168.100.122/24; la dirección WAN depende de la red puenteada en que se ejecute el laboratorio. |
| 11 | `02-fortigate-publicacion/evidencias/figura-011-fortigate-gui-objeto-virtual-ip-vip-ubuntu.png` | FortiGate (GUI): objeto Virtual IP VIP-Ubuntu-Cowrie en Wan (port1), TCP 2222 hacia 172.16.10.20:2222; Ubuntu_App se conserva de la línea base. |
| 12 | `02-fortigate-publicacion/evidencias/figura-012-fortigate-gui-politicas-dmz-a-lan-deny.png` | FortiGate (GUI): políticas DMZ-a-LAN-Deny (3) de port3 a port2 con acción DENY, LAN-a-WAN (1) con NAT y WAN-a-DMZ-Cowrie (2) con VIP-Ubuntu-Cowrie, TCP-2222 y NAT desactivado. |
| 13 | `honeypot-cowrie/evidencias/figura-013-docker-compose-yml-previo-al-traslado-el.png` | docker-compose.yml previo al traslado: el puerto 2222 se publicaba en 10.0.10.10. |
| 14 | `honeypot-cowrie/evidencias/figura-014-reemplazo-con-sed-de-10-0-10.png` | Reemplazo con sed de "10.0.10.10:2222:2222" por "172.16.10.20:2222:2222"; "docker compose up -d" falla (unknown shorthand flag) y la tabla 100 ya contiene la ruta por defecto por ens37. |
| 15 | `honeypot-cowrie/evidencias/figura-015-docker-compose-up-d-contenedor-cowrie-honeypot.png` | docker-compose up -d: contenedor cowrie-honeypot iniciado, socket escuchando en 172.16.10.20:2222 y regla "from 172.16.10.20 lookup 100". |
| 16 | `honeypot-cowrie/evidencias/figura-016-contenedores-activos-en-ubu-soc-cowrie-honeypot.png` | Contenedores activos en UBU-SOC: cowrie-honeypot (172.16.10.20:2222) y pila Wazuh 4.8.0. |
| 17 | `04-siem-wazuh/evidencias/figura-017-respaldo-de-docker-compose-yml-y-adicion.png` | Respaldo de docker-compose.yml y adición del volumen de logs de Cowrie al servicio wazuh.manager; el primer intento con "docker compose" falla (unknown shorthand flag) y se usa docker-compose. |
| 18 | `04-siem-wazuh/evidencias/figura-018-recreacion-de-la-pila-wazuh-con-el.png` | Recreación de la pila Wazuh con el nuevo volumen compartido (docker compose up -d). |
| 19 | `04-siem-wazuh/evidencias/figura-019-paridad-de-registros-cowrie-json-con-142.png` | Paridad de registros: cowrie.json con 142 líneas en el host y en el contenedor; ossec.log registra primero el ERROR (1103) por archivo inexistente y luego el INFO (1950) "Analyzing file". |
| 20 | `04-siem-wazuh/evidencias/figura-020-entrada-localfile-en-ossec-conf-y-confirmacion.png` | Entrada localfile en ossec.conf y confirmación del colector wazuh-logcollector (evento 1950) sobre cowrie.json. |
| 21 | `03-endpoint-windows/evidencias/figura-021-wazuh-discover-evento-del-agente-001-win.png` | Wazuh Discover: evento del agente 001 (WIN-D6N5FO12O31, 10.0.10.15) "Wazuh agent started" enviado al manager. |
| 22 | `03-endpoint-windows/evidencias/figura-022-wazuh-discover-evento-de-windows-16384-software.png` | Wazuh Discover: evento de Windows 16384 (Software Protection Platform Service) del agente 10.0.10.15. |
| 23 | `03-endpoint-windows/evidencias/figura-023-wazuh-threat-hunting-el-panel-de-agentes.png` | Wazuh Threat Hunting: el panel de agentes muestra WIN-D6N5FO12O31 y wazuh.manager con 23 alertas en la última hora. |
| 24 | `04-siem-wazuh/evidencias/figura-024-definicion-de-las-reglas-locales-de-cowrie.png` | Definición de las reglas locales de Cowrie en local_rules.xml. |
| 25 | `04-siem-wazuh/evidencias/figura-025-copia-de-local-rules-xml-2-56.png` | Copia de local_rules.xml (2.56 kB) al host y reinicio controlado con wazuh-control restart. |
| 26 | `04-siem-wazuh/evidencias/figura-026-alerts-json-alertas-de-cowrie-de-las.png` | alerts.json: alertas de Cowrie de las reglas 100101 (inicio de sesión), 100102 (comando) y 100103 (subida de archivo) originadas en 10.51.54.144. |
| 27 | `04-siem-wazuh/evidencias/figura-027-wazuh-logtest-la-regla-100104-nivel-13.png` | wazuh-logtest: la regla 100104 (nivel 13, CTI MATCH, MITRE T1078) se dispara para 10.51.54.144. |
| 28 | `04-siem-wazuh/evidencias/figura-028-lista-cdb-var-ossec-etc-lists-ioc.png` | Lista CDB /var/ossec/etc/lists/ioc-atacantes (10.51.54.144 y 185.220.101.1), permisos root:wazuh 660 y registro en ossec.conf; wazuh-makelists no existe en el contenedor. |
| 29 | `04-siem-wazuh/evidencias/figura-029-limpieza-posterior-a-las-pruebas-eliminacion-de.png` | Limpieza posterior a las pruebas: eliminación de dropper_test.exe y de la IP 10.207.142.120 de la lista; wazuh-makelists no existe y la lista final conserva tres entradas. |
| 30 | `04-siem-wazuh/evidencias/figura-030-wazuh-analysisd-t-advertencia-de-que-la.png` | wazuh-analysisd -t: advertencia de que la lista etc/lists/ioc-atacantes no pudo cargarse y la regla 100104 se ignoraría, observada antes de restaurar la configuración y reiniciar el manager. |
| 31 | `04-siem-wazuh/evidencias/figura-031-ossec-log-wazuh-integratord-habilita-las-integraciones.png` | ossec.log: wazuh-integratord habilita las integraciones "shuffle" y "virustotal" tras reiniciar el manager. |
| 32 | `04-siem-wazuh/evidencias/figura-032-prueba-con-el-binario-eicar-dropper-test.png` | Prueba con el binario EICAR (dropper_test.exe): hash MD5, escaneo forzado, registro de integración de VirusTotal y alerta JSON de la regla 87105 (nivel 12, 65 de 67 motores). |
| 33 | `04-siem-wazuh/evidencias/figura-033-wazuh-events-alerta-virustotal-alert-var-vt.png` | Wazuh Events: alerta "VirusTotal: Alert - /var/vt-test/eicar.com - 65 engines detected this file" (regla 87105, nivel 12). |
| 34 | `05-soar-respuesta-activa/evidencias/figura-034-creacion-del-script-fortigate-ban-py-en.png` | Creación del script fortigate-ban.py en /var/ossec/active-response/bin (token redactado). |
| 35 | `05-soar-respuesta-activa/evidencias/figura-035-permisos-del-script-root-wazuh-modo-750.png` | Permisos del script: root:wazuh, modo 750. |
| 36 | `05-soar-respuesta-activa/evidencias/figura-036-bloque-command-active-response-en-ossec-conf.png` | Bloque command / active-response en ossec.conf para fortigate-ban. |
| 37 | `05-soar-respuesta-activa/evidencias/figura-037-reinicio-de-los-demonios-de-wazuh-tras.png` | Reinicio de los demonios de Wazuh tras configurar la respuesta activa. |
| 38 | `05-soar-respuesta-activa/evidencias/figura-038-active-responses-log-errores-http-429-y.png` | active-responses.log: errores HTTP 429 y HTTP 403 al invocar la API del FortiGate para 10.51.54.144. |
| 39 | `05-soar-respuesta-activa/evidencias/figura-039-llamada-de-validacion-con-curl-y-access.png` | Llamada de validación con curl y access_token en URL: respuesta 401 Unauthorized (token redactado). |
| 40 | `05-soar-respuesta-activa/evidencias/figura-040-diagnose-user-banned-ip-list-en-fortigate.png` | diagnose user banned-ip list en FortiGate: lista de IP baneadas vacía. |
| 41 | `05-soar-respuesta-activa/evidencias/figura-041-parametros-smtp-del-integrador-custom-notify-py.png` | Parámetros SMTP del integrador custom-notify.py (STARTTLS, puerto 587; correo redactado). |
| 42 | `05-soar-respuesta-activa/evidencias/figura-042-prueba-con-tmp-test-alert-json-smtpserverdisconnected.png` | Prueba con /tmp/test_alert.json: SMTPServerDisconnected: Connection unexpectedly closed. |
| 43 | `05-soar-respuesta-activa/evidencias/figura-043-segundo-intento-con-smtp-ssl-puerto-465.png` | Segundo intento con SMTP_SSL (puerto 465) con el mismo resultado. |
| 44 | `05-soar-respuesta-activa/evidencias/figura-044-resolucion-dns-de-smtp-gmail-com-desde.png` | Resolución DNS de smtp.gmail.com desde el contenedor (192.178.219.109). |
| 45 | `05-soar-respuesta-activa/evidencias/figura-045-forward-traffic-en-fortigate-sesiones-de-ubu.png` | Forward Traffic en FortiGate: sesiones de UBU-SOC (10.0.10.10) aceptadas por la política LAN-a-WAN (1). |
| 46 | `05-soar-respuesta-activa/evidencias/figura-046-endpoint-formspree-del-proyecto-aviso-wazuh-usado.png` | Endpoint Formspree del proyecto "Aviso Wazuh" usado como canal alterno vía webhook HTTPS. |
| 47 | `05-soar-respuesta-activa/evidencias/figura-047-saneamiento-de-docker-996-4-mb-recuperados.png` | Saneamiento de Docker: 996.4 MB recuperados y /dev/sda2 con 8.0 GB libres (79%). |
| 48 | `05-soar-respuesta-activa/evidencias/figura-048-despliegue-de-shuffle-error-bind-for-0.png` | Despliegue de Shuffle: error "Bind for 0.0.0.0:9200 failed: port is already allocated". |
| 49 | `05-soar-respuesta-activa/evidencias/figura-049-recursos-en-ubu-soc-5-1-gb.png` | Recursos en UBU-SOC: 5.1 GB libres en disco (87%), 9.78 GB reclamables y 3.5 GiB de RAM disponible. |
| 50 | `05-soar-respuesta-activa/evidencias/figura-050-fijacion-de-dns-estaticos-dns-conf-y.png` | Fijación de DNS estáticos (dns.conf) y error de resolución al descargar n8nio/n8n:latest. |
| 51 | `05-soar-respuesta-activa/evidencias/figura-051-ping-a-8-8-8-8-desde.png` | ping a 8.8.8.8 desde 10.0.10.10: Destination Host Unreachable (100% de pérdida). |
| 52 | `05-soar-respuesta-activa/evidencias/figura-052-ip-route-ip-neigh-en-ubu-soc.png` | ip route && ip neigh en UBU-SOC: los gateways 10.0.10.1 (ens33) y 172.16.10.1 (ens37) aparecen en estado FAILED. |
| 53 | `05-soar-respuesta-activa/evidencias/figura-053-cli-de-fortigate-diagnose-user-banned-ip.png` | CLI de FortiGate: diagnose user banned-ip clear y revisión de las interfaces físicas (get system interface physical). |
| 54 | `05-soar-respuesta-activa/evidencias/figura-054-ubu-soc-ip-route-ip-neigh-con.png` | UBU-SOC: ip route && ip neigh con 10.0.10.1 REACHABLE y 172.16.10.1 STALE tras restablecer el FortiGate. |
| 55 | `05-soar-respuesta-activa/evidencias/figura-055-editor-de-n8n-en-http-10-0.png` | Editor de n8n en http://10.0.10.10:5678: creación del flujo de trabajo. |
| 56 | `05-soar-respuesta-activa/evidencias/figura-056-nodo-webhook-de-n8n-con-las-url.png` | Nodo Webhook de n8n con las URL de prueba y producción. |
| 57 | `05-soar-respuesta-activa/evidencias/figura-057-nodo-if-condicion-sobre-el-campo-data.png` | Nodo If: condición sobre el campo data.src_ip del cuerpo recibido. |
| 58 | `05-soar-respuesta-activa/evidencias/figura-058-prueba-con-curl-contra-el-webhook-http.png` | Prueba con curl contra el webhook: HTTP/1.1 200 OK (regla 100103, IP 198.51.100.77). |
| 59 | `05-soar-respuesta-activa/evidencias/figura-059-historial-de-ejecuciones-de-n8n-ejecucion-exitosa.png` | Historial de ejecuciones de n8n: ejecución exitosa en 756 ms. |
| 60 | `05-soar-respuesta-activa/evidencias/figura-060-formspree-proyecto-aviso-wazuh-envio-n8n-soar.png` | Formspree (proyecto "Aviso Wazuh"): envío "\[n8n SOAR\] Alerta IP 198.51.100.77 - Regla 100103". |
| 61 | `05-soar-respuesta-activa/evidencias/figura-061-recepcion-del-aviso-de-formspree-en-el.png` | Recepción del aviso de Formspree en el correo móvil (dirección de destino ocultada). |
| 62 | `05-soar-respuesta-activa/evidencias/figura-062-flujo-n8n-webhook-nodo-if-y-http.png` | Flujo n8n: Webhook, nodo If y HTTP Request hacia Formspree. |
| 63 | `05-soar-respuesta-activa/evidencias/figura-063-flujo-n8n-con-dos-nodos-http-request.png` | Flujo n8n con dos nodos HTTP Request: Formspree y FortiGate. |
| 64 | `05-soar-respuesta-activa/evidencias/figura-064-ejecucion-10-prueba-5-exito-en-512.png` | Ejecución \#10 ("Prueba 5"): éxito en 512 ms con respuesta de FortiOS status success (HTTP 200, action add_users). |
| 65 | `05-soar-respuesta-activa/evidencias/figura-065-ejecucion-25-prueba-7-error-en-http.png` | Ejecución \#25 ("Prueba 7"): error en HTTP Request1, "The DNS server returned an error, perhaps the server is offline". |
| 66 | `05-soar-respuesta-activa/evidencias/figura-066-active-responses-log-eventos-bloqueo-exitoso-en.png` | active-responses.log: eventos "BLOQUEO EXITOSO en FortiGate" para la IP atacante. |
| 67 | `05-soar-respuesta-activa/evidencias/figura-067-ossec-log-wazuh-integratord-no-encuentra-custom.png` | ossec.log: wazuh-integratord no encuentra custom-n8n y curl desde el contenedor al webhook de n8n devuelve HTTP 404. |
| 68 | `05-soar-respuesta-activa/evidencias/figura-068-ossec-log-mensajes-de-wazuh-integratord-sobre.png` | ossec.log: mensajes de wazuh-integratord sobre la integración custom-n8n. |
| 69 | `05-soar-respuesta-activa/evidencias/figura-069-wazuh-threat-hunting-94-alertas-con-rule.png` | Wazuh Threat Hunting: 94 alertas con rule.level \>= 10; el listado incluye cowrie.session.file_upload de eicar.com.txt. |
| 70 | `05-soar-respuesta-activa/evidencias/figura-070-kali-linux-creacion-del-archivo-eicar-y.png` | Kali Linux: creación del archivo EICAR y transferencia por scp al puerto 2222 del honeypot (10.244.70.227); Cowrie responde "Operation unsupported". |
| 71 | `05-soar-respuesta-activa/evidencias/figura-071-respaldo-de-custom-n8n-py-fuera-de.png` | Respaldo de custom-n8n.py fuera de integrations y reinicio; analysisd advierte que la lista ioc-atacantes no se pudo cargar y la regla 100104 se ignora. |
| 72 | `05-soar-respuesta-activa/evidencias/figura-072-detencion-y-eliminacion-del-contenedor-n8n-soar.png` | Detención y eliminación del contenedor n8n-soar y revisión de memoria libre. |
| 73 | `05-soar-respuesta-activa/evidencias/figura-073-revision-de-la-definicion-del-servicio-shuffle.png` | Revisión de la definición del servicio shuffle-opensearch y sus opciones de memoria Java en docker-compose.yml. |
| 74 | `05-soar-respuesta-activa/evidencias/figura-074-particion-dev-sda2-40-gb-al-100.png` | Partición /dev/sda2 (40 GB) al 100 % de uso durante el despliegue de Shuffle (port is already allocated). |
| 75 | `05-soar-respuesta-activa/evidencias/figura-075-docker-system-df-13-25-gb-reclamables.png` | docker system df: 13.25 GB reclamables en imágenes. |
| 76 | `05-soar-respuesta-activa/evidencias/figura-076-docker-image-prune-a-f-563-6.png` | docker image prune -a -f: 563.6 MB recuperados. |
| 77 | `05-soar-respuesta-activa/evidencias/figura-077-remapeo-del-puerto-9200-9200-a-9201.png` | Remapeo del puerto 9200:9200 a 9201:9200 en docker-compose.yml y nuevo docker-compose up -d. |
| 78 | `05-soar-respuesta-activa/evidencias/figura-078-interfaz-web-de-shuffle-puerto-3001-lista.png` | Interfaz web de Shuffle (puerto 3001): lista de workflows vacía en la organización. |
| 79 | `05-soar-respuesta-activa/evidencias/figura-079-df-h-44-gb-totales-8-4.png` | df -h /: 44 GB totales, 8.4 GB libres (80 %) en UBU-SOC. |
| 80 | `05-soar-respuesta-activa/evidencias/figura-080-shuffle-workflow-wazuh-shufle-soar-con-los.png` | Shuffle: workflow "Wazuh-shufle-soar" con los nodos Webhook 1, Http 1 y el nodo de correo electrónico. |
| 81 | `05-soar-respuesta-activa/evidencias/figura-081-kali-linux-ssh-al-honeypot-10-244.png` | Kali Linux: ssh al honeypot (10.244.70.227:2222) con whoami y direccionamiento del atacante (eth0 10.244.70.144/24). |
| 82 | `05-soar-respuesta-activa/evidencias/figura-082-contenedores-shuffle-backend-y-shuffle-orborus-y.png` | Contenedores shuffle-backend y shuffle-orborus y registros de orborus. |
| 83 | `05-soar-respuesta-activa/evidencias/figura-083-registros-de-orborus-despliegue-del-worker-ghcr.png` | Registros de orborus: despliegue del worker ghcr.io/shuffle/shuffle-worker en modo swarm. |
| 84 | `05-soar-respuesta-activa/evidencias/figura-084-ajuste-de-shuffle-swarm-config-en-docker.png` | Ajuste de SHUFFLE_SWARM_CONFIG en docker-compose.yml y .env. |
| 85 | `05-soar-respuesta-activa/evidencias/figura-085-flujo-wazuh-shuffle-soar-nodo-webhook-en.png` | Flujo "Wazuh-shuffle-soar": nodo Webhook en estado running. |
| 86 | `05-soar-respuesta-activa/evidencias/figura-086-configuracion-del-nodo-http-en-shuffle-post.png` | Configuración del nodo HTTP en Shuffle: POST a la API de FortiOS con ip_addresses tomado de \$exec.data.src_ip. |
| 87 | `05-soar-respuesta-activa/evidencias/figura-087-ejecucion-executing-del-playbook-con-src-ip.png` | Ejecución EXECUTING del playbook con src_ip 10.244.70.144 y regla 100101. |
| 88 | `05-soar-respuesta-activa/evidencias/figura-088-ejecucion-finished-del-playbook-nodos-webhook-1.png` | Ejecución FINISHED del playbook: nodos Webhook 1 y Http 1. |
| 89 | `05-soar-respuesta-activa/evidencias/figura-089-resultado-del-nodo-http-1-respuesta-de.png` | Resultado del nodo HTTP 1: respuesta de FortiOS con http_status 400 en una de las pruebas. |
| 90 | `05-soar-respuesta-activa/evidencias/figura-090-reinicio-de-wazuh-y-verificacion-de-wazuh.png` | Reinicio de Wazuh y verificación de wazuh-integratord tras añadir la integración con Shuffle. |
| 91 | `05-soar-respuesta-activa/evidencias/figura-091-ossec-log-eventos-de-wazuh-integratord-asociados.png` | ossec.log: eventos de wazuh-integratord asociados a la integración con Shuffle. |
| 92 | `05-soar-respuesta-activa/evidencias/figura-092-alerts-json-alertas-de-las-reglas-100101.png` | alerts.json: alertas de las reglas 100101 y 100102 con el comando whoami ejecutado por el atacante. |
| 93 | `05-soar-respuesta-activa/evidencias/figura-093-wazuh-security-alerts-regla-100102-t1059-004.png` | Wazuh Security Alerts: regla 100102 (T1059.004, nivel 11) y 100101 (T1110, nivel 10) desde 10.244.70.144. |
| 94 | `05-soar-respuesta-activa/evidencias/figura-094-wazuh-security-alerts-del-03-dic-reglas.png` | Wazuh Security Alerts del 03-dic: reglas 100101 y 100102 desde 10.207.142.144 y evento 502 (Wazuh server started). |
| 95 | `05-soar-respuesta-activa/evidencias/figura-095-ejecucion-del-playbook-con-origen-webhook-titulo.png` | Ejecución del playbook con origen webhook: título y rule_id 100101 recibidos desde Wazuh. |
| 96 | `05-soar-respuesta-activa/evidencias/figura-096-configuracion-del-nodo-de-correo-asunto-alerta.png` | Configuración del nodo de correo: asunto "Alerta SOAR Wazuh - Regla \$exec.rule" y cuerpo del mensaje. |
| 97 | `05-soar-respuesta-activa/evidencias/figura-097-ejecucion-final-nodo-http-y-nodo-email.png` | Ejecución final: nodo HTTP y nodo email_1 con "Email sent" (destinatario ocultado). |
| 98 | `05-soar-respuesta-activa/evidencias/figura-098-fortigate-diagnose-user-banned-ip-list-con.png` | FortiGate: diagnose user banned-ip list con la IP 192.168.100.120 bloqueada (causa Administrative, 5 minutos). |
| 99 | `05-soar-respuesta-activa/evidencias/figura-099-notificacion-movil-alerta-soar-wazuh-regla-100102.png` | Notificación móvil "Alerta SOAR Wazuh - Regla 100102" recibida en Gmail. |
| 100 | `05-soar-respuesta-activa/evidencias/figura-100-docker-image-prune-213-1-mb-recuperados.png` | docker image prune: 213.1 MB recuperados y vacuum de journals (0 B); el disco continúa al 100 %. |
| 101 | `05-soar-respuesta-activa/evidencias/figura-101-df-h-dev-sda2-al-100-y.png` | df -h: /dev/sda2 al 100 % y listado de mayores consumos de espacio. |
| 102 | `05-soar-respuesta-activa/evidencias/figura-102-truncate-de-logs-en-var-log-y.png` | truncate de logs en /var/log y docker volume prune -f: 0 B recuperados; el disco sigue al 100 %. |
| 103 | `05-soar-respuesta-activa/evidencias/figura-103-truncado-de-los-logs-json-de-contenedores.png` | Truncado de los logs JSON de contenedores y docker system df; /dev/sda2 aún al 100 % (227 MB libres). |
| 104 | `05-soar-respuesta-activa/evidencias/figura-104-df-h-tras-la-limpieza-dev-sda2.png` | df -h tras la limpieza: /dev/sda2 al 76 % de uso. |
| 105 | `05-soar-respuesta-activa/evidencias/figura-105-reinicio-de-shuffle-opensearch-y-verificacion-del.png` | Reinicio de shuffle-opensearch y verificación del contenedor en ejecución. |
| 106 | `pruebas-validacion/evidencias/figura-106-consola-de-windows-ssh-p-2222-a.png` | Consola de Windows: ssh -p 2222 a 10.207.142.247, acceso al falso shell root@svr04, ejecución de whoami y exit. |
| 107 | `pruebas-validacion/evidencias/figura-107-wazuh-events-alertas-de-la-regla-100102.png` | Wazuh Events: alertas de la regla 100102 con el comando whoami ejecutado desde 10.207.142.120. |
| 108 | `pruebas-validacion/evidencias/figura-108-fortigate-diagnose-user-banned-ip-list-con.png` | FortiGate: diagnose user banned-ip list con 10.207.142.120 bloqueada (causa Administrative, vigencia de 5 minutos). |
| 109 | `pruebas-validacion/evidencias/figura-109-gmail-alerta-soar-wazuh-regla-100102-con.png` | Gmail: "Alerta SOAR Wazuh - Regla 100102" con el detalle del comando whoami desde 10.207.142.120 (destinatario ocultado). |
| 110 | `pruebas-validacion/evidencias/figura-110-inyeccion-del-evento-simulado-desde-185-220.png` | Inyección del evento simulado desde 185.220.101.1: alerta 100104, registro de integración con Shuffle y active-responses.log con "BLOQUEO EXITOSO" (identificador del webhook ocultado). |
| 111 | `pruebas-validacion/evidencias/figura-111-fortigate-diagnose-user-banned-ip-list-con.png` | FortiGate: diagnose user banned-ip list con 185.220.101.1 bloqueada (causa Administrative). |
| 112 | `pruebas-validacion/evidencias/figura-112-gmail-alerta-soar-wazuh-regla-100104-con.png` | Gmail: "Alerta SOAR Wazuh - Regla 100104" con la coincidencia CTI para 185.220.101.1 (destinatario ocultado). |
| 113 | `pruebas-validacion/evidencias/figura-113-gmail-alerta-soar-wazuh-regla-87105-con.png` | Gmail: "Alerta SOAR Wazuh - Regla 87105" con la detección de dropper_test.exe por 65 motores de VirusTotal (destinatario ocultado). |
| 114 | `docs/evidencias-incidentes/figura-114-editor-de-red-virtual-de-vmware-vmnet0.png` | Editor de red virtual de VMware: VMnet0 (puente), VMnet1 (sólo host, 192.168.2.0) y VMnet8 (NAT, 192.168.74.0). |
| 115 | `docs/evidencias-incidentes/figura-115-ubu-soc-ping-a-172-16-10.png` | UBU-SOC: ping a 172.16.10.1 con Destination Host Unreachable. |
| 116 | `docs/evidencias-incidentes/figura-116-ubu-soc-ens37-up-con-172-16.png` | UBU-SOC: ens37 UP con 172.16.10.20/24 y vecino 172.16.10.1 FAILED. |
| 117 | `docs/evidencias-incidentes/figura-117-fortigate-get-system-interface-physical-con-port1.png` | FortiGate: get system interface physical con port1 en modo dhcp y dirección 0.0.0.0. |
| 118 | `docs/evidencias-incidentes/figura-118-fortigate-diagnose-sniffer-packet-port1-muestra-solicitudes.png` | FortiGate: diagnose sniffer packet port1 muestra solicitudes DHCP (UDP 68 a 67) sin respuesta. |
| 119 | `docs/evidencias-incidentes/figura-119-fortigate-diagnose-hardware-deviceinfo-nic-confirma-las.png` | FortiGate: diagnose hardware deviceinfo nic confirma las MAC de port1 (00:0c:29:5f:83:e0), port2 (00:0c:29:5f:83:cc) y port3 (00:0c:29:5f:83:d6). |
| 120 | `docs/evidencias-incidentes/figura-120-vmware-adaptador-de-red-3-vmnet2-con.png` | VMware: adaptador de red 3 (VMnet2) con MAC 00:0C:29:5F:83:E0, la que FortiOS asigna a port1. |
| 121 | `docs/evidencias-incidentes/figura-121-vmware-adaptador-de-red-1-en-puente.png` | VMware: adaptador de red 1 (En puente) con MAC 00:0C:29:5F:83:CC, la que FortiOS asigna a port2. |
| 122 | `docs/evidencias-incidentes/figura-122-ubu-soc-tras-reasignar-adaptadores-172-16.png` | UBU-SOC tras reasignar adaptadores: 172.16.10.1 responde (0% de pérdida) mientras 10.0.10.1 aún falla. |
| 123 | `docs/evidencias-incidentes/figura-123-fortios-grep-invalid-option-e-al-filtrar.png` | FortiOS: grep: invalid option -- 'E' al filtrar la salida de diagnose hardware deviceinfo nic. |
| 124 | `docs/evidencias-incidentes/figura-124-fortios-command-parse-error-before-port1-y.png` | FortiOS: "command parse error before port1" y Return code -61 con get system interface portX. |
| 125 | `docs/evidencias-incidentes/figura-125-fortios-execute-dhcp-client-renew-port1-rechazado.png` | FortiOS: execute dhcp client renew port1 rechazado (error before client); se adoptó execute interface dhcpclient-renew port1. |
| 126 | `docs/evidencias-linea-base/figura-126-interfaces-fisicas-en-fortigate-vm-gui-lan.png` | Interfaces físicas en FortiGate-VM (GUI): Lan (port2) 10.0.10.1/24 y Wan (port1). |
| 127 | `docs/evidencias-linea-base/figura-127-interfaces-de-ubu-soc-ens33-10-0.png` | Interfaces de UBU-SOC: ens33 (10.0.10.10/24), ens37 (172.16.10.20/24) y bridges Docker br-28d523a6c03d (172.19.0.1/16) y br-2681ee9658c2 (172.21.0.1/16). |
| 128 | `docs/evidencias-linea-base/figura-128-politicas-de-firewall-en-fortigate-vm-lan.png` | Políticas de firewall en FortiGate-VM: LAN-a-WAN (1) y WAN-a-LAN-Cowrie (2). |
| 129 | `docs/evidencias-linea-base/figura-129-objetos-virtual-ip-ubuntu-app-y-honeypot.png` | Objetos Virtual IP: Ubuntu_App y Honeypot_SSH (TCP 2222) sobre Wan (port1). |
| 130 | `docs/evidencias-linea-base/figura-130-prueba-de-transito-desde-ubu-soc-ping.png` | Prueba de tránsito desde UBU-SOC: ping a 8.8.8.8 con 0% de pérdida (150.182 / 244.939 / 341.248 ms). |
