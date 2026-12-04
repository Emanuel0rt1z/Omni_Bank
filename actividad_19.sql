WITH RECURSIVE linaje AS (
SELECT unit_id, parent_unit_id, unit_name, 0 AS Profundidad,
ARRAY [parent_unit_id] AS Padre
FROM core.review_units WHERE unit_id = 1
UNION ALL
SELECT u.unit_id, u.parent_unit_id, u.unit_name, a.Profundidad + 1,
a.unidades_descendientes || u.unit_id
FROM core.review u JOIN linaje a ON u.parent_unit_id
= a.unit_id
)
SELECT unit_id, unit_name, Profundidad, Padre FROM
linaje ORDER BY Profundidad, unit_id;