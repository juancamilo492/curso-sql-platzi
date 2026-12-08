\# Curso de PostgreSQL aplicado a Ciencia de Datos



Consultas y ejercicios del curso de Platzi sobre la base de datos de ejemplo `platzimovies`

(películas, clientes, rentas y pagos).



\## Contenido



| Archivo | Tema |

|---|---|

| `scripts/01-consultas-basicas.sql` | SELECT, WHERE, GROUP BY, ORDER BY |

| `scripts/02-procedimientos.sql` | Procedimientos almacenados |

| `scripts/03-funciones.sql` | Funciones en PL/pgSQL |

| `scripts/04-funcion-conteo.sql` | Función que cuenta películas |

| `scripts/05-triggers.sql` | Funciones de trigger y triggers |



\## Entorno



PostgreSQL 18 en Docker y DBeaver como cliente SQL.



```bash

docker run --name pg-platzi -e POSTGRES\_PASSWORD=postgres -p 5432:5432 \\

&#x20; -v pg-platzi-data:/var/lib/postgresql -d postgres:18

docker exec pg-platzi createdb -U postgres platzimovies

docker cp platzimovies.tar pg-platzi:/tmp/platzimovies.tar

docker exec pg-platzi pg\_restore -U postgres -d platzimovies --no-owner --no-privileges /tmp/platzimovies.tar

```



El backup `platzimovies.tar` es material del curso y no se incluye en este repositorio.

