SELECT DISTINCT per.name FROM person per
JOIN person_order po ON po.person_id = per.id
ORDER BY per.name;