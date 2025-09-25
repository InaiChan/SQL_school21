SELECt per.name FROM person per
JOIN person_order po ON po.person_id = per.id
JOIN menu m ON m.id = po.menu_id
WHERe m.pizza_name IN ('pepperoni pizza', 'cheese pizza')
	AND per.gender = 'female'
GROUP By per.name
HAVING count(m.pizza_name) = 2;