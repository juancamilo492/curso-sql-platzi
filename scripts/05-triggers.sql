create or replace function duplicate_records()

-- Devuelve un trigger

returns trigger

language plpgsql

as $$

begin 
	insert into aaab(bbba, ccca)
	
	-- Toma las variables de la acción ejecutada
	-- Por ejemplo, cuando se inserta una nueva tabla
	values (new.bbb, new.ccc);
	
	-- Devuelve el nuevo registro
	return new;
end

$$;

-- Agregar trigger a una tabla

create trigger aaa_changes
	before insert
	on aaa 
	for each row 
	execute procedure duplicate_records();


-- Prueba con insert

insert into aaa(bbb, ccc)
values ('abcde', 'efghi');