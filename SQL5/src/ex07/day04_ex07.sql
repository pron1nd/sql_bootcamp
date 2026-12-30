-- Новый визит Дмитрия 2022-01-08 в пиццерию с пиццей дешевле 800,
-- которой ещё нет в материализованном представлении.
INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
SELECT (SELECT MAX(id) FROM person_visits) + 1,
       (SELECT id FROM person WHERE name = 'Dmitriy'),
       pz.id,
       '2022-01-08'
FROM pizzeria AS pz
WHERE pz.name NOT IN (SELECT pizzeria_name FROM mv_dmitriy_visits_and_eats)
  AND pz.id IN (SELECT pizzeria_id FROM menu WHERE price < 800)
ORDER BY pz.name
LIMIT 1;

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;
