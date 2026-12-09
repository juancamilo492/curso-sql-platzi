with recursive tabla_recursiva(n) as(
    values(1)
    union all
    select n + 1
    from tabla_recursiva
    where n < 100
) select sum(n) from tabla_recursiva;