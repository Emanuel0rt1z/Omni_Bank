WITH RECURSIVE Catalogo AS (
SELECT unit_id, unit_name, parent_unit_id, 0 AS Profundidad,
unit_name::text AS ruta
FROM core.review_units WHERE parent_unit_id IS NULL
UNION ALL
SELECT u.unit_id, u.unit_name, u.parent_unit_id, ch.Profundidad
+ 1, (ch.ruta || '->' || u.unit_name)::text
FROM core.review_units u JOIN Catalogo ch ON
u.parent_unit_id = ch.unit_id
)
CYCLE unit_id SET is_cycle USING historial
SELECT 'Catalogo real' AS Conjunto_datos,
COUNT(*) AS Visited_rows, MAX(Profundidad) AS Max_Profundidad,
COUNT(*) FILTER (WHERE is_cycle) AS Ciclo
FROM Catalogo;

WHIT RECURSIVE simple (origin, destination) AS (
VALUES (1,2), (2,3), (3,1), (1,4)
),
route_test (node, Profundidad) AS (SELECT 1 AS node,
0 AS Profundidad
UNION ALL
SELECT e.destination, rt.Profundidad
FROM simple e JOIN route_test rt ON e.origin =
rt.node )
CYCLE node SET is_cycle USING ruta
SELECT 'Muestra aislada (VALUES)' AS Conjunto_datos,
COUNT(*) AS Visited_rows, MAX(Profundidad) AS Max_Profundidad,
COUNT(*) FILTER (WHERE is_cycle) AS Ciclo
FROM route_test