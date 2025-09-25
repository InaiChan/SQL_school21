SELECt m.pizza_name AS pizza_name, 
	m.price, 
    pz.name AS pizzeria_name, 
    pv.visit_date
FROM person_visits pv
JOIN menu m ON m.pizzeria_id = pv.pizzeria_id
JOIN pizzeria pz ON pz.id = pv.pizzeria_id
JOIN person per ON per.id = pv.person_id
WHERE per.name = 'Kate' AND m.price BETWEEN 800 AND 1000
ORDER BY 1, 2, 3;