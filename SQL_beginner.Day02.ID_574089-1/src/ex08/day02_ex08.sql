SELECT per.name FROM person per
JOIN person_order po ON per.id = po.person_id
JOIN menu m ON m.id = po.menu_id
WHERE per.gender = 'male'
	AND per.address IN('Moscow', 'Samara')
    AND m.pizza_name IN('pepperoni pizza', 'mushroom pizza')
ORDER BY per.name DESC;