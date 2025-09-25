(SELECt pz.name AS pizzeria_name FROM pizzeria pz
	JOIN person_visits pv ON pv.pizzeria_id = pz.id
	JOIN person per ON per.id = pv.person_id
WHERE per.gender = 'male'
EXCEPT ALL
SELECt pz.name AS pizzeria_name FROM pizzeria pz
	JOIN person_visits pv ON pv.pizzeria_id = pz.id
	JOIN person per ON per.id = pv.person_id
WHERE per.gender = 'female')
UNION ALL
(SELECt pz.name AS pizzeria_name FROM pizzeria pz
	JOIN person_visits pv ON pv.pizzeria_id = pz.id
	JOIN person per ON per.id = pv.person_id
WHERE per.gender = 'female'
EXCEPT ALL
SELECt pz.name AS pizzeria_name FROM pizzeria pz
	JOIN person_visits pv ON pv.pizzeria_id = pz.id
	JOIN person per ON per.id = pv.person_id
WHERE per.gender = 'male')
ORDER BY pizzeria_name;