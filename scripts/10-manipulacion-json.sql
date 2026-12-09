select

    min(
        cast(
            info -> 'items' ->> 'cantidad' as int
        )
    )
from ordenes;

select

    avg(
        cast(
            info -> 'items' ->> 'cantidad' as int
        )
    )
from ordenes;