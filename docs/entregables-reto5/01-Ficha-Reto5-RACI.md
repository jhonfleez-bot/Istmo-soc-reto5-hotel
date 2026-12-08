# Entregable 1: Ficha del Reto 5 y Matriz RACI

## 1. Identificación del Proyecto
- **Asignatura:** Técnicas de Seguridad Informática I (EID1067) — ITSE
- **Reto asignado:** Reto 5 — *"Anzuelo en el hotel"*
- **Equipo de trabajo:** Azure Force (Jonathan Rodriguez, Joncole Leon, Carlos Bernal)
- **Organización simulada:** Hotel Casa Bahía (hotel boutique en Casco Viejo, Panamá)
- **Funciones NIST CSF 2.0 priorizadas:** **Detectar (DE)** y **Responder (RS)**

## 2. Contexto y Problemática
El Hotel Casa Bahía depende de su plataforma digital de reservas y servicios en línea. Durante la última semana, sus registros perimetrales evidenciaron miles de intentos de acceso SSH no autorizados procedentes de orígenes sin relación comercial con el hotel. La gerencia no cuenta con personal de ciberseguridad en turno nocturno y requiere convertir esa superficie de ataque en inteligencia accionable, conteniendo automáticamente cualquier intrusión sin comprometer los sistemas productivos.

## 3. Pregunta Esencial
> *¿Cómo convertir al atacante en una fuente de inteligencia sin poner en riesgo los sistemas reales?*

**Respuesta:** Se logra desacoplando la superficie expuesta de los activos críticos mediante una arquitectura de engaño segmentada y automatizada. El riesgo sobre los sistemas reales del Hotel Casa Bahía (`WIN-SRV22` en la LAN `10.0.10.0/24`) se neutraliza desplegando un honeypot **Cowrie** contenedorizado dentro de una zona desmilitarizada (`DMZ 172.16.10.0/24`), publicado únicamente mediante redirección controlada (`VIP DNAT` en FortiGate-VM hacia `TCP/2222`), con enrutamiento basado en políticas (PBR) en `UBU-SOC` y la política explícita `DMZ-a-LAN-Deny` que impide todo movimiento lateral. A su vez, cada interacción del intruso en el señuelo (credenciales, comandos y descargas) se ingesta en **Wazuh SIEM**, se enriquece con Inteligencia de Amenazas (**lista CDB `ioc-atacantes`** y **VirusTotal**) y dispara **Shuffle SOAR** para bloquear automáticamente la IP atacante en FortiGate-VM en menos de dos minutos.

## 4. Objetivos del Reto 5
- **Objetivo general:** Implementar un esquema de engaño y automatización defensiva con Cowrie, CTI y respuestas automatizadas en Wazuh, para detectar y contener ataques de forma temprana.
- **Objetivos específicos:**
  1. Desplegar Cowrie en Docker dentro de la zona desmilitarizada (`172.16.10.20:2222`) y publicarlo hacia la WAN mediante objeto VIP DNAT en FortiGate-VM (`port1` -> `port3`), sin exponer el servicio SSH administrativo real.
  2. Enviar los registros estructurados (`cowrie.json`) a Wazuh Manager y crear reglas locales de correlación (`100101` a `100104`) para intentos de autenticación, inicio de sesión exitoso, ejecución de comandos y descarga de artefactos.
  3. Enriquecer los indicadores comprometidos mediante Inteligencia de Amenazas (lista local CDB `ioc-atacantes` e integración nativa con la API de VirusTotal).
  4. Automatizar la contención y notificación mediante orquestación SOAR en Shuffle (`Wazuh-shuffle-soar`), bloqueo perimetral vía API REST en FortiGate-VM (`fortigate-ban.py`) y alertas por correo electrónico.
  5. Elaborar un perfil táctico del atacante con credenciales probadas, comandos ejecutados, muestras capturadas y mapeo MITRE ATT&CK.

## 5. Alcance Cumplido (Mínimo y Excelencia)
| Nivel | Requisito del Reto 5 | Implementación verificada |
| :--- | :--- | :--- |
| **Alcance mínimo** | Cowrie integrado a Wazuh, ≥ 3 reglas, 1 respuesta activa, perfil del atacante | Cowrie ingerido vía `localfile` JSON, 4 reglas locales (`100101`–`100104`), bloqueo automático y perfil táctico documentado |
| **Alcance de excelencia** | Shuffle SOAR en Docker, integración nativa de VirusTotal en Wazuh y honeypot en DMZ usando `port3` de FortiGate | Pila Shuffle operativa (`3001`), módulo `integrator` con VirusTotal activo y red DMZ dedicada `172.16.10.0/24` en `port3` con PBR en Ubuntu |

## 6. Reglas de Enfrentamiento y Ética
- Toda validación ofensiva (fuerza bruta SSH, sesiones interactivas y pruebas con muestras EICAR) se ejecutó exclusivamente dentro del entorno aislado de laboratorio contra la interfaz WAN del homelab.
- Queda estrictamente prohibido escanear o interactuar con redes institucionales del ITSE, infraestructura de terceros o activos fuera del alcance del proyecto.
- Cada prueba quedó registrada con marca temporal, herramienta empleada, objetivo y resultado esperado en `pruebas-validacion/`.

## 7. Matriz RACI del Equipo (Roles de Liderazgo)
*Nota: Los roles establecen liderazgo técnico; todos los integrantes dominan la arquitectura completa para la defensa.*

| Actividad / Entregable | Ing. Infraestructura Defensiva (`Jonathan Rodriguez`) | Analista SOC (`Joncole Leon`) | Líder de Respuesta y GRC (`Carlos Bernal`) |
| :--- | :---: | :---: | :---: |
| Segmentación VMware, PBR Ubuntu y políticas FortiGate-VM (`port1`–`port3`) | **R / A** | C | I |
| Despliegue de Cowrie Honeypot en DMZ y agente Wazuh en `WIN-SRV22` | **R / A** | C | I |
| Reglas locales Wazuh (`100101`–`100104`), lista CDB `ioc-atacantes` y VirusTotal | C | **R / A** | I |
| Orquestación Shuffle SOAR (`Wazuh-shuffle-soar`) y bloqueo API en FortiGate | C | **R** | **A** |
| Plan de Respuesta a Incidentes (IRP), Tabletop (MTTD/MTTR) y Forense SHA-256 | I | C | **R / A** |
| Informe Ejecutivo, cápsula de concienciación y bitácora del repositorio | C | C | **R / A** |

*(R = Responsable de ejecución, A = Aprobador/Dueño, C = Consultado, I = Informado)*
