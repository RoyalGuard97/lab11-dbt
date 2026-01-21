Guía rápida para ejecutar el Laboratorio 13 (entorno a prueba de fallas)
=================================================

Requisitos en la VM Linux:

- Docker y `docker compose` instalados y funcionando.
- Conexión a Internet para descargar imágenes y paquetes (la primera vez).

Pasos rápidos:

1. Levantar solo la base de datos (detén y arranca si fuera necesario):

```bash
cd /ruta/al/proyecto/lab13
docker compose up -d postgres_db
docker compose ps
```

2. Construir la imagen dbt (instala dependencias en la imagen):

```bash
docker compose build dbt
```

3. (Opcional) Cargar datos de ejemplo en la base de datos. Puedes usar `psql` o cualquier cliente para crear las tablas `raw_customers` y `raw_sales` dentro de la base de datos `frutifresh`.

Ejemplo mínimo para agregar filas de prueba (desde tu host):

```bash
docker exec -i $(docker ps -q -f name=postgres_db) psql -U dbt_user -d frutifresh <<'SQL'
CREATE TABLE IF NOT EXISTS public.raw_customers (id int primary key, status text);
INSERT INTO public.raw_customers (id, status) VALUES (1,'activo'), (2,'inactivo') ON CONFLICT DO NOTHING;

CREATE TABLE IF NOT EXISTS public.raw_sales (id int primary key, customer_id int, amount numeric);
INSERT INTO public.raw_sales (id, customer_id, amount) VALUES (10,1,100.0), (11,2,50.0) ON CONFLICT DO NOTHING;
SQL
```

4. Instalar dependencias de dbt (paquetes) y generar artefactos:

```bash
docker compose run --rm dbt dbt deps --profiles-dir .
docker compose run --rm dbt dbt seed --profiles-dir .
docker compose run --rm dbt dbt docs generate --profiles-dir .
```

5. Servir la documentación localmente (expondrá el puerto 8080 en la VM):

```bash
docker compose run --rm -p 8080:8080 dbt dbt docs serve --profiles-dir .
```

Abre `http://localhost:8080` en un navegador (o reemplaza `localhost` por la IP de la VM si accedes desde otra máquina).

Notas de tolerancia a fallos y robustez:

- El servicio `postgres_db` en `docker-compose.yml` tiene `restart: always` y un `healthcheck` para esperar hasta que esté listo.
- El servicio `dbt` se construye con dependencias instaladas y se monta el proyecto. Los comandos `docker compose run --rm dbt ...` son ad-hoc y reproducibles.
- Si el contenedor `dbt` necesita reconstruirse (por cambios en `requirements.txt`), ejecutar `docker compose build dbt` y volver a correr los pasos.

Si deseas que genere un ZIP del proyecto o que pruebe los comandos desde aquí, dime y lo preparo.
