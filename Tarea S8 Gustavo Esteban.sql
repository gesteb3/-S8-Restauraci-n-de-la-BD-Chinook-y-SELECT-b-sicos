select name, artist_id from artist; --(Seleccionar todas las columnas de una tabla)

select city, state from customer; --(Seleccionar solo algunas columnas de una tabla)

SELECT name from genre union all select name from track; --(Seleccionar registros de diferentes tablas sin filtros)

select * from track limit 5; --(Usar LIMIT para mostrar solo algunos resultados)

Select * from album; --(Seleccionar todas las filas de una tabla utilizando *)
