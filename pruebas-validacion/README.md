# Pruebas de Validación de Extremo a Extremo

Evidencias consolidadas de los tres escenarios de validación operacional del SOC:

- **Escenario A (Figuras 106–109):** intrusión SSH desde la WAN hacia Cowrie (`2222/TCP`), detección `100102`, bloqueo en FortiGate y alerta Gmail.
- **Escenario B (Figuras 110–112):** coincidencia con lista CDB `ioc-atacantes` (`regla 100104`, nivel 13) y contención inmediata.
- **Escenario C (Figura 113):** detección FIM de archivo malicioso enriquecida con VirusTotal (`regla 87105`) y notificación SOAR.
- **Documentación ilustrada:** consulta [`evidencias/README.md`](evidencias/README.md) para ver el detalle de las **Figuras 106 a 113**.

Véase también la sección 8 de [`docs/Documentacion_Tecnica_Final.md`](../docs/Documentacion_Tecnica_Final.md).
