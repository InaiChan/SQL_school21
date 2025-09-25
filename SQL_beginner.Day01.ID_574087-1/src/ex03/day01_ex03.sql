SELECT order_date AS action_date, person_id FROM person_order
intersect
SELECT visit_date AS action_date, person_id FROM person_visits
order by action_date ASC, person_id DESC;
