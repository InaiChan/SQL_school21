SELECT order_date AS action_date,
 (select name AS person_name FROM person WHERE id = person_order.person_id)
FROM person_order
intersect
SELECT visit_date AS action_date,
 (SELECT name AS person_name FROM person WHERE id = person_visits.person_id)
FROM person_visits
order by action_date ASC, person_name DESC;
