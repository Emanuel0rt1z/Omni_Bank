SELECT a.account_number, t.transaction_id, t.tx_timestamp,
t.amount,
SUM(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp ASC, t.transaction_id ASC
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT
ROW) AS acumulado_rows,
SUM(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp ASC
RANGE BETWEEN UNBOUNDED PRECEDING AND
CURRENT ROW) AS acumulado_range
FROM core.transactions t
JOIN core.accounts a ON t.account_id = a.account_id
ORDER BY a.account_number, t.tx_timestamp, t.transaction_id;

WITH muestra_diag (id, tx_timestamp, amount) AS (
VALUES
(1, '2026-10-01 10:00:00'::timestamp, 10),
(2, '2026-10-01 10:00:00'::timestamp, 20),
(3, '2026-10-01 10:00:00'::timestamp, 30)
)
SELECT tx_timestamp, amount,
SUM(amount) OVER (ORDER BY tx_timestamp ASC,
id ASC ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW) AS acumulado_rows,
SUM(amount) OVER (ORDER BY tx_timestamp ASC
RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT
ROW) AS acumulado_range,
FROM muestra_diag
ORDER BY tx_timestamp, id;
