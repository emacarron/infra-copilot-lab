# Entorno de desarrollo en Azure

Esta configuración crea un grupo de recursos, una red virtual y una subred. Los
valores predeterminados son para desarrollo y se pueden cambiar mediante
variables o un archivo `terraform.tfvars` local.

Supuestos:

- Se usará una suscripción Azure ya seleccionada/configurada fuera de Terraform.
- `eastus2` es la región inicial; cámbiala si no está disponible en la suscripción.
- La VNet usa `10.20.0.0/16` y la subred `10.20.1.0/24`; ajusta ambos rangos si
  se solapan con redes existentes.
- El estado de Terraform queda local. No se configura backend remoto.

Desde este directorio, `terraform init`, `terraform fmt -check` y
`terraform validate` permiten preparar y comprobar la configuración. No se ha
ejecutado ningún despliegue.
