WITH RECURSIVE linaje AS (
SELECT unit_id, unit_name, parent_unit_id, 0
AS Profundidad,
unit_name::text AS ruta
FROM core.review_units
WHERE unit_id = 4
UNION ALL
SELECT u.unit_id, u.unit_name, u.parent_unit_id,
uh.Profundidad + 1, uh.ruta || ' <- ' || u.unit_name::text
FROM core.review_units u
JOIN linaje uh ON u.unit_id = uh.parent_unit_id
)
SELECT unit_id AS id, unit_name AS nombre,
parent_unit_id AS padre, Profundidad, ruta
FROM linaje
ORDER BY Profundidad;