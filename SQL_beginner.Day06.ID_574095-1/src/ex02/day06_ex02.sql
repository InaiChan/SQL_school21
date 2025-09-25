SELECT 
	per.name,
    m.pizza_name,
    m.price,
    ROUND(m.price - ((m.price * pd.discount) / 100)) as discount_price,
    pz.name AS pizzeria_name
FROM menu m
JOIN person_order po ON po.menu_id = m.id
JOIN person per ON per.id = po.person_id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
JOIN person_discounts pd ON pd.person_id = per.id ANd pd.pizzeria_id = pz.id
ORDER by per.name, m.pizza_name;