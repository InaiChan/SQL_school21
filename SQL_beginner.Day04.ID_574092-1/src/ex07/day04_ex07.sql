INSERT INTO person_visits(id, person_id, pizzeria_id, visit_date)
VALUES(
	(SELECT max(id) FROM person_visits pv) + 1,
    (select per.id FROM person per WHERE per.name = 'Dmitriy'),
    (SELECt pz.id FROM pizzeria pz
     JOIN menu m ON pz.id = m.pizzeria_id
     WHERE pz.name != 'Papa Johns' AND m.price < 800 LIMIT 1),
    '2022-01-08'
);

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;