CREATE TABLE nodes (
    point1 VARCHAR NOT NULL,
    point2 VARCHAR NOT NULL,
    cost   INTEGER NOT NULL,
    PRIMARY KEY (point1, point2)
);

-- Стоимость одинакова в обе стороны, поэтому каждое ребро записано дважды.
INSERT INTO nodes (point1, point2, cost)
VALUES ('a', 'b', 10), ('b', 'a', 10),
       ('a', 'c', 15), ('c', 'a', 15),
       ('a', 'd', 20), ('d', 'a', 20),
       ('b', 'c', 35), ('c', 'b', 35),
       ('b', 'd', 25), ('d', 'b', 25),
       ('c', 'd', 30), ('d', 'c', 30);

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
    -- Только пути через все города, с возвратом в 'a'.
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
ORDER BY total_cost, tour;
