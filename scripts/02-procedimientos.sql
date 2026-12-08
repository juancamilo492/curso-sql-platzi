-- Cada vez que se ejecuta, se crea o se reemplaza la procedure

create or replace procedure test_dropcreate_procedure()

-- Se escriben con SQL, con PLGP
language sql

-- Acá va el código de la procedure
as $$

	-- Eliminar una tabla si existe
		
	drop table if exists aaa;
	
	-- Se crea la tabla de ejemplo con un parámetro y un constraint
	create table aaa (bbb char(5) constraint firstkey primary key);
	
	
$$;

call test_dropcreate_procedure();