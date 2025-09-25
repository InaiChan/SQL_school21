CREATE TABLE cities(
	point1 VARCHAR NOT NULL,
	point2 VARCHAR NOT NULL,
	cost INTEGER NOT NULL);
    
INSERT INTO cities
VALUES
    ('A', 'B', 10),
    ('B', 'A', 10),
    ('A', 'C', 15),
    ('C', 'A', 15),
    ('A', 'D', 20),
    ('D', 'A', 20),
    ('B', 'D', 25),
    ('D', 'B', 25),
    ('B', 'C', 35),
    ('C', 'B', 35),
    ('C', 'D', 30),
    ('D', 'C', 30);

WITH RECURSIVE paths AS (
  SELECT point1 as path, point1, point2, cost
  FROM cities
  WHERE point1 = 'A'
  UNION
  SELECt CONCAT(paths.path, ',', cities.point1) as path,
  cities.point1, cities.point2, paths.cost + cities.cost
  from paths
  JOIN cities on paths.point2 = cities.point1
  WHERE path NOT LIKE CONCAT('%', cities.point1, '%')
), routes AS (
  SELECt cost as total_cost,
  CONCAT('{', path, ',', point2, '}') AS tour
  FROM paths
  WHERE LENGTH(path) = 7 and point2 = 'A')
SELECt * FROM routes
WHERE total_cost = (
  SELECT MIN(total_cost)
  FROM routes
)
ORDER BY total_cost, tour;