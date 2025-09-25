SELECT * FROM tours
WHERE total_cost = (
  SELECT MIN(total_cost)
  from tours
)
UNION ALL
SELECT * FROM tours
WHERE total_cost = (
  SELECT max(total_cost)
  from tours
)
ORDEr BY total_cost, tour;