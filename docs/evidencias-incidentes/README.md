# Evidencias – Bitácora de Incidencias Técnicas y Resoluciones

Registro forense de los incidentes de red y sintaxis de FortiOS diagnosticados y resueltos durante el despliegue de la DMZ y la interfaz WAN.

---

## Figura 114 – Editor de redes virtuales de VMware (`VMnet0`, `VMnet1` y `VMnet8`)

![Figura 114](figura-114-editor-de-red-virtual-de-vmware-vmnet0.png)

* **Qué se observa en la captura:** *Virtual Network Editor* de VMware Workstation mostrando la asignación de `VMnet0` (puente automático), `VMnet1` (*Host-only*, `192.168.2.0`) y `VMnet8` (*NAT*, `192.168.74.0`).
* **Qué se realizó:** Se auditó la topología virtual del hipervisor para aislar por qué el adaptador puenteado o los segmentos privados presentaban pérdida de conectividad.

---

## Figura 115 – Fallo de conectividad inicial desde `UBU-SOC` hacia `172.16.10.1`

![Figura 115](figura-115-ubu-soc-ping-a-172-16-10.png)

* **Qué se observa en la captura:** Ejecución de `ping 172.16.10.1` en `UBU-SOC` devolviendo `Destination Host Unreachable`.
* **Qué se realizó:** Se documentó el síntoma inicial antes de alinear las direcciones MAC entre los adaptadores de VMware y los puertos lógicos de FortiOS.

---

## Figura 116 – Interfaz `ens37` activa con vecino ARP `172.16.10.1` en estado `FAILED`

![Figura 116](figura-116-ubu-soc-ens37-up-con-172-16.png)

* **Qué se observa en la captura:** Salida de `ip addr` e `ip neigh` confirmando `ens37` en estado `UP` (`172.16.10.20/24`) pero sin respuesta ARP de `172.16.10.1` (`FAILED`).
* **Qué se realizó:** Se determinó que el fallo ocurría en capa 2 por un desajuste de mapeo entre las NIC virtuales del FortiGate-VM.

---

## Figura 117 – Interfaz `port1` sin concesión DHCP (`0.0.0.0`)

![Figura 117](figura-117-fortigate-get-system-interface-physical-con-port1.png)

* **Qué se observa en la captura:** Comando `get system interface physical` en FortiGate mostrando `port1` en `mode: dhcp` con dirección `0.0.0.0 0.0.0.0`.
* **Qué se realizó:** Se evidenció la ausencia de oferta DHCP cuando el adaptador puenteado estaba mapeado a un puerto distinto de `port1`.

---

## Figura 118 – Captura de paquetes con `diagnose sniffer packet port1`

![Figura 118](figura-118-fortigate-diagnose-sniffer-packet-port1-muestra-solicitudes.png)

* **Qué se observa en la captura:** Sniffer interno de FortiOS mostrando tramas salientes `0.0.0.0.68 -> 255.255.255.255.67` (`DHCP Discover`) sin recibir respuesta de retorno.
* **Qué se realizó:** Se confirmó que el cliente DHCP de FortiOS transmitía correctamente, acotando el problema al enlace físico/virtual del adaptador puenteado.

---

## Figura 119 – Inventario de direcciones MAC físicas en FortiOS (`diagnose hardware deviceinfo nic`)

![Figura 119](figura-119-fortigate-diagnose-hardware-deviceinfo-nic-confirma-las.png)

* **Qué se observa en la captura:** Salida de hardware de red de FortiOS identificando las MAC exactas de cada puerto: `port1` (`00:0c:29:5f:83:e0`), `port2` (`00:0c:29:5f:83:cc`) y `port3` (`00:0c:29:5f:83:d6`).
* **Qué se realizó:** Se obtuvo la correspondencia unívoca entre los puertos lógicos de FortiOS y los adaptadores de red de VMware Workstation.

---

## Figura 120 – Desajuste detectado en Adaptador de Red 3 de VMware (`MAC ...:E0`)

![Figura 120](figura-120-vmware-adaptador-de-red-3-vmnet2-con.png)

* **Qué se observa en la captura:** Configuración avanzada del *Network Adapter 3* en VMware mostrando la MAC `00:0C:29:5F:83:E0` (que FortiOS asigna a `port1`) conectada erróneamente a `VMnet2`.
* **Qué se realizó:** Se localizó el cruce de orden de enumeración PCI de VMware que provocaba el intercambio entre interfaces.

---

## Figura 121 – Desajuste detectado en Adaptador de Red 1 de VMware (`MAC ...:CC`)

![Figura 121](figura-121-vmware-adaptador-de-red-1-en-puente.png)

* **Qué se observa en la captura:** Configuración avanzada del *Network Adapter 1* (*Bridged*) exhibiendo la MAC `00:0C:29:5F:83:CC` (correspondiente a `port2` en FortiOS).
* **Qué se realizó:** Se confirmó el mapeo cruzado para proceder a asignar cada red virtual al adaptador correspondiente a su MAC real.

---

## Figura 122 – Resultado intermedio tras alinear la DMZ (`172.16.10.1` operativo)

![Figura 122](figura-122-ubu-soc-tras-reasignar-adaptadores-172-16.png)

* **Qué se observa en la captura:** Pruebas ICMP en `UBU-SOC` tras corregir el adaptador de `port3`: `172.16.10.1` responde con **0% de pérdida**, mientras `10.0.10.1` aún quedaba pendiente de alinear con `port2`.
* **Qué se realizó:** Se validó paso a paso la recuperación de cada segmento hasta dejar las tres interfaces en su red definitiva.

---

## Figura 123 – Restricción de opciones de `grep` en la CLI de FortiOS

![Figura 123](figura-123-fortios-grep-invalid-option-e-al-filtrar.png)

* **Qué se observa en la captura:** Mensaje `grep: invalid option -- 'E'` al intentar filtrar la salida de `diagnose hardware deviceinfo nic` con expresiones regulares extendidas.
* **Qué se realizó:** Se documentó la limitación del filtro `grep` integrado en FortiOS, sustituyéndolo por búsquedas simples de cadena.

---

## Figura 124 – Error de sintaxis al consultar interfaces con `get system interface portX`

![Figura 124](figura-124-fortios-command-parse-error-before-port1-y.png)

* **Qué se observa en la captura:** Error `command parse error before port1` (`Return code -61`) al ejecutar `get system interface port1` en FortiOS.
* **Qué se realizó:** Se corrigió la sintaxis empleando `show system interface port1` para configuración y `get system interface physical` para estado operativo.

---

## Figura 125 – Sintaxis válida para renovación DHCP (`execute interface dhcpclient-renew port1`)

![Figura 125](figura-125-fortios-execute-dhcp-client-renew-port1-rechazado.png)

* **Qué se observa en la captura:** Rechazo del comando `execute dhcp client renew port1` (`error before client`) y adopción de la instrucción válida **`execute interface dhcpclient-renew port1`**.
* **Qué se realizó:** Se estandarizó el procedimiento CLI para forzar la renovación de concesión WAN en FortiOS.
