DROP FUNCTION fnc_persons_male;
DROP FUNCTION fnc_persons_female;

CREATE OR REPLACE FUNCTION fnc_persons(pgender varchar DEFAULT 'female')
RETURNS TABLE(
	id bigint,
	name varchar,
	age integer,
	gender varchar,
	address varchar) AS $fnc_persons$
SELECT *
FROM person
WHERE gender = pgender;
$fnc_persons$ LANGUAGE SQL;

SELECT *
FROM fnc_persons(pgender := 'male');

SELECT *
FROM fnc_persons();