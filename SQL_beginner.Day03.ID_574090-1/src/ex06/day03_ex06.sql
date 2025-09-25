SELECt menu1.pizza_name, pz1.name AS pizzeria_name1, pz2.name AS pizzeria_name2, menu1.price
FROM menu menu1
JOIN menu menu2 ON menu1.id > menu2.id
JOIN pizzeria pz1 ON pz1.id = menu1.pizzeria_id
JOIN pizzeria pz2 ON pz2.id = menu2.pizzeria_id
WHERE menu2.price = menu1.price
	AND menu1.pizza_name = menu2.pizza_name
ORDER BY menu1.pizza_name;