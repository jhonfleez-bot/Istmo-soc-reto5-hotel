# Objetivo 6 – Objetivo de Excelencia: Inteligencia de Amenazas (CTI) y Contención Autónoma

## Descripción del objetivo cumplido

Elevar la capacidad defensiva del SOC mediante el cruce automatizado de Inteligencia de Amenazas (listas CDB locales de IoC y reputación en tiempo real con la API de VirusTotal) integrado con orquestación SOAR en Shuffle y bloqueo perimetral autónomo directamente sobre el firewall FortiGate-VM.

## Criterios técnicos verificados

- **Enriquecimiento CTI:** correlación inmediata de direcciones IP atacantes mediante lista CDB `ioc-atacantes` y análisis automático de hashes mediante `integrator` + VirusTotal.
- **Automatización de ciclo cerrado:** disparo de playbook en Shuffle SOAR ante alertas críticas sin intervención humana.
- **Contención perimetral efectiva:** creación automática de objeto/grupo de bloqueo en FortiGate vía API REST (`fortigate-ban.py`) neutralizando al atacante en segundos.

## Evidencias vinculadas del cumplimiento (12 figuras clave)

### Figura 28

![Figura 28](../04-siem-wazuh/evidencias/figura-028-lista-cdb-var-ossec-etc-lists-ioc.png)

Figura 28. Lista CDB /var/ossec/etc/lists/ioc-atacantes (10.51.54.144 y 185.220.101.1), permisos root:wazuh 660 y registro en ossec.conf; wazuh-makelists no existe en el contenedor.

### Figura 30

![Figura 30](../04-siem-wazuh/evidencias/figura-030-wazuh-analysisd-t-advertencia-de-que-la.png)

Figura 30. wazuh-analysisd -t: advertencia de que la lista etc/lists/ioc-atacantes no pudo cargarse y la regla 100104 se ignoraría, observada antes de restaurar la configuración y reiniciar el manager.

### Figura 31

![Figura 31](../04-siem-wazuh/evidencias/figura-031-ossec-log-wazuh-integratord-habilita-las-integraciones.png)

Figura 31. ossec.log: wazuh-integratord habilita las integraciones "shuffle" y "virustotal" tras reiniciar el manager.

### Figura 32

![Figura 32](../04-siem-wazuh/evidencias/figura-032-prueba-con-el-binario-eicar-dropper-test.png)

Figura 32. Prueba con el binario EICAR (dropper_test.exe): hash MD5, escaneo forzado, registro de integración de VirusTotal y alerta JSON de la regla 87105 (nivel 12, 65 de 67 motores).

### Figura 33

![Figura 33](../04-siem-wazuh/evidencias/figura-033-wazuh-events-alerta-virustotal-alert-var-vt.png)

Figura 33. Wazuh Events: alerta "VirusTotal: Alert - /var/vt-test/eicar.com - 65 engines detected this file" (regla 87105, nivel 12).

### Figura 34

![Figura 34](../05-soar-respuesta-activa/evidencias/figura-034-creacion-del-script-fortigate-ban-py-en.png)

Figura 34. Creación del script fortigate-ban.py en /var/ossec/active-response/bin (token redactado).

### Figura 36

![Figura 36](../05-soar-respuesta-activa/evidencias/figura-036-bloque-command-active-response-en-ossec-conf.png)

Figura 36. Bloque command / active-response en ossec.conf para fortigate-ban.

### Figura 40

![Figura 40](../05-soar-respuesta-activa/evidencias/figura-040-diagnose-user-banned-ip-list-en-fortigate.png)

Figura 40. diagnose user banned-ip list en FortiGate: lista de IP baneadas vacía.

### Figura 48

![Figura 48](../05-soar-respuesta-activa/evidencias/figura-048-despliegue-de-shuffle-error-bind-for-0.png)

Figura 48. Despliegue de Shuffle: error "Bind for 0.0.0.0:9200 failed: port is already allocated".

### Figura 53

![Figura 53](../05-soar-respuesta-activa/evidencias/figura-053-cli-de-fortigate-diagnose-user-banned-ip.png)

Figura 53. CLI de FortiGate: diagnose user banned-ip clear y revisión de las interfaces físicas (get system interface physical).

### Figura 60

![Figura 60](../05-soar-respuesta-activa/evidencias/figura-060-formspree-proyecto-aviso-wazuh-envio-n8n-soar.png)

Figura 60. Formspree (proyecto "Aviso Wazuh"): envío "\[n8n SOAR\] Alerta IP 198.51.100.77 - Regla 100103".

### Figura 66

![Figura 66](../05-soar-respuesta-activa/evidencias/figura-066-active-responses-log-eventos-bloqueo-exitoso-en.png)

Figura 66. active-responses.log: eventos "BLOQUEO EXITOSO en FortiGate" para la IP atacante.
