-- Таблица nodes создаётся в ex00.
WITH RECURSIVE paths AS (
    SELECT point2 AS last_point,
           ARRAY[point1, point2] AS tour,
           cost AS total_cost
    FROM nodes
    WHERE point1 = 'a'
    UNION ALL
    SELECT n.point2,
           p.tour || n.point2,
           p.total_cost + n.cost
    FROM paths AS p
    JOIN nodes AS n ON n.point1 = p.last_point
    WHERE NOT n.point2 = ANY (p.tour)
),
tours AS (
    SELECT p.total_cost + n.cost AS total_cost,
           p.tour || n.point2 AS tour
    FROM paths AS p
    JOIN nodes AS n ON n.point1 = p.last_point AND n.point2 = 'a'
    WHERE cardinality(p.tour) = (SELECT COUNT(DISTINCT point1) FROM nodes)
)
SELECT total_cost,
       tour
FROM tours
WHERE total_cost = (SELECT MIN(total_cost) FROM tours)
   OR total_cost = (SELECT MAX(total_cost) FROM tours)
ORDER BY total_cost, tour;
