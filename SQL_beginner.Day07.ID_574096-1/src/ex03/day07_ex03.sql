WITH result as ((SELECt pz.name, COUNT(pz.name)
FROM person_order po
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
GROUP BY pz.name
ORDER BY COUNT DESC)
UNION ALL
(SELECT pz.name, COUNT(pz.name) AS count
FROM person_visits pv
JOIN pizzeria pz ON pz.id = pv.pizzeria_id
GROuP BY pz.name
ORDER BY COUNT DESC))

SELECT name, sum(count) as total_count
FROM RESULT
GROUP by name
ORDER by total_count DESC, name ASC;