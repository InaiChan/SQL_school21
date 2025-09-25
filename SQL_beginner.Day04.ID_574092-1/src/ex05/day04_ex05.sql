CREATE or replace VIEW v_price_with_discount AS
SELECt
	per.name,
    m.pizza_name,
    m.price,
    CASt(m.price - m.price * 0.1 AS INTEGER) AS discount_price
FROM person per
JOIN person_order po ON po.person_id = per.id
JOIn menu m ON m.id = po.menu_id
ORDER BY per.name, m.pizza_name;