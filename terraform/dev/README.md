# Entorno de desarrollo en Azure

Esta configuración crea un grupo de recursos, una VNet, una subred y una VM
Linux Ubuntu 22.04 con disco Standard y autenticación SSH por clave. La VM usa
una interfaz conectada a la subred existente, sin IP pública ni contraseña.

## Requisitos y configuración

- Terraform >= 1.5 y proveedor AzureRM ~> 4.0. Para planificar o desplegar,
  configura la autenticación y el ID de una suscripción Azure externamente.
- La región (`location`, por defecto `eastus2`) debe disponer de la imagen
  Ubuntu 22.04 LTS Gen2 y del tamaño elegido (`vm_size`, `Standard_B2s` por
  defecto); comprueba también la cuota. La imagen usa la versión `latest`.
- Ajusta `project_name`, `environment` y los rangos CIDR de la VNet y subred
  si corresponde; evita solapamientos con redes existentes.
- Proporciona `vm_admin_ssh_public_key` con una clave pública RSA en formato
  OpenSSH y, si lo deseas, cambia `vm_admin_username` (por defecto `azureuser`).
  Por ejemplo, define localmente
  `TF_VAR_vm_admin_ssh_public_key` con el contenido de tu archivo `.pub`.
  No incluyas claves privadas ni credenciales en Terraform o en el repositorio.
- El estado de Terraform queda local; no se configura backend remoto. Protégelo:
  puede contener datos de infraestructura y la clave pública.

## Conectividad privada

La IP privada se asigna dinámicamente y se publica en la salida
`virtual_machine_private_ip_address`. Para conectar por SSH necesitas una ruta
privada a la VNet, por ejemplo mediante VPN, ExpressRoute o un bastión ya
existente, y reglas de red que permitan TCP/22 desde el origen autorizado.
Esta configuración no crea esos componentes ni garantiza acceso saliente a
Internet; configura la salida explícitamente si se necesita.

## Validación

Desde este directorio, sin credenciales ni backend configurado:

```sh
terraform fmt -check
terraform init -backend=false
terraform validate
```

`init` necesita acceso a los proveedores. Antes de desplegar, configura la
autenticación de Azure y la variable de clave pública, y revisa `terraform plan`
con los valores y permisos de la suscripción de destino. Planificar puede
consultar Azure y requiere credenciales; no crea los recursos.
