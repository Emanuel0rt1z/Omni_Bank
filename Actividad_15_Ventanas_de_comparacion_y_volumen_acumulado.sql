SELECT t.account_id, a.account_number, t.transaction_id,
t.tx_timestamp, t.tx_type, t.amount,
ROUND(AVG(t.amount) OVER (PARTITION BY t.account_id), 2)
AS promedio_cuenta,
SUM(t.amount) OVER (PARTITION BY t.account_id ORDER BY
t.tx_timestamp, transaction_id ROWS BETWEEN UNBOUNDED
PRECEDING AND CURRENT ROW) AS Volumen_acumulado
FROM core.transactions t
JOIN core.accounts a ON t.account_id = a.account_id
ORDER BY t.transaction_id;