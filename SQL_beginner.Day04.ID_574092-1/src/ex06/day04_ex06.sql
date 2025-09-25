CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT pz.name AS pizzeria_name FROM menu m
JOIN person_visits pv ON pv.pizzeria_id = m.pizzeria_id
JOIN person per ON per.id = pv.person_id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
WHERE per.name = 'Dmitriy' 
	AND pv.visit_date = '2022-01-08' 
	AND M.price < 800
ORDER BY pizzeria_name;