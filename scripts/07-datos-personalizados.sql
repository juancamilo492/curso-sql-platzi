-- Crear un tipo de dato

-- Enum es una lista de valores posibles para un campo 
--de una tabla
create type humor as enum ('triste', 'normal', 'feliz');


create table persona_prueba(
    nombre text,
    humor_actual humor
);

insert into persona_prueba (nombre, humor_actual) 
values
('Juan', 'triste'),
('Pedro', 'normal'),
('Maria', 'feliz'); 