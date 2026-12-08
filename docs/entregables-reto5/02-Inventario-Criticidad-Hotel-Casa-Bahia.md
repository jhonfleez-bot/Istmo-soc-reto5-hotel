# Entregable 2: Inventario de Activos y Matriz de Criticidad

## 1. Criterios de Valoración (Tríada CIA e Impacto al Negocio)
Cada activo del Hotel Casa Bahía y de su arquitectura SOC se clasifica según su impacto en **Confidencialidad (C)**, **Integridad (I)** y **Disponibilidad (D)** en escala de 1 (Bajo) a 3 (Alto):
- **Crítico (8–9 puntos):** Su caída o compromiso detiene la operación del hotel, expone datos personales de huéspedes (Ley 81 de 2019) o neutraliza la defensa perimetral.
- **Alto (6–7 puntos):** Componente esencial para visibilidad, correlación SIEM o respuesta automatizada.
- **Medio (4–5 puntos):** Entorno controlado de decepción o soporte auxiliar sin datos reales de clientes.

## 2. Inventario de Activos del Homelab "Istmo SOC — Hotel Casa Bahía"

| ID | Activo | Dirección IP / Segmento | Sistema / Tecnología | Propietario | C | I | D | Criticidad | Justificación operativa |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **ACT-01** | Firewall Perimetral `FortiGate-VM` | `port1` (WAN DHCP), `port2` (`10.0.10.1`), `port3` (`172.16.10.1`) | FortiOS (Evaluación permanente, 3 interfaces / 3 políticas) | Infraestructura | 3 | 3 | 3 | **Crítico (9)** | Controla todo el tránsito WAN/LAN/DMZ, publica VIP DNAT y ejecuta el bloqueo dinámico de IPs atacantes |
| **ACT-02** | Servidor Corporativo `WIN-SRV22` | `10.0.10.15/24` (LAN `VMnet2`) | Windows Server 2022 Standard + Agente Wazuh | Operaciones Hotel | 3 | 3 | 3 | **Crítico (9)** | Representa la infraestructura interna de gestión/reservas del hotel protegida contra movimiento lateral |
| **ACT-03** | Servidor SIEM/SOAR `UBU-SOC` | `10.0.10.10/24` (`ens33` LAN) y `172.16.10.20/24` (`ens37` DMZ) | Ubuntu Server 24.04 LTS + Docker Engine | Equipo SOC | 3 | 3 | 2 | **Crítico (8)** | Aloja el motor SIEM Wazuh, orquestador Shuffle SOAR y aislamiento PBR entre redes |
| **ACT-04** | Pila SIEM `Wazuh Single-Node` | `10.0.10.10` (`1514/TCP`, `514/UDP`, `443/TCP`) | Wazuh 4.8.0 (Manager, Indexer, Dashboard) | Analista SOC | 3 | 3 | 2 | **Crítico (8)** | Correlaciona telemetría de Cowrie, Windows y FortiGate; dispara reglas CTI y acciones de respuesta |
| **ACT-05** | Orquestador `Shuffle SOAR` | `10.0.10.10:3001` (Docker interno) | Shuffle Backend, Frontend, Orborus, OpenSearch | Analista SOC | 2 | 3 | 2 | **Alto (7)** | Ejecuta playbooks automatizados de contención en FortiGate y notificación de alertas |
| **ACT-06** | Señuelo SSH `cowrie-honeypot` | `172.16.10.20:2222` (DMZ `VMnet3`) | Cowrie Docker (interacción media) | Equipo SOC | 1 | 2 | 2 | **Medio (5)** | Activo de engaño expuesto controlado para capturar TTPs, credenciales y muestras sin riesgo real |
| **ACT-07** | Segmento Wi-Fi Huéspedes (Diseño) | VLAN Huéspedes aislada (Portal Cautivo) | Punto de acceso segmentado sin ruta a LAN | Infraestructura | 2 | 2 | 2 | **Alto (6)** | Aísla dispositivos de huéspedes respecto a servidores administrativos y DMZ |
| **ACT-08** | App Móvil Check-in / API Reservas (Diseño) | Servicio publicado controlado | Cliente móvil + API REST | Operaciones Hotel | 3 | 3 | 2 | **Crítico (8)** | Gestiona datos personales de huéspedes; requiere autenticación robusta y validación de entrada |
