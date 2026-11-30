# Observatorio Comunitario 

Sistema web desarrollado en **Laravel 13** (PHP 8.4) para la gestión operativa, seguimiento de casos y administración de catálogos del centro comunitario.

El entorno de desarrollo y pruebas está completamente contenerizado mediante **Docker Compose** (Nginx, PHP-FPM 8.4, MariaDB y phpMyAdmin), por lo que no es necesario instalar PHP, Composer ni bases de datos directamente en la computadora.

## 1. Requisitos previos

* [Git](https://git-scm.com/)
* [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows / macOS) o Docker Engine + Docker Compose (Linux / WSL2).

## 2. Instalación inicial (Entorno local)

Sigue estos pasos la primera vez que clones el proyecto en tu máquina:

### Paso 1: Clonar el repositorio

```bash
git clone [https://github.com/LeoGonYama39/observatorio-comunitario.git](https://github.com/LeoGonYama39/Observatorio-comunitario.git)
cd observatorio-comunitario
```

### Paso 2: Configurar variables de entorno

Crea tu archivo `.env` local a partir de la plantilla (este archivo es privado y está ignorado por Git):

```bash
cp .env.example .env
```

### Paso 3: Construir y levantar los contenedores

```bash
docker compose up -d --build
```

*(La primera vez tardará un par de minutos mientras descarga las imágenes y compila PHP 8.4).*

### Paso 4: Instalar dependencias de PHP y generar llave de aplicación

Ejecuta Composer y Artisan **dentro** del contenedor `app`:

```bash
docker compose exec app composer install
docker compose exec app php artisan key:generate
```

### Paso 5: Asignar permisos de escritura

Asegura que el servidor web pueda escribir logs, sesiones y caché:

```bash
docker compose exec app chown -R www-data:www-data storage bootstrap/cache
docker compose exec app chmod -R 775 storage bootstrap/cache
```

### Paso 6: Inicializar la base de datos

Importa la estructura y los datos de prueba iniciales directamente en MariaDB ejecutando:

```bash
docker compose exec -T db mariadb -u root -p123 centro_comunitario < database/seeders/datos_prueba.sql
```

*(Nota: Si en algún momento necesitas levantar la estructura completamente vacía desde cero, puedes usar `docker compose exec app php artisan migrate`).*

### Paso 7: Verificar acceso

* **Aplicación Laravel:** `http://localhost:8000`
* **phpMyAdmin:** `http://localhost:8081`

## 3. Comandos de uso diario

Todos los comandos de PHP, Composer o Artisan deben ejecutarse anteponiendo `docker compose exec app`:

| Acción | Comando |
| :--- | :--- |
| Encender el entorno | `docker compose up -d` |
| Apagar el entorno | `docker compose down` |
| Ejecutar migraciones nuevas | `docker compose exec app php artisan migrate` |
| Crear un controlador o migración | `docker compose exec app php artisan make:migration nombre` |
| Limpiar caché de Laravel | `docker compose exec app php artisan optimize:clear` |
| Instalar un paquete de Composer | `docker compose exec app composer require paquete/nombre` |
| Ver logs en tiempo real | `docker compose logs -f app` |


## Notas para despliegue en servidor remoto (Staging / Producción)

Al levantar este mismo repositorio en un servidor Ubuntu público:

1. Editar el `.env` del servidor **antes** de ejecutar `docker compose up -d --build`:
   * Cambiar `APP_ENV=staging` (o `production`) y `APP_DEBUG=false`.
   * Actualiza `APP_URL=http://IP_O_DOMINIO` y `APP_PORT=80`.
   * Reemplaza `DB_PASSWORD` y `DB_ROOT_PASSWORD` por contraseñas seguras **sin `$`**.
2. Al importar `datos_prueba.sql` en el servidor, sustituir `123` en el comando del Paso 6 por la contraseña definida en `DB_ROOT_PASSWORD`.
3. phpMyAdmin está configurado en `127.0.0.1:8081` para no quedar expuesto al público. Para administrarlo de forma segura desde tu computadora, abre un túnel SSH:

   ```bash
   ssh -L 8081:localhost:8081 usuario@IP_DEL_SERVIDOR
   ```

   Y abre `http://localhost:8081` en tu navegador local.
