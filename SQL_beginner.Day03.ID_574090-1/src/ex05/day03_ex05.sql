SELECt pz.name AS pizzeria_name FROM pizzeria pz
JOIN person_visits pv ON pv.pizzeria_id = pz.id
JOIN person per ON per.id = pv.person_id
WHERE per.name = 'Andrey'

EXCEPT

SELECt pz.name AS pizzeria_name FROM pizzeria pz
JOIN menu m ON m.pizzeria_id = pz.id
JOIN person_order po ON po.menu_id = m.id
JOIN person per ON per.id = po.person_id
WHERE per.name = 'Andrey'

order by pizzeria_name