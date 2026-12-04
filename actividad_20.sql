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
CYCLE unit_id SET is_cycle USING Camino
SELECT unit_id AS Id, unit_name AS nombre,
parent_unit_id AS padre, Profundidad, is_cycle, Camino
FROM Catalogo ORDER BY Profundidad, Id;

WITH RECURSIVE simple (origin, destination) AS (
VALUES (1,2), (2,3), (3,1), (1,4) ),
Prueba_ruta (node, ruta) AS (
SELECT 1 AS node, 0 AS ruta
UNION ALL
SELECT e.destination, rt.ruta + 1
FROM simple e JOIN prueba_ruta rt ON e.origin = rt.node
)
CYCLE node SET is_cycle USING Camino
SELECT node, ruta, is_cycle, Camino
FROM Prueba_ruta ORDER BY ruta, node;