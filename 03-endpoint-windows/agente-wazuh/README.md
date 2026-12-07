# Agente Wazuh en Windows Server 2022

## Pasos generales

1. Descargar el agente oficial compatible con Windows.
2. Configurar la dirección del Wazuh Manager como `10.0.10.10` durante el registro.
3. Permitir TCP 1514 y 1515 desde el servidor Windows hacia UBU-SOC/Wazuh.
4. Instalar el agente como servicio y comprobar su estado desde la consola de Wazuh.

## Puertos y validación

```powershell
Test-NetConnection 10.0.10.10 -Port 1514
Test-NetConnection 10.0.10.10 -Port 1515
Get-Service -Name WazuhSvc
```

## Archivos esperados

No se espera subir archivos de configuración ni binarios del agente.

RUTAS DE ORIGEN POSIBLES en Windows:

- Instalador descargado por el usuario: ruta elegida durante la instalación.
- Registro y configuración del servicio: `C:\Program Files (x86)\ossec-agent\ossec.conf`.

Como regla general, no se copia `ossec.conf` desde Windows a este repositorio.

## Secretos que deben ocultarse

- Claves de inscripción del agente.
- Certificados o contraseñas locales.
- Capturas con nombres de usuario, correo o tokens.

Sección del documento: **6.3**.
