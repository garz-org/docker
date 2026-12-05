# PinEat · Docker

Entorno de desarrollo de **PinEat** con **Docker Compose**. Levanta con un solo comando las cuatro aplicaciones Laravel y la base de datos MySQL.

## Servicios

| Servicio | Puerto | Descripción |
|---|---|---|
| `api-grupos` | 8001 | API de grupos y roles |
| `api-posts` | 8002 | API de publicaciones, comentarios y likes |
| `api-usuarios` | 8003 | API de usuarios, perfiles y autenticación |
| `backoffice` | 8004 | Panel de administración |
| `db` | 3306 | MySQL 8, base `pineatDB`, con healthcheck |

Las APIs usan la imagen `ggmartinez/laravel:php-82` y montan el código desde carpetas vecinas, así que los cambios se ven al instante. La base se inicializa con un dump SQL la primera vez y sus datos quedan guardados en el volumen `dbdata`.

## Cómo usarlo

1. Cloná todos los repos en la misma carpeta:

   ```
   pineat/
   ├── docker/
   ├── api-grupos/
   ├── api-posts/
   ├── api-usuarios/
   ├── backoffice/
   └── mysqldump.sql      ← copiá aquí pineatdb.sql del repo pineatDB
   ```

2. Revisá el archivo `.env`. Trae los datos de conexión a la base para desarrollo local (base `pineatDB`, host `db`). Si vas a usar el entorno fuera de tu máquina, cambiá la contraseña.

3. Levantá los servicios (el script `DockerBuild` hace estos mismos pasos):

   ```bash
   cd docker
   docker-compose build
   docker-compose up -d
   ```

4. Abrí el [frontend](https://github.com/garz-org/diseno-web) o entrá al backoffice en `http://localhost:8004/login`.

## Imagen de producción

El `Dockerfile` arma una imagen **PHP 8.2 + Apache** para desplegar una app Laravel:

- Extensiones `pdo_mysql` y `zip`, y `mod_rewrite` activado
- Composer y la instalación de dependencias
- `DocumentRoot` apuntando a `/public` y permisos para `storage` y `bootstrap/cache`

```bash
docker build -t pineat-web .
```

## Proyecto PinEat

[frontend](https://github.com/garz-org/diseno-web) · [api-usuarios](https://github.com/garz-org/api-usuarios) · [api-posts](https://github.com/garz-org/api-posts) · [api-grupos](https://github.com/garz-org/api-grupos) · [backoffice](https://github.com/garz-org/backoffice) · [pineatDB](https://github.com/garz-org/pineatDB) · [ansible](https://github.com/garz-org/ansible)

## Autores

Proyecto del grupo **GARZ**, 3.º BH de la Escuela Superior de Informática (ESI, UTU), Uruguay, 2024.

| Integrante | Rol | Trabajo principal |
|---|---|---|
| **Anna Mourelle** | Coordinadora (líder) | Infraestructura (Ansible, Docker), APIs, backoffice, frontend y base de datos |
| **Zoé Cardoso** | Sub-coordinadora | Frontend, organización del [tablero del proyecto](https://github.com/orgs/garz-org/projects/1/views/1) y plan de empresa (Formación Empresarial) |
| **Gonzalo Gaite** | Miembro | Base de datos y documentación de Análisis y Diseño de Aplicaciones |
