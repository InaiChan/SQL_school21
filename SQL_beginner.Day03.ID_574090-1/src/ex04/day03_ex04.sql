(SELECT pz.name AS pizzeria_name FROM pizzeria pz
    JOIN menu m ON m.pizzeria_id = pz.id
    JOIN person_order po ON po.menu_id = m.id
    JOIN person per ON per.id = po.person_id
 WHERE per.gender = 'female'
 EXCEPT
 SELECT pz.name AS pizzeria_name FROM pizzeria pz
    JOIN menu m ON m.pizzeria_id = pz.id
    JOIN person_order po ON po.menu_id = m.id
    JOIN person per ON per.id = po.person_id
 WHERE per.gender = 'male')
UNION
(SELECT pz.name AS pizzeria_name FROM pizzeria pz
	 JOIN menu m ON m.pizzeria_id = pz.id
	 JOIN person_order po ON po.menu_id = m.id
	 JOIN person per ON per.id = po.person_id
 WHERE per.gender = 'male'
 EXCEPT
 SELECT pz.name AS pizzeria_name FROM pizzeria pz
 	 JOIN menu m ON m.pizzeria_id = pz.id
	 JOIN person_order po ON po.menu_id = m.id
	 JOIN person per ON per.id = po.person_id
 WHERE per.gender = 'female')
order BY pizzeria_name;