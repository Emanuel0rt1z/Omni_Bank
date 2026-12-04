SELECT
a.account_number, a.currency, t.transaction_id, t.tx_type,
t.amount,
ROUND(AVG(t.amount) OVER (PARTITION BY t.account_id), 2)
AS promedio_cuenta,
ROUND(AVG(t.amount) OVER (PARTITION BY a.currency), 2)
AS promedio_moneda,
SUM(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp, t.transaction_id
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT
ROW) AS Volumen_acumulado
FROM core.transactions t
JOIN core.accounts a ON t.account_id = a.account_id
ORDER BY t.transaction_id ASC;
