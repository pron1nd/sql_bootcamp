# sql_bootcamp

SQL Bootcamp «Школы 21»: 6 проектов и 57 заданий на PostgreSQL. Пять учебных дней посвящены запросам, JOIN, изменению данных и представлениям. Финальный командный проект решает задачу коммивояжёра рекурсивным запросом.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-336791?logo=postgresql&logoColor=white)

## Что внутри

| Проект | Тема | Заданий | Что применялось |
|---|---|---|---|
| [SQL1](SQL1/src) (Day 00) | Выборки, условия, подзапросы | 10 | `WHERE`, `BETWEEN`, подзапросы в `FROM` и `SELECT`, фильтрация по датам, конкатенация строк |
| [SQL2](SQL2/src) (Day 01) | Операции над множествами и JOIN | 11 | `UNION`, `INTERSECT`, `EXCEPT`, `DISTINCT`, декартово произведение, `NATURAL JOIN`, сортировка по нескольким столбцам |
| [SQL3](SQL3/src) (Day 02) | Углублённо JOIN | 11 | `LEFT` / `FULL JOIN`, CTE (`WITH`), `generate_series`, `COALESCE`, поиск пропущенных дат, self-join |
| [SQL4](SQL4/src) (Day 03) | JOIN и изменение данных (DML) | 14 | `INSERT`, `UPDATE`, `DELETE`, вставка через `INSERT ... SELECT`, `ROW_NUMBER() OVER` для генерации id |
| [SQL5](SQL5/src) (Day 04) | Представления | 9 | `CREATE VIEW`, `MATERIALIZED VIEW`, `REFRESH MATERIALIZED VIEW`, `DROP`, симметрическая разность множеств |
| [SQL6](SQL6/src) (Team 00) | Задача коммивояжёра, командный проект | 2 | `CREATE TABLE` с составным `PRIMARY KEY`, `WITH RECURSIVE`, массивы PostgreSQL (`ARRAY`, `= ANY`, `cardinality`) |

## Модель данных (SQL1–SQL5)

| Таблица | Что хранит | Поля |
|---|---|---|
| `pizzeria` | пиццерии | `id`, `name`, `rating` |
| `person` | клиенты | `id`, `name`, `age`, `gender`, `address` |
| `menu` | меню и цены | `id`, `pizzeria_id`, `pizza_name`, `price` |
| `person_visits` | посещения | `id`, `person_id`, `pizzeria_id`, `visit_date` |
| `person_order` | заказы | `id`, `person_id`, `menu_id`, `order_date` |

## Задача коммивояжёра (SQL6)

Граф из 4 городов хранится в таблице `nodes` (`point1`, `point2`, `cost`). Рекурсивный CTE строит все маршруты из города `a`, которые не заходят в один город дважды, и замыкает их обратно в `a`. Из этих маршрутов запрос выбирает:

- `ex00` — самые дешёвые маршруты;
- `ex01` — самые дешёвые и самые дорогие маршруты.

```sql
WITH RECURSIVE paths AS (
    SELECT point2 AS last_point, ARRAY[point1, point2] AS tour, cost AS total_cost
    FROM nodes
    WHERE point1 = 'a'
    UNION ALL
    SELECT n.point2, p.tour || n.point2, p.total_cost + n.cost
    FROM paths AS p
    JOIN nodes AS n ON n.point1 = p.last_point
    WHERE NOT n.point2 = ANY (p.tour)
)
...
```

## Как запустить

Нужны PostgreSQL и отдельная база.

1. Для SQL1–SQL5 загрузите учебную модель данных (`model.sql` из материалов задания).
2. Выполните нужный скрипт:

```bash
psql -U postgres -d <имя_базы> -f SQL3/src/ex00/day02_ex00.sql
```

SQL6 создаёт свою таблицу `nodes`, поэтому сначала запустите `ex00`, потом `ex01`.

## Структура

```
SQL1/src/ex00..ex09/day00_exNN.sql
SQL2/src/ex00..ex10/day01_exNN.sql
SQL3/src/ex00..ex10/day02_exNN.sql
SQL4/src/ex00..ex13/day03_exNN.sql
SQL5/src/ex00..ex08/day04_exNN.sql
SQL6/src/ex00..ex01/team00_exNN.sql
```

Проекты выполнены в рамках обучения в «Школе 21» (образовательный проект Сбера для разработчиков).
