-- Ejercicio 1: Top 10 Películas Más Rentadas: Consulta SQL Paso a Paso

select 
     peliculas.pelicula_id as id,
     peliculas.titulo,
     count(*) as numero_rentas,
     row_number() over( order by count(*) desc
     ) as lugar
from rentas 
inner join inventarios on rentas.inventario_id = inventarios.inventario_id 
inner join peliculas on inventarios.pelicula_id = peliculas.pelicula_id
group by peliculas.pelicula_id
order by numero_rentas desc
limit 10;


-- Ejercicio 2: Cambio de precios

SELECT peliculas.pelicula_id, tipos_cambio.tipo_cambio_id,

tipos_cambio.cambio_usd * peliculas.precio_renta AS precio_mxn

FROM peliculas,

tipos_cambio

WHERE tipos_cambio.codigo = 'MXN';

CREATE TRIGGER trigger_update_tipos_cambio

AFTER INSERT OR UPDATE

ON public.peliculas

FOR EACH ROW

EXECUTE PROCEDURE public.precio_peliculas_tipo_cambio();

SELECT * FROM public.peliculas WHERE pelicula_id =1;

UPDATE public.peliculas

SET precio_renta = 9.00

WHERE pelicula_id =1;

SELECT * FROM public.precio_peliculas_tipo_cambio
ORDER BY ultima_actualizacion DESC;