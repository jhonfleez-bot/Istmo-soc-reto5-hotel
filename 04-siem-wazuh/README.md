# Objetivo 4 – Correlación SIEM, Reglas Locales e Inteligencia de Amenazas (Wazuh 4.8.0)

## Descripción del objetivo cumplido

Desplegar la pila Wazuh 4.8.0 (Manager, Indexer y Dashboard) en Docker, ingestar eventos de Cowrie y Windows, crear reglas locales (`100101`–`100104`), correlacionar indicadores mediante lista CDB (`ioc-atacantes`) y enriquecer hashes/IPs con VirusTotal.

## Criterios técnicos verificados

- Decodificadores JSON y reglas personalizadas operativas para eventos de Cowrie y Windows.
- Lista CDB `ioc-atacantes` compilada y vinculada a reglas de coincidencia de IoC.
- Integración activa con VirusTotal generando alertas enriquecidas ante muestras maliciosas.

## Evidencias documentadas (14 figuras)

### Figura 17

![Figura 17](evidencias/figura-017-respaldo-de-docker-compose-yml-y-adicion.png)

Figura 17. Respaldo de docker-compose.yml y adición del volumen de logs de Cowrie al servicio wazuh.manager; el primer intento con "docker compose" falla (unknown shorthand flag) y se usa docker-compose.

### Figura 18

![Figura 18](evidencias/figura-018-recreacion-de-la-pila-wazuh-con-el.png)

Figura 18. Recreación de la pila Wazuh con el nuevo volumen compartido (docker compose up -d).

### Figura 19

![Figura 19](evidencias/figura-019-paridad-de-registros-cowrie-json-con-142.png)

Figura 19. Paridad de registros: cowrie.json con 142 líneas en el host y en el contenedor; ossec.log registra primero el ERROR (1103) por archivo inexistente y luego el INFO (1950) "Analyzing file".

### Figura 20

![Figura 20](evidencias/figura-020-entrada-localfile-en-ossec-conf-y-confirmacion.png)

Figura 20. Entrada localfile en ossec.conf y confirmación del colector wazuh-logcollector (evento 1950) sobre cowrie.json.

### Figura 24

![Figura 24](evidencias/figura-024-definicion-de-las-reglas-locales-de-cowrie.png)

Figura 24. Definición de las reglas locales de Cowrie en local_rules.xml.

### Figura 25

![Figura 25](evidencias/figura-025-copia-de-local-rules-xml-2-56.png)

Figura 25. Copia de local_rules.xml (2.56 kB) al host y reinicio controlado con wazuh-control restart.

### Figura 26

![Figura 26](evidencias/figura-026-alerts-json-alertas-de-cowrie-de-las.png)

Figura 26. alerts.json: alertas de Cowrie de las reglas 100101 (inicio de sesión), 100102 (comando) y 100103 (subida de archivo) originadas en 10.51.54.144.

### Figura 27

![Figura 27](evidencias/figura-027-wazuh-logtest-la-regla-100104-nivel-13.png)

Figura 27. wazuh-logtest: la regla 100104 (nivel 13, CTI MATCH, MITRE T1078) se dispara para 10.51.54.144.

### Figura 28

![Figura 28](evidencias/figura-028-lista-cdb-var-ossec-etc-lists-ioc.png)

Figura 28. Lista CDB /var/ossec/etc/lists/ioc-atacantes (10.51.54.144 y 185.220.101.1), permisos root:wazuh 660 y registro en ossec.conf; wazuh-makelists no existe en el contenedor.

### Figura 29

![Figura 29](evidencias/figura-029-limpieza-posterior-a-las-pruebas-eliminacion-de.png)

Figura 29. Limpieza posterior a las pruebas: eliminación de dropper_test.exe y de la IP 10.207.142.120 de la lista; wazuh-makelists no existe y la lista final conserva tres entradas.

### Figura 30

![Figura 30](evidencias/figura-030-wazuh-analysisd-t-advertencia-de-que-la.png)

Figura 30. wazuh-analysisd -t: advertencia de que la lista etc/lists/ioc-atacantes no pudo cargarse y la regla 100104 se ignoraría, observada antes de restaurar la configuración y reiniciar el manager.

### Figura 31

![Figura 31](evidencias/figura-031-ossec-log-wazuh-integratord-habilita-las-integraciones.png)

Figura 31. ossec.log: wazuh-integratord habilita las integraciones "shuffle" y "virustotal" tras reiniciar el manager.

### Figura 32

![Figura 32](evidencias/figura-032-prueba-con-el-binario-eicar-dropper-test.png)

Figura 32. Prueba con el binario EICAR (dropper_test.exe): hash MD5, escaneo forzado, registro de integración de VirusTotal y alerta JSON de la regla 87105 (nivel 12, 65 de 67 motores).

### Figura 33

![Figura 33](evidencias/figura-033-wazuh-events-alerta-virustotal-alert-var-vt.png)

Figura 33. Wazuh Events: alerta "VirusTotal: Alert - /var/vt-test/eicar.com - 65 engines detected this file" (regla 87105, nivel 12).
