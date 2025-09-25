SELECT pizza_name, p.name AS pizzeria_name, price
FROM pizzeria p
LEFT JOIN menu ON p.id = pizzeria_id
WHERE pizza_name = 'mushroom pizza' OR pizza_name = 'pepperoni pizza'
ORDer BY pizza_name, p.name;