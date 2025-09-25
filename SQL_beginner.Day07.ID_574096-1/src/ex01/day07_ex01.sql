SELECt per.name, COUNT(name) AS count_of_visits 
FROM person_visits pv
JOIN person per ON per.id = pv.person_id
GROUP BY per.name
ORDER BY count_of_visits DESC, per.name ASC
LIMIT 4;