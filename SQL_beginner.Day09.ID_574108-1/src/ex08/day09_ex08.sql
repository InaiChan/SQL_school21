CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE(value INTEGER) AS $fibonacci$
	WITH RECURSIVE fib AS (SELECT 0 AS a, 1 AS b
						  UNION ALL
						  SELECT fib.b AS a, fib.b + fib.a AS b
						  FROM fib
						  WHERE b < pstop)
SELECT a
FROM fib;
$fibonacci$ LANGUAGE SQL;


select * from fnc_fibonacci(100);
select * from fnc_fibonacci();