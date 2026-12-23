# Entorno de desarrollo en Azure

Esta configuración crea un grupo de recursos, una red virtual y una subred. Los
valores predeterminados son para desarrollo y se pueden cambiar mediante
variables o un archivo `terraform.tfvars` local.

Supuestos:

- Se usará una suscripción Azure ya seleccionada/configurada fuera de Terraform.
- `eastus2` es la región inicial; cámbiala si no está disponible en la suscripción.
- La VNet usa `10.20.0.0/16` y la subred `10.20.1.0/24`; ajusta ambos rangos si
  se solapan con redes existentes.
- El estado de Terraform se guarda en Azure Storage mediante el backend `azurerm`.
  La cuenta y el contenedor deben existir antes de inicializar Terraform y deben
  ser independientes de los recursos que administra esta configuración.

## Despliegue con GitHub Actions

El workflow `Deploy Terraform to Azure` se ejecuta manualmente desde la pestaña
Actions. Planifica y aplica los cambios en el mismo job; no hay una aprobación
entre el plan y el apply. Configura reglas de protección y revisores requeridos
en el entorno de GitHub `dev` si quieres exigir aprobación antes del job.

Antes de ejecutarlo:

1. Crea una cuenta de almacenamiento y un contenedor para el estado. El workflow
   usa el blob `dev.terraform.tfstate`; no compartas esa clave con otra configuración.
2. Crea una identidad de Azure con una credencial federada OIDC para este
   repositorio y el entorno de GitHub `dev` (subject
   `repo:emacarron/infra-copilot-lab:environment:dev`). Asígnale permisos
   `Contributor` en la suscripción para crear el grupo de recursos y `Storage
   Blob Data Contributor` en el contenedor del estado, o permisos equivalentes.
3. Configura estas variables en el repositorio o en el entorno `dev` de GitHub:

   | Variable | Valor |
   | --- | --- |
   | `AZURE_CLIENT_ID` | ID de cliente de la identidad federada |
   | `AZURE_TENANT_ID` | ID del tenant de Azure |
   | `AZURE_SUBSCRIPTION_ID` | ID de la suscripción de destino |
   | `TF_STATE_RESOURCE_GROUP` | Grupo de recursos de la cuenta de almacenamiento |
   | `TF_STATE_STORAGE_ACCOUNT` | Nombre de la cuenta de almacenamiento |
   | `TF_STATE_CONTAINER` | Nombre del contenedor del estado |

El workflow utiliza los valores predeterminados de las variables de Terraform.
El estado y los planes pueden contener información sensible: restringe el acceso
al contenedor y no los publiques como artefactos.

Para trabajar localmente, autentícate en Azure, configura `ARM_SUBSCRIPTION_ID`
y ejecuta desde este directorio `terraform init` con los mismos valores de `resource_group_name`,
`storage_account_name`, `container_name` y `key=dev.terraform.tfstate` mediante
opciones `-backend-config`. Configura también la autenticación de Azure AD para
el backend, por ejemplo con `-backend-config="use_azuread_auth=true"`. Si ya
existe estado local, realiza una copia segura y usa
`terraform init -migrate-state` para migrarlo antes de ejecutar el workflow; no
crees un estado remoto vacío para recursos ya administrados. Después puedes
ejecutar `terraform fmt -check` y `terraform validate`.
