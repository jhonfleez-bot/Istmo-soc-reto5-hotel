# Guía Paso a Paso: Replicación y Verificación (Reto 5)

```text
Proyecto: Istmo SOC — Reto 5 (Hotel Casa Bahía)
Equipo:   Azure Force (Jonathan Rodriguez, Joncole Leon, Carlos Bernal)
**2.**
```bash
cat << 'EOF' >> docs/Guia_Despliegue_y_Verificacion.md

## Paso 1: Red y PBR en UBU-SOC

```bash
# 1. VMware: ens33 LAN (10.0.10.10/24) y ens37 DMZ (172.16.10.20/24)
sudo cp 01-dmz-segmentacion/ubuntu-pbr/netplan/*.yaml /etc/netplan/
sudo chmod 600 /etc/netplan/*.yaml && sudo netplan apply
ip -br addr show ens33 ens37 && ip rule show && ip route show table 100
**3.**
```bash
cat << 'EOF' >> docs/Guia_Despliegue_y_Verificacion.md

## Paso 2: Configuración FortiGate-VM (CLI)

```text
# 1. VMware: port1 (WAN), port2 (LAN 10.0.10.1), port3 (DMZ 172.16.10.1)
config system interface
    edit "port1"
        set mode dhcp
        set allowaccess ping https ssh http
    next
    edit "port2"
        set ip 10.0.10.1 255.255.255.0
        set allowaccess ping https ssh
    next
    edit "port3"
        set ip 172.16.10.1 255.255.255.0
        set allowaccess ping
    next
end
# 2. Objeto VIP DNAT (TCP/2222 -> 172.16.10.20:2222):
config firewall vip
    edit "VIP-Ubuntu-Cowrie"
        set extintf "port1"
        set mappedip "172.16.10.20"
        set portforward enable
        set extport 2222
        set mappedport 2222
    next
end
# 3. Políticas de firewall (1: LAN-a-WAN, 2: WAN-a-DMZ, 3: DMZ-a-LAN):
config firewall policy
    edit 1
        set name "LAN-a-WAN"
        set srcintf "port2"
        set dstintf "port1"
        set action accept
        set srcaddr "all"
        set dstaddr "all"
        set schedule "always"
        set service "ALL"
        set logtraffic all
        set nat enable
    next
    edit 2
        set name "WAN-a-DMZ-Cowrie"
        set srcintf "port1"
        set dstintf "port3"
        set action accept
        set srcaddr "all"
        set dstaddr "VIP-Ubuntu-Cowrie"
        set schedule "always"
        set service "ALL"
        set logtraffic all
    next
    edit 3
        set name "DMZ-a-LAN-Deny"
        set srcintf "port3"
        set dstintf "port2"
        set action deny
        set srcaddr "all"
        set dstaddr "all"
        set schedule "always"
        set service "ALL"
        set logtraffic all
    next
end
get system interface physical
show firewall vip
show firewall policy
**12.**
```bash
cat << 'EOF' >> docs/Guia_Despliegue_y_Verificacion.md

## Paso 3: Honeypot Cowrie en DMZ

```bash
# 1. Levantar cowrie-honeypot en 172.16.10.20:2222:
cd ~/istmo-soc-reto5-hotel-casa-bahia/honeypot-cowrie
sudo docker compose up -d && sudo docker ps --filter "name=cowrie-honeypot"
**13.**
```bash
cat << 'EOF' >> docs/Guia_Despliegue_y_Verificacion.md

## Paso 4: Wazuh SIEM, Reglas, CDB y VirusTotal

```bash
# 1. Levantar Wazuh y cargar ossec.conf y local_rules.xml:
cd ~/istmo-soc-reto5-hotel-casa-bahia/04-siem-wazuh/docker && sudo docker compose up -d
cd ~/istmo-soc-reto5-hotel-casa-bahia/04-siem-wazuh
sudo docker cp config/ossec.conf single-node-wazuh.manager-1:/var/ossec/etc/ossec.conf
sudo docker cp rules/local_rules.xml single-node-wazuh.manager-1:/var/ossec/etc/rules/local_rules.xml
sudo docker cp lists/ioc-atacantes single-node-wazuh.manager-1:/var/ossec/etc/lists/ioc-atacantes
sudo docker exec single-node-wazuh.manager-1 /var/ossec/bin/wazuh-makelists
sudo docker restart single-node-wazuh.manager-1
**15.**
```bash
cat << 'EOF' >> docs/Guia_Despliegue_y_Verificacion.md

## Paso 5: Shuffle SOAR y Respuesta Activa FortiGate

```bash
# 1. Levantar Shuffle SOAR ([http://10.0.10.10:3001](http://10.0.10.10:3001)):
cd ~/istmo-soc-reto5-hotel-casa-bahia/05-soar-respuesta-activa/shuffle && sudo docker compose up -d
curl -s -o /dev/null -w "Shuffle HTTP: %{http_code}\n" [http://127.0.0.1:3001](http://127.0.0.1:3001)
# 2. Instalar fortigate-ban.py (750 root:wazuh) y reiniciar Wazuh:
cd ~/istmo-soc-reto5-hotel-casa-bahia/05-soar-respuesta-activa
sudo docker cp active-response/fortigate-ban.py single-node-wazuh.manager-1:/var/ossec/active-response/bin/fortigate-ban.py
# 2. En CLI de FortiGate-VM: diagnose user banned-ip list
```
