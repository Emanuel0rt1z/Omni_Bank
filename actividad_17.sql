SELECT a.account_number, t.transaction_id, t.tx_timestamp,
t.amount,
SUM(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp ASC, t.transaction_id ASC
ROWS BETWEEN 1 PRECEDING AND CURRENT ROW)
AS suma_dos_filas,
ROUND(AVG(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp ASC, t.transaction_id ASC
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED
FOLLOWING EXCLUDE CURRENT ROW), 2) AS promedio_fila
FROM core.transactions t
JOIN core.accounts a ON t.account_id = a.account_id
ORDER BY a.account_number, t.tx_timestamp,
t.transaction_id;