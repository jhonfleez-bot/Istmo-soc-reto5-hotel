# Entregable 7: Informe Ejecutivo, Lecciones Aprendidas y Anexos Transversales

## 1. Informe Ejecutivo para la Gerencia — Hotel Casa Bahía
### Situación Inicial
El Hotel Casa Bahía enfrentaba intentos automatizados constantes de intrusión por SSH contra su infraestructura expuesta, sin personal de monitoreo nocturno y con el riesgo de compromiso de sus sistemas de reservas y datos de huéspedes.

### Solución Implementada
Se desplegó una arquitectura de engaño y defensa autónoma (**Istmo SOC — Reto 5**):
1. **Aislamiento Perimetral (FortiGate-VM):** Separación estricta entre Internet (WAN), la red administrativa del hotel (LAN) y una zona desmilitarizada (DMZ), impidiendo cualquier salto desde el exterior hacia los servidores internos.
2. **Señuelo de Inteligencia (Cowrie Honeypot):** Publicación controlada de un servidor trampa SSH en la DMZ que atrae y registra las técnicas, credenciales y herramientas de los atacantes sin exponer los equipos reales.
3. **Detección y Respuesta Autónoma (Wazuh SIEM + VirusTotal + Shuffle SOAR):** Correlación en tiempo real que identifica patrones de ataque, verifica archivos maliciosos y ordena al firewall bloquear automáticamente la IP atacante en **14 segundos** (cumpliendo la meta de < 2 minutos), notificando por correo a la administración.

### Impacto para el Negocio
- **Protección 24/7 sin guardia nocturna:** Contención autónoma antes de que el atacante pueda escalar privilegios.
- **Inteligencia accionable:** Visibilidad real de credenciales y vectores utilizados contra el hotel.
- **Cumplimiento normativo:** Protección proactiva de datos personales alineada con la Ley 81 de 2019 de Panamá.

---

## 2. Lecciones Aprendidas
- **Enrutamiento asimétrico en multi-homed Linux:** Al conectar `UBU-SOC` simultáneamente a LAN (`ens33`) y DMZ (`ens37`), fue indispensable configurar PBR (tabla `100`) para que las respuestas del honeypot salieran por `port3` de FortiGate.
- **Gestión de almacenamiento en SIEM contenedorizado:** La rotación de logs de Docker y limpieza de feeds temporales (`vd_updater`) evita que OpenSearch entre en bloqueo *flood stage*.
- **CTI híbrido en entornos aislados:** Combinar VirusTotal (hashes) con listas CDB locales (`ioc-atacantes`) garantiza detección completa incluso con IPs privadas de laboratorio.

---

## 3. Cápsula de Concienciación (Guion de 5 Minutos para Personal del Hotel)
- **Audiencia:** Recepcionistas, personal de reservas y administración del Hotel Casa Bahía.
- **3 reglas clave:**
  1. **Contraseñas robustas y MFA:** No reutilizar claves simples (`hotel2026`, `admin123`) ni compartir credenciales de recepción.
  2. **Verificación de adjuntos y enlaces:** Validar el remitente antes de abrir comprobantes o reservas externas y reportar archivos sospechosos a TI.
  3. **Separación de redes:** Nunca conectar dispositivos personales o de huéspedes a la red cableada o Wi-Fi administrativo de recepción.

---

## 4. Anexos de Integración con Asignaturas Paralelas
### Anexo A: Seguridad en Redes Inalámbricas (EID1057) — Wi-Fi de Huéspedes
- **Diseño:** SSID exclusivo (`CasaBahia-Guest`) sobre VLAN aislada con *Client Isolation* y **portal cautivo** con registro temporal de sesión.
- **Control perimetral:** Políticas en FortiGate que permiten únicamente salida a Internet (`HTTP/HTTPS/DNS`), bloqueando todo tráfico hacia LAN (`10.0.10.0/24`) y DMZ (`172.16.10.0/24`).

### Anexo B: Seguridad en Dispositivos Móviles (EID1062) — App de Check-in y Riesgos de API
- **Riesgos identificados:** Abuso de endpoints API de reservas/check-in móvil (fuerza bruta de tokens, enumeración IDOR y tráfico en redes Wi-Fi abiertas).
- **Mitigaciones:** Cifrado obligatorio TLS 1.2/1.3 con *Certificate Pinning*, tokens JWT de corta duración, *rate limiting* perimetral y correlación de logs API en Wazuh SIEM.
