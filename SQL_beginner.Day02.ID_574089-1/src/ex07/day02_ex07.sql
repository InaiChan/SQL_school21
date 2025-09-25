SELECT pz.name as pizzeria_name
FROM person_visits pv
JOIN person per On per.id = pv.person_id
JOIN menu m ON m.pizzeria_id = pv.pizzeria_id
JOIN pizzeria pz ON pz.id = pv.pizzeria_id
WHERE per.name = 'Dmitriy' AND pv.visit_date = '2022-01-08' AND m.price < 800;