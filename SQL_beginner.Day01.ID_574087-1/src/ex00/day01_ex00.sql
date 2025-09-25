SELECT id as object_id, name as object_name
from person
UNION ALL
SELECT id as object_id, pizza_name as object_name
from menu
ORDER BY object_id ASC, object_name ASC;