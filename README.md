# Tarea 1: Despliegue de Servidor Web con Terraform
**Estudiante:** Yorli Gonzalez Falla

## Descripción
Este repositorio contiene el código de Terraform necesario para desplegar una infraestructura básica en AWS, cumpliendo con las siguientes características:
- VPC personalizada.
- Subnet pública.
- Internet Gateway y Tabla de Enrutamiento.
- Security Group con acceso HTTP (80) y SSH (22).
- Instancia EC2 (Amazon Linux 2) con servidor Apache pre-instalado.

## Requisitos Previos
Antes de comenzar, asegúrese de tener instalado y configurado:
1. **AWS CLI**: [Instalación y Configuración](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-getting-started.html).
2. **Terraform**: [Descargar Terraform](https://www.terraform.io/downloads.html).
3. **Credenciales de AWS**: Configuradas mediante `aws configure`.

## Estructura del Proyecto
- `main.tf`: Define los recursos de infraestructura (VPC, SG, EC2).
- `variables.tf`: Define las variables parametrizables del despliegue.
- `outputs.tf`: Muestra la IP pública y la URL una vez finalizado el proceso.

## Pasos para la Ejecución

### 1. Inicializar Terraform
Descarga los proveedores necesarios y prepara el entorno de trabajo.
```bash
terraform init
```

### 2. Generar Plan de Ejecución
Verifica los cambios que se realizarán en la infraestructura antes de aplicarlos.
```bash
terraform plan
```

### 3. Aplicar Cambios
Crea los recursos en AWS. Deberá escribir `yes` cuando se le solicite confirmación.
```bash
terraform apply
```

### 4. Verificar Despliegue
Al finalizar, Terraform mostrará el `web_url`. Copie y pegue esa dirección en su navegador para ver el sitio demo:
`http://<IP_PUBLICA>`

### 5. Destruir Infraestructura (Opcional)
Para evitar cargos innecesarios en AWS, puede eliminar los recursos creados.
```bash
terraform destroy
```
