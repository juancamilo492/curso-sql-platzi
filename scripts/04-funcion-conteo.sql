create or replace function count_total_movies()

--Devuelve un número entero
returns int
language plpgsql

as $$

begin
	return count (*) from peliculas;
end

$$;

select count_total_movies();


