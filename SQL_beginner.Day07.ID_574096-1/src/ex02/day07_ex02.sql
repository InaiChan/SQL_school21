(SELECt pz.name, COUNT(pz.name) AS count, 'order' AS action_type
FROM person_order po
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
GROUP BY pz.name
ORDER BY COUNT DESC
LIMIT 3)
UNION
(SELECT pz.name, COUNT(pz.name) AS count, 'visit' AS action_type
FROM person_visits pv
JOIN pizzeria pz ON pz.id = pv.pizzeria_id
GROuP BY pz.name
ORDER BY COUNT DESC
LIMIT 3)
ORDER BY action_type ASC, count DESc;