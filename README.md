# 🚀 Terraform Practice -- NGINX Server en AWS

Este proyecto despliega una instancia EC2 con **NGINX** usando
**Terraform**, con acceso por **SSH** mediante llaves públicas/privadas.

------------------------------------------------------------------------

## ✅ Requisitos

Antes de comenzar, asegúrate de tener instalado:

-   Terraform
-   Git
-   AWS CLI (para autenticarte con tu cuenta de AWS)
-   Una cuenta activa en AWS

------------------------------------------------------------------------

## 🔐 Generar llaves SSH (para acceso a la instancia)

Este comando genera un **par de llaves (privada y pública)**:

``` bash
ssh-keygen -t rsa -b 2048 -f "nginx-server.key"
```

Esto generará dos archivos:

-   `nginx-server.key` → 🔒 Llave privada (NO se sube a GitHub)
-   `nginx-server.key.pub` → 🔑 Llave pública (sí se usa en Terraform)

Estas llaves son utilizadas por el recurso `aws_key_pair` dentro de
Terraform.

------------------------------------------------------------------------

## ☁️ Configurar AWS CLI (obligatorio)

``` bash
aws configure
```

Se pedirá:

-   AWS Access Key ID\
-   AWS Secret Access Key\
-   Región por defecto (Ej: `us-east-1`)\
-   Formato de salida (Ej: `json`)

Esto permite que Terraform se comunique con tu cuenta de AWS.

------------------------------------------------------------------------

## 🧱 Comandos básicos de Terraform

Inicializar:

``` bash
terraform init
```

Plan de ejecución:

``` bash
terraform plan
```

Aplicar cambios:

``` bash
terraform apply
```

Destruir infraestructura:

``` bash
terraform destroy
```

------------------------------------------------------------------------

## 🌐 Acceder al servidor

Obtener IP pública:

``` bash
terraform output server_public_ip
```

Acceso por navegador:

``` text
http://IP_PUBLICA
```

Acceso por SSH:

``` bash
ssh -i nginx-server.key ubuntu@IP_PUBLICA
```

------------------------------------------------------------------------

## ⚠️ Seguridad

Nunca subir:

-   `.terraform/`
-   `terraform.tfstate`
-   `terraform.tfstate.backup`
-   `*.key`
-   `*.key.pub`
-   `*.tfvars`

------------------------------------------------------------------------

## 🧠 Autor

Josue Cumpa -- DevOps Practice 🚀
