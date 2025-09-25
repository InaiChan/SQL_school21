SELECT name, rating FROm pizzeria
	LEFT JOIN person_visits ON pizzeria.id = person_visits.pizzeria_id
WHERE person_visits.pizzeria_id is NULL;