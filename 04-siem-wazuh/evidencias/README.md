# Evidencias – Objetivo 4: SIEM Wazuh 4.8.0, Reglas Locales, CTI y VirusTotal

Documentación visual de la integración de logs de Cowrie en Wazuh Manager, creación de reglas personalizadas mapeadas a MITRE ATT&CK, listas CDB de inteligencia de amenazas y detección de malware mediante FIM + VirusTotal.

---

## Figura 017 – Respaldo de `docker-compose.yml` y montaje del volumen de Cowrie

![Figura 017](figura-017-respaldo-de-docker-compose-yml-y-adicion.png)

* **Qué se observa en la captura:** Terminal en `~/laboratorio/wazuh-docker/single-node` mostrando el respaldo preventivo de `docker-compose.yml`, la adición del montaje de volumen hacia `/var/ossec/logs/cowrie/cowrie.json` en el servicio `wazuh.manager` y el ajuste de sintaxis hacia `docker-compose`.
* **Qué se realizó:** Se expuso el registro JSON estructurado generado por el contenedor `cowrie-honeypot` dentro del sistema de archivos del contenedor `single-node-wazuh.manager-1` para habilitar su lectura en tiempo real.

---

## Figura 018 – Recreación de la pila Wazuh con el volumen compartido

![Figura 018](figura-018-recreacion-de-la-pila-wazuh-con-el.png)

* **Qué se observa en la captura:** Salida de recreación de los servicios `wazuh.indexer`, `wazuh.manager` y `wazuh.dashboard` tras aplicar la modificación en `docker-compose.yml`.
* **Qué se realizó:** Se reinició la pila `single-node` de Wazuh 4.8.0 para activar el montaje persistente del archivo de telemetría del honeypot sin pérdida de índices previos.

---

## Figura 019 – Paridad de registros en `cowrie.json` (142 líneas) e inicio de lectura en `ossec.log`

![Figura 019](figura-019-paridad-de-registros-cowrie-json-con-142.png)

* **Qué se observa en la captura:** Conteo `wc -l` con **142 líneas** tanto en el host Ubuntu como dentro del contenedor Manager, junto a las entradas de `/var/ossec/logs/ossec.log` mostrando primero `ERROR (1103)` (antes de existir el archivo) y luego `wazuh-logcollector: INFO: (1950): Analyzing file: '/var/ossec/logs/cowrie/cowrie.json'`.
* **Qué se realizó:** Se auditó la integridad del canal de ingesta confirmando que el demonio `wazuh-logcollector` monitorea sin desfase cada evento emitido por Cowrie.

---

## Figura 020 – Bloque `<localfile>` en `ossec.conf` y confirmación del colector

![Figura 020](figura-020-entrada-localfile-en-ossec-conf-y-confirmacion.png)

* **Qué se observa en la captura:** Fragmento de `/var/ossec/etc/ossec.conf` con `<log_format>json</log_format>` apuntando a `/var/ossec/logs/cowrie/cowrie.json` y la confirmación del evento `1950` en `ossec.log`.
* **Qué se realizó:** Se configuró el decodificador nativo JSON de Wazuh para parsear automáticamente los campos `eventid`, `src_ip`, `username` y `input` generados por el sensor de decepción.

---

## Figura 024 – Definición de reglas locales de Cowrie en `local_rules.xml`

![Figura 024](figura-024-definicion-de-las-reglas-locales-de-cowrie.png)

* **Qué se observa en la captura:** Editor mostrando el grupo de reglas personalizadas (`100101` a `100104`) en `/var/ossec/etc/rules/local_rules.xml` con sus niveles de severidad (`10` a `13`) y etiquetas MITRE ATT&CK (`T1110`, `T1059.004`, `T1105`, `T1078`).
* **Qué se realizó:** Se codificó la lógica analítica para clasificar inicios de sesión SSH, ejecución de comandos, transferencia de artefactos y coincidencias de inteligencia de amenazas provenientes del honeypot.

---

## Figura 025 – Respaldo de `local_rules.xml` y reinicio controlado con `wazuh-control`

![Figura 025](figura-025-copia-de-local-rules-xml-2-56.png)

* **Qué se observa en la captura:** Copia de `local_rules.xml` (`2.56 kB`) hacia el host y ejecución de `/var/ossec/bin/wazuh-control restart` levantando en orden todos los demonios (`wazuh-apid`, `wazuh-analysisd`, `wazuh-syscheckd`, `wazuh-remoted`, `wazuh-logcollector`, `wazuh-modulesd`).
* **Qué se realizó:** Se cargaron las reglas personalizadas en el motor de correlación `wazuh-analysisd` verificando cero errores de sintaxis XML.

---

## Figura 026 – Alertas de Cowrie (`100101`, `100102` y `100103`) en `alerts.json`

![Figura 026](figura-026-alerts-json-alertas-de-cowrie-de-las.png)

* **Qué se observa en la captura:** Registros JSON en `/var/ossec/logs/alerts/alerts.json` disparados por las reglas `100101` (inicio de sesión), `100102` (ejecución de comando) y `100103` (subida de archivo) desde la IP origen `10.51.54.144`.
* **Qué se realizó:** Se validó en producción que la actividad interactiva dentro de Cowrie genera alertas enriquecidas con metadatos tácticos en el SIEM.

---

## Figura 027 – Simulación con `wazuh-logtest` para la regla crítica `100104` (Nivel 13)

![Figura 027](figura-027-wazuh-logtest-la-regla-100104-nivel-13.png)

* **Qué se observa en la captura:** Salida de `/var/ossec/bin/wazuh-logtest` evaluando un evento JSON de `10.51.54.144`, concluyendo en la **Phase 3: Completed** con disparo de la **regla `100104` (Nivel 13 – CTI MATCH, MITRE `T1078`)**.
* **Qué se realizó:** Se comprobó de forma determinista el cruce entre el campo `src_ip` de Cowrie y la lista CDB de indicadores de compromiso antes de enlazar la respuesta activa.

---

## Figura 028 – Lista CDB `ioc-atacantes` y registro en `ossec.conf`

![Figura 028](figura-028-lista-cdb-var-ossec-etc-lists-ioc.png)

* **Qué se observa en la captura:** Archivo `/var/ossec/etc/lists/ioc-atacantes` con las entradas `10.51.54.144` y `185.220.101.1`, permisos `root:wazuh` (`660`), su declaración `<list>etc/lists/ioc-atacantes</list>` en `ossec.conf` y la nota operativa sobre la ausencia del binario auxiliar `wazuh-makelists` en esa imagen.
* **Qué se realizó:** Se estructuró el repositorio local de inteligencia de amenazas (CTI) en formato `clave:valor` para su compilación automática por `wazuh-analysisd` al reiniciar el servicio.

---

## Figura 029 – Saneamiento posterior a las pruebas de laboratorio

![Figura 029](figura-029-limpieza-posterior-a-las-pruebas-eliminacion-de.png)

* **Qué se observa en la captura:** Eliminación del binario de prueba `dropper_test.exe` y depuración de la IP interna de pruebas (`10.207.142.120`) en `ioc-atacantes`, conservando tres indicadores externos de referencia.
* **Qué se realizó:** Se restauró el estado limpio del entorno tras concluir los escenarios de validación para evitar falsos positivos en ejecuciones posteriores.

---

## Figura 030 – Diagnóstico con `wazuh-analysisd -t` sobre la carga de `ioc-atacantes`

![Figura 030](figura-030-wazuh-analysisd-t-advertencia-de-que-la.png)

* **Qué se observa en la captura:** Ejecución de `/var/ossec/bin/wazuh-analysisd -t` emitiendo la advertencia de que `etc/lists/ioc-atacantes` no pudo cargarse y la regla `100104` sería ignorada antes de restaurar la configuración y reiniciar el manager.
* **Qué se realizó:** Se empleó el verificador de configuración de Wazuh para detectar y corregir la omisión del bloque `<ruleset>` tras una edición previa de `ossec.conf`.

---

## Figura 031 – Activación de las integraciones `shuffle` y `virustotal` en `ossec.log`

![Figura 031](figura-031-ossec-log-wazuh-integratord-habilita-las-integraciones.png)

* **Qué se observa en la captura:** Entradas de `wazuh-integratord` en `/var/ossec/logs/ossec.log` confirmando el arranque y habilitación de los módulos de integración externos **`shuffle`** y **`virustotal`**.
* **Qué se realizó:** Se verificó que el demonio integrador de Wazuh quedó enlazado tanto al motor de reputación de hashes como al webhook de orquestación SOAR.

---

## Figura 032 – Prueba de detección con binario EICAR (`dropper_test.exe`) y VirusTotal

![Figura 032](figura-032-prueba-con-el-binario-eicar-dropper-test.png)

* **Qué se observa en la captura:** Creación del archivo estándar de prueba EICAR en `/var/vt-test/dropper_test.exe`, cálculo de su resumen criptográfico MD5, disparo del escaneo FIM (`syscheck`) y generación de la alerta JSON de la **regla `87105` (Nivel 12)** reportando **65 de 67 motores positivos** en VirusTotal.
* **Qué se realizó:** Se validó de extremo a extremo el monitoreo de integridad de archivos en tiempo real (`realtime="yes"`) combinado con enriquecimiento automático vía API de VirusTotal.

---

## Figura 033 – Alerta de VirusTotal (`regla 87105`, Nivel 12) en Wazuh Events

![Figura 033](figura-033-wazuh-events-alerta-virustotal-alert-var-vt.png)

* **Qué se observa en la captura:** Panel *Wazuh Events* mostrando la alerta **`VirusTotal: Alert - /var/vt-test/eicar.com - 65 engines detected this file`** clasificada bajo la **regla `87105` con severidad nivel 12**.
* **Qué se realizó:** Se confirmó la visualización analítica del incidente de malware en la consola del SOC y su disponibilidad para disparar notificaciones automatizadas.
