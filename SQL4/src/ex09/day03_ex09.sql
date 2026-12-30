INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
SELECT (SELECT MAX(id) FROM person_visits) + ROW_NUMBER() OVER (ORDER BY p.id),
       p.id,
       (SELECT id FROM pizzeria WHERE name = 'Dominos'),
       '2022-02-24'
FROM person AS p
WHERE p.name = 'Denis' OR p.name = 'Irina';
