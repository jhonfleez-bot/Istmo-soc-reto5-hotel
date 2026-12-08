# Objetivo 4 – SIEM Wazuh 4.8.0, Reglas Locales, CTI y VirusTotal

Configuración y evidencias del motor analítico central desplegado en `UBU-SOC` (`10.0.10.10`):

- **Ingesta:** volumen compartido de `cowrie.json` hacia `single-node-wazuh.manager-1`.
- **Taxonomía de reglas:** reglas `100101`–`100104` en `rules/local_rules.xml` y lista CDB `lists/ioc-atacantes`.
- **Enriquecimiento:** monitoreo FIM en tiempo real integrado con VirusTotal (`regla 87105`).
- **Documentación ilustrada:** consulta [`evidencias/README.md`](evidencias/README.md) para ver el recorrido completo de las **Figuras 017–020 y 024–033**.

Véase también la sección 6 de [`docs/Documentacion_Tecnica_Final.md`](../docs/Documentacion_Tecnica_Final.md).
