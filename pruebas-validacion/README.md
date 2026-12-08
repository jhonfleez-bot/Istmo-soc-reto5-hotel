# Validación Integral – Escenarios de Prueba de Extremo a Extremo (A, B y C)

## Descripción del objetivo cumplido

Comprobar el funcionamiento completo de la arquitectura SOC mediante tres escenarios controlados: fuerza bruta SSH sobre Cowrie (Escenario A), ataque/actividad sospechosa en Windows Server 2022 (Escenario B) y detección de malware con VirusTotal + bloqueo perimetral automático (Escenario C).

## Criterios técnicos verificados

- Escenario A: detección de fuerza bruta en Cowrie, alerta en Wazuh y disparo del flujo SOAR.
- Escenario B: telemetría y correlación de eventos críticos desde Windows Server 2022.
- Escenario C: identificación de artefacto malicioso (EICAR/dropper) con VirusTotal y contención en FortiGate.

## Evidencias documentadas (8 figuras)

### Figura 106

![Figura 106](evidencias/figura-106-consola-de-windows-ssh-p-2222-a.png)

Figura 106. Consola de Windows: ssh -p 2222 a 10.207.142.247, acceso al falso shell root@svr04, ejecución de whoami y exit.

### Figura 107

![Figura 107](evidencias/figura-107-wazuh-events-alertas-de-la-regla-100102.png)

Figura 107. Wazuh Events: alertas de la regla 100102 con el comando whoami ejecutado desde 10.207.142.120.

### Figura 108

![Figura 108](evidencias/figura-108-fortigate-diagnose-user-banned-ip-list-con.png)

Figura 108. FortiGate: diagnose user banned-ip list con 10.207.142.120 bloqueada (causa Administrative, vigencia de 5 minutos).

### Figura 109

![Figura 109](evidencias/figura-109-gmail-alerta-soar-wazuh-regla-100102-con.png)

Figura 109. Gmail: "Alerta SOAR Wazuh - Regla 100102" con el detalle del comando whoami desde 10.207.142.120 (destinatario ocultado).

### Figura 110

![Figura 110](evidencias/figura-110-inyeccion-del-evento-simulado-desde-185-220.png)

Figura 110. Inyección del evento simulado desde 185.220.101.1: alerta 100104, registro de integración con Shuffle y active-responses.log con "BLOQUEO EXITOSO" (identificador del webhook ocultado).

### Figura 111

![Figura 111](evidencias/figura-111-fortigate-diagnose-user-banned-ip-list-con.png)

Figura 111. FortiGate: diagnose user banned-ip list con 185.220.101.1 bloqueada (causa Administrative).

### Figura 112

![Figura 112](evidencias/figura-112-gmail-alerta-soar-wazuh-regla-100104-con.png)

Figura 112. Gmail: "Alerta SOAR Wazuh - Regla 100104" con la coincidencia CTI para 185.220.101.1 (destinatario ocultado).

### Figura 113

![Figura 113](evidencias/figura-113-gmail-alerta-soar-wazuh-regla-87105-con.png)

Figura 113. Gmail: "Alerta SOAR Wazuh - Regla 87105" con la detección de dropper_test.exe por 65 motores de VirusTotal (destinatario ocultado).
