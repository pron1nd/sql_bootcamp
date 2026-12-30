SELECT gs.day::date AS missing_date
FROM generate_series('2022-01-01'::date, '2022-01-10'::date, INTERVAL '1 day') AS gs(day)
LEFT JOIN person_visits AS pv
       ON pv.visit_date = gs.day::date
      AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.id IS NULL
ORDER BY missing_date;
