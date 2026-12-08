select max(ultima_actualizacion) as fecha_ultima_actualizacion, 
	clasificacion,
	COUNT(*) as cantidad_peliculas
from peliculas
where duracion_renta > 3
group by clasificacion, ultima_actualizacion
order by fecha_ultima_actualizacion