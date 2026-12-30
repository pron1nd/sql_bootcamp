WITH days AS (
    SELECT gs.day::date AS missing_date
    FROM generate_series('2022-01-01'::date, '2022-01-10'::date, INTERVAL '1 day') AS gs(day)
)
SELECT d.missing_date
FROM days AS d
LEFT JOIN person_visits AS pv
       ON pv.visit_date = d.missing_date
      AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.id IS NULL
ORDER BY d.missing_date;
