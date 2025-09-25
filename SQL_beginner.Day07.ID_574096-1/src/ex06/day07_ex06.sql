SELECT DISTINCT
	pz.name,
    count(*) as count_of_orders,
	ROUND(AVG(m.price), 2) as average_price,
    max(m.price) AS max_price,
    MIN(m.price) AS min_price
FROM menu m
JOIN pizzeria pz ON pz.id = m.pizzeria_id
JOIN person_order po ON po.menu_id = m.id
GROUP BY pz.name
ORDER BY pz.name;