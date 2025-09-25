SELECt DISTINCT generated_date AS missing_date
FROM v_generated_dates
LEFT JOIN person_visits pv ON pv.visit_date = v_generated_dates.generated_date
WHERE pv.visit_date IS NULL
ORDER BY missing_date;