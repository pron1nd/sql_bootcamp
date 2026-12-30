INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT (SELECT MAX(id) FROM person_order) + ROW_NUMBER() OVER (ORDER BY p.id),
       p.id,
       (SELECT MAX(m.id)
        FROM menu AS m
        JOIN pizzeria AS pz ON pz.id = m.pizzeria_id
        WHERE m.pizza_name = 'sicilian pizza'
          AND pz.name = 'Dominos'),
       '2022-02-24'
FROM person AS p
WHERE p.name = 'Denis' OR p.name = 'Irina';
