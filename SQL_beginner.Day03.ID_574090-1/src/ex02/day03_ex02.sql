SELECT m.pizza_name, m.price, pz.name AS pizzeria_name FROM menu m
JOIN pizzeria pz ON pz.id = m.pizzeria_id
WHERE NOT EXISTS (SELECT menu_id FROM person_order WHERE menu_id = m.id)
ORDER by pizza_name, price;