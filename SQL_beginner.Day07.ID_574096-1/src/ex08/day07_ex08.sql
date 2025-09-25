SELECT per.address, pz.name, COUNT(po.id) as count_of_orders
FROM person_order po
JOIN person per On per.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
GROUP BY per.address, pz.name
ORDER BY per.address, pz.name;