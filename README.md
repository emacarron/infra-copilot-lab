# infra-copilot-lab
Lo que querais

## Apache en Ubuntu con Ansible

El playbook `ansible/apache.yml` instala Apache y garantiza que el servicio
esté iniciado y habilitado al arrancar. Se puede aplicar repetidamente.

Requisitos: Ansible instalado en el equipo de control; un servidor Ubuntu con
Python 3, acceso SSH y un usuario con permisos de sudo; y acceso del servidor a
los repositorios APT. El inventario `ansible/inventory.ini` es ficticio: sustituye
la dirección y el usuario por los de tu entorno antes de usarlo. No incluyas
contraseñas ni claves privadas en el inventario.

Para comprobar la sintaxis sin ejecutar las tareas:

```sh
ansible-playbook -i ansible/inventory.ini ansible/apache.yml --syntax-check
```

Para aplicarlo cuando el inventario esté configurado:

```sh
ansible-playbook -i ansible/inventory.ini ansible/apache.yml --ask-become-pass
```

Omite `--ask-become-pass` si sudo no requiere contraseña.
