# Componente DMZ – Despliegue de Decepción Activa (Honeypot Cowrie)

## Descripción del objetivo cumplido

Desplegar Cowrie contenedorizado sobre `172.16.10.20:2222` simulando un servidor Linux vulnerable para capturar credenciales de fuerza bruta, comandos post-explotación y descarga de artefactos maliciosos en formato JSON (`cowrie.json`).

## Criterios técnicos verificados

- Contenedor `cowrie-honeypot` escuchando exclusivamente en `172.16.10.20:2222`.
- Registro estructurado en `cowrie.json` ingerido en tiempo real por Wazuh Manager.
- Sesiones interactivas y descargas capturadas sin comprometer el host real.

## Evidencias documentadas (4 figuras)

### Figura 13

![Figura 13](evidencias/figura-013-docker-compose-yml-previo-al-traslado-el.png)

Figura 13. docker-compose.yml previo al traslado: el puerto 2222 se publicaba en 10.0.10.10.

### Figura 14

![Figura 14](evidencias/figura-014-reemplazo-con-sed-de-10-0-10.png)

Figura 14. Reemplazo con sed de "10.0.10.10:2222:2222" por "172.16.10.20:2222:2222"; "docker compose up -d" falla (unknown shorthand flag) y la tabla 100 ya contiene la ruta por defecto por ens37.

### Figura 15

![Figura 15](evidencias/figura-015-docker-compose-up-d-contenedor-cowrie-honeypot.png)

Figura 15. docker-compose up -d: contenedor cowrie-honeypot iniciado, socket escuchando en 172.16.10.20:2222 y regla "from 172.16.10.20 lookup 100".

### Figura 16

![Figura 16](evidencias/figura-016-contenedores-activos-en-ubu-soc-cowrie-honeypot.png)

Figura 16. Contenedores activos en UBU-SOC: cowrie-honeypot (172.16.10.20:2222) y pila Wazuh 4.8.0.
