SELECT m.pizza_name,
       m.price,
       pz.name AS pizzeria_name
FROM menu AS m
JOIN pizzeria AS pz ON pz.id = m.pizzeria_id
WHERE m.id IN (
    SELECT m2.id AS menu_id
    FROM menu AS m2
    WHERE NOT EXISTS (
        SELECT 1
        FROM person_order AS po
        WHERE po.menu_id = m2.id
    )
)
ORDER BY m.pizza_name, m.price;
