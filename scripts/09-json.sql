drop table if exists ordenes;

create table ordenes (
    ID serial not null primary key,
    info json not null
);

insert into ordenes (info) values
('{"cliente": "Juan", "items": {"producto": "Biberón", "cantidad": 2, "precio": 10.5}}'),
('{"cliente": "Pedro", "items": {"producto": "Chupete", "cantidad": 1, "precio": 5.0}}'),
('{"cliente": "Maria", "items": {"producto": "Pañales", "cantidad": 3, "precio": 20.0}}');

select
    info -> 'cliente' as cliente
from ordenes;

select
    info ->> 'cliente' as cliente,
    info -> 'items' ->> 'producto' as producto,
    info -> 'items' ->> 'cantidad' as cantidad,
    info -> 'items' ->> 'precio' as precio
from ordenes
where info -> 'items' ->> 'producto' = 'Biberón';