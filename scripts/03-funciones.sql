-- Se crea igual que un procedure, solo que la
-- palabra reservada es function

create or replace function test_dropcreate_function()

-- No regresa nada
returns void

-- En vez de SQL, vamos a utilizar el lenguaje de programación
language plpgsql

as $$ 

-- Donde empieza la función
BEGIN

	DROP TABLE IF EXISTS aaa;
	
	create table aaa(
		bbb char(5) constraint firstkey primary key,
		ccc char(5)
	);
	
	drop table if exists aaab;
	create table aaab(
		bbba char(5) primary key,
		ccca char (5)
	);

-- Donde termina la función
END

$$;


select test_dropcreate_function()
