# Evidencias – Migración del Honeypot Cowrie hacia la DMZ (`172.16.10.20`)

Registro técnico del traslado del contenedor `cowrie-honeypot` desde la interfaz LAN (`10.0.10.10`) hacia la interfaz DMZ (`172.16.10.20`) y su coexistencia con la pila SIEM Wazuh.

---

## Figura 013 – Archivo `docker-compose.yml` previo al traslado de interfaz

![Figura 013](figura-013-docker-compose-yml-previo-al-traslado-el.png)

* **Qué se observa en la captura:** Contenido inicial de `docker-compose.yml` de Cowrie donde el puerto `2222` estaba enlazado a la dirección LAN `10.0.10.10:2222:2222`.
* **Qué se realizó:** Se auditó la publicación previa del contenedor antes de reubicar su socket de escucha hacia la subred aislada DMZ.

---

## Figura 014 – Actualización de enlace a `172.16.10.20:2222` y verificación de `tabla 100`

![Figura 014](figura-014-reemplazo-con-sed-de-10-0-10.png)

* **Qué se observa en la captura:** Sustitución mediante `sed` de `10.0.10.10:2222:2222` por **`172.16.10.20:2222:2222`**, ajuste de comando a `docker-compose` y comprobación de la ruta por defecto en la `tabla 100` asociada a `ens37`.
* **Qué se realizó:** Se reconfiguró el binding de red del servicio Cowrie asegurando que el tráfico de retorno salga simétricamente por la interfaz DMZ (`172.16.10.1`).

---

## Figura 015 – Arranque de `cowrie-honeypot` y escucha en `172.16.10.20:2222`

![Figura 015](figura-015-docker-compose-up-d-contenedor-cowrie-honeypot.png)

* **Qué se observa en la captura:** Ejecución exitosa de `docker-compose up -d`, verificación del socket TCP escuchando exclusivamente en **`172.16.10.20:2222`** y confirmación de la regla `from 172.16.10.20 lookup 100`.
* **Qué se realizó:** Se puso en producción el sensor SSH de baja/media interacción aislado en la DMZ sin exponer puertos de gestión en la LAN.

---

## Figura 016 – Estado conjunto de `cowrie-honeypot` y la pila Wazuh 4.8.0 en `UBU-SOC`

![Figura 016](figura-016-contenedores-activos-en-ubu-soc-cowrie-honeypot.png)

* **Qué se observa en la captura:** Salida de `docker ps` en `UBU-SOC` mostrando activos simultáneamente el contenedor `cowrie-honeypot` (`172.16.10.20:2222->2222/tcp`) y los servicios de **Wazuh 4.8.0** (`manager`, `indexer`, `dashboard`).
* **Qué se realizó:** Se confirmó la estabilidad operativa conjunta del sensor de decepción y la plataforma de monitoreo central.
