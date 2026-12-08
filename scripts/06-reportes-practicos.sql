create or replace function movies_stats()
returns void
language plpgsql

as $$

-- Sirve para definir variables locales a la función
declare

    -- := es el operador de asignación
    --real es un tipo de dato que permite almacenar números
    -- con decimales

    total_rated_r real := 0.0;
    total_larger_than_100 real := 0.0;
    total_published_2006 real := 0.0;
    average_duration real := 0.0;
    average_rental_price real := 0.0;

begin

    total_rated_r := count (*) from peliculas where
    clasificacion = 'R';

    total_larger_than_100 := count (*) from peliculas where
    duracion > 100;

    total_published_2006 := count (*) from peliculas where
    anio_publicacion = 2006;

    average_duration := avg (duracion) from peliculas;

    average_rental_price := avg (precio_renta) from peliculas;

    -- Borrar los registros de la tabla de reportes prácticos
    truncate table peliculas_estadisticas;

    insert into peliculas_estadisticas (tipo_estadistica, total)
    values
    ('Total películas clasificadas R', total_rated_r),
    ('Total películas con duración mayor a 100 minutos', total_larger_than_100),
    ('Total películas publicadas en 2006', total_published_2006),
    ('Promedio de duración', average_duration),
    ('Promedio de precio de alquiler', average_rental_price); 

end
$$;

select movies_stats();

select * from peliculas_estadisticas;