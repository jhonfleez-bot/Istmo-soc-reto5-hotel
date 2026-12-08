# Objetivo 5 – Orquestación SOAR (Shuffle) y Respuesta Activa

Automatización de contención perimetral y notificaciones del SOC desplegada en `UBU-SOC`:

- **Respuesta activa nativa:** `active-response/fortigate-ban.py` enlazado a la regla `100104` en `ossec.conf`.
- **Orquestación SOAR:** playbook `Wazuh-shuffle-soar` en Shuffle (`10.0.10.10:3001`) con bloqueo vía API REST de FortiOS y notificación por correo electrónico.
- **Documentación ilustrada:** consulta [`evidencias/README.md`](evidencias/README.md) para ver el recorrido completo de las **Figuras 034 a 105**.

Véase también la sección 7 de [`docs/Documentacion_Tecnica_Final.md`](../docs/Documentacion_Tecnica_Final.md).
