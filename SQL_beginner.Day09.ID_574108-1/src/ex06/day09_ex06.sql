CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(pperson varchar DEFAULT 'Dmitriy', pprice integer DEFAULT '500', pdate date DEFAULT '2022-01-08')
	RETURNS TABLE(
		pizzeria_name varchar
	) AS $fnc_person_visits_and_eats_on_date$
BEGIN
	RETURN QUERY
	SELECT DISTINCT pz.name AS pizzeria_name FROM pizzeria pz
	JOIN menu m ON m.pizzeria_id = pz.id
	JOIN person_order po ON po.menu_id = m.id
	JOIN person per ON per.id = po.person_id
	WHERE per.name = pperson AND m.price < pprice AND po.order_date = pdate;
END;
$fnc_person_visits_and_eats_on_date$
LANGUAGE plpgsql;

select *
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *
from fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');