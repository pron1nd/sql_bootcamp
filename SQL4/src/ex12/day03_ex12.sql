-- Один INSERT ... SELECT, без оконных функций и литеральных id.
-- Новые id = текущий максимум + id клиента (уникальны, т.к. person.id уникален).
INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT (SELECT MAX(id) FROM person_order) + p.id,
       p.id,
       (SELECT id FROM menu WHERE pizza_name = 'greek pizza'),
       '2022-02-25'
FROM person AS p;
