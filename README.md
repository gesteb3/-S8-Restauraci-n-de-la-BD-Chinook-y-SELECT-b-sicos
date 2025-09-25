# Restauración y Consultas en PostgreSQL con Docker

## 1. Crear el contenedor
```bash
docker run --name postgres-dbs8 -e POSTGRES_PASSWORD=yourpassword -p 5432:5432 -d postgres
```

## 2. Copiar el backup al contenedor
```bash
docker cp "C:\Users\gusta\Downloads\backup.sql" postgres-dbs8:/Chinook.sql
```

## 3. Entrar al contenedor
```bash
docker exec -it postgres-dbs8 bash
```

## 4. Crear la base de datos desde el contenedor
```bash
psql -U postgres -c "CREATE DATABASE chinook;"
```

## 5. Restaurar la base de datos desde el contenedor
```bash
psql -U postgres -d chinook -f /Chinook.sql
```

## 6. Verificar las tablas
```bash
psql -U postgres -d chinook
\dt
```
✅ Aquí se listan todas las tablas restauradas de la base de datos **Chinook**.

---

## 7. Realizar consultas (SELECT)

### a) Seleccionar todas las columnas de una tabla
```sql
SELECT name, artist_id FROM artist;
```
**Resultado esperado (ejemplo):**
| name       | artist_id |
|------------|-----------|
| AC/DC      | 1         |
| Accept     | 2         |
| Aerosmith  | 3         |

---

### b) Seleccionar solo algunas columnas de una tabla
```sql
SELECT city, state FROM customer;
```
**Resultado esperado (ejemplo):**
| city         | state |
|--------------|-------|
| São Paulo    | SP    |
| Edmonton     | AB    |
| Mountain View| CA    |

---

### c) Seleccionar registros de diferentes tablas sin filtros (UNION ALL)
```sql
SELECT name FROM genre 
UNION ALL 
SELECT name FROM track;
```
**Resultado esperado (ejemplo):**
- Nombres de géneros (Rock, Jazz, etc.)
- Seguidos por nombres de canciones (For Those About To Rock, Balls to the Wall, etc.)

---

### d) Usar LIMIT para mostrar solo algunos resultados
```sql
SELECT * FROM track LIMIT 5;
```
**Resultado esperado (ejemplo, primeras 5 filas):**
| track_id | name                         | album_id | media_type_id | genre_id | composer         | milliseconds | bytes   | unit_price |
|----------|-------------------------------|----------|---------------|----------|------------------|--------------|---------|------------|
| 1        | For Those About To Rock (We Salute You) | 1 | 1 | 1 | Angus Young... | 343719 | 11170334 | 0.99 |
| 2        | Balls to the Wall             | 2        | 2             | 1        | UDO Dirkschneider | 342562 | 5510424  | 0.99 |

---

### e) Seleccionar todas las filas de una tabla utilizando `*`
```sql
SELECT * FROM album;
```
**Resultado esperado (ejemplo):**
| album_id | title                           | artist_id |
|----------|---------------------------------|-----------|
| 1        | For Those About To Rock We Salute You | 1 |
| 2        | Balls to the Wall               | 2 |
| 3        | Restless and Wild               | 2 |
