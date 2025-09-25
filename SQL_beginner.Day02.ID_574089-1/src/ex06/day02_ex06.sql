SELECT m.pizza_name, p.name AS pizzeria_name
FROM person_order po
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria p ON p.id = m.pizzeria_id
JOIN person per ON per.id = po.person_id
WHERE per.name in('Denis', 'Anna')
ORDER BY m.pizza_name ASC, pizzeria_name ASC;