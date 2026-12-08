select titulo, max(precio_renta)
from peliculas
group by titulo;


select sum(precio_renta) as total_precio_renta
from peliculas;

select clasificacion, count(*) as total_peliculas
from peliculas
group by clasificacion;

select avg(duracion) as promedio_duracion
from peliculas;

select avg(precio_renta) as promedio_precio_renta
from peliculas;


select clasificacion, avg(precio_renta) as promedio_precio
from peliculas
group by clasificacion

-- Se organiza en orden descendente por promedio de precio
-- de renta
order by promedio_precio desc;