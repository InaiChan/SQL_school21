SELECT name FROM v_persons_female
UNION ALL
SELECT NAME FROM v_persons_male
order by name;