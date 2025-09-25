SELECT 
	per.address,
    ROUND((MAX(per.age::numeric) - (MIN(per.age) / max(per.age::numeric))), 2) as formula,
    ROUND(AVG(per.age), 2) as average,
    ROUND((MAX(per.age::numeric) - (MIN(per.age) / max(per.age::numeric))), 2) > ROUND(AVG(per.age), 2) AS comparison
FROM person per
GROUP BY per.address
ORDER BY per.address;