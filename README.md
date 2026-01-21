# lab11-dbt — FrutiFresh dbt project

Contenido mínimo para subir al repositorio y ejecutar el laboratorio:

- `dbt_project.yml` (configuración del proyecto)
- `docker-compose.yml` (servicios: postgres, dbt)
- `models/` (modelos SQL y `schema.yml`)
- `.gitignore` (excluye artefactos locales y `profiles.yml`)

No subir `profiles.yml` al repositorio. Manténlo local en la máquina de cada desarrollador o monta en el contenedor.

Instrucciones rápidas para ejecutar en Linux (desde la raíz `lab11-dbt`):

```bash
# 1) Levantar solo Postgres
docker compose up -d postgres_db

# 2) Verificar perfil y conexión
docker compose run --rm dbt dbt debug --profiles-dir .

# 3) Generar documentación
docker compose run --rm dbt dbt docs generate --profiles-dir .

# 4) Servir documentación (mantén la terminal abierta)
docker compose run --rm -p 8080:8080 dbt dbt docs serve --profiles-dir .
# Abrir http://localhost:8080
```

Si Docker corre dentro de una VM, usa la IP de la VM en lugar de `localhost`.
# lab11-dbt
# lab11-dbt
