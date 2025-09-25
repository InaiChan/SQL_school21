SELECT per.name, count(*) as count_of_visits
FROM person_visits pv
join person per ON per.id = pv.person_id
GROUP BY per.name
HAVING count(*) > 3;