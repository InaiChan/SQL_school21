SET enable_seqscan = OFF;

EXPLAIN ANALYZE SELECT m.pizza_name, pz.name AS pizzeria_name FROM pizzeria pz
JOIN menu m ON pz.id = m.pizzeria_id;