# Evidencias – Objetivo 3: Monitoreo del Endpoint Windows Server 2022

Registro visual de la inscripción del agente Wazuh en `WIN-D6N5FO12O31` (`10.0.10.15`), recepción de eventos nativos de Windows y visibilidad centralizada en el SIEM.

---

## Figura 021 – Evento `"Wazuh agent started"` del agente `001` (`WIN-D6N5FO12O31`)

![Figura 021](figura-021-wazuh-discover-evento-del-agente-001-win.png)

* **Qué se observa en la captura:** Vista *Wazuh Discover* mostrando el evento `"Wazuh agent started"` reportado por el **agente `001`** (`WIN-D6N5FO12O31`, IP `10.0.10.15`) hacia `wazuh.manager`.
* **Qué se realizó:** Se confirmó el enrolamiento exitoso (`TCP 1515`) y la transmisión cifrada de telemetría (`TCP 1514`) desde el endpoint Windows hacia el servidor SOC.

---

## Figura 022 – Ingesta de evento nativo de Windows (`EventID 16384`) en Wazuh Discover

![Figura 022](figura-022-wazuh-discover-evento-de-windows-16384-software.png)

* **Qué se observa en la captura:** Detalle de documento indexado en *Wazuh Discover* correspondiente al **evento de Windows `16384`** (*Software Protection Platform Service*) recolectado desde el canal `Application` de `10.0.10.15`.
* **Qué se realizó:** Se validó el parseo correcto de los registros de eventos de Windows (*EventChannel*) dentro del indexador del SIEM.

---

## Figura 023 – Estado activo de agentes en Wazuh Threat Hunting

![Figura 023](figura-023-wazuh-threat-hunting-el-panel-de-agentes.png)

* **Qué se observa en la captura:** Panel *Wazuh Threat Hunting* mostrando activos tanto el endpoint **`WIN-D6N5FO12O31`** como el nodo **`wazuh.manager`**, contabilizando **23 alertas** registradas en la última hora.
* **Qué se realizó:** Se comprobó la visibilidad unificada de endpoints internos y sensores perimetrales desde la consola central del SOC.
