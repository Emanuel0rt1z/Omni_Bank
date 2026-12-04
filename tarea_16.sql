WITH Volumen AS (
SELECT account_id,
DATE_TRUNC(amount, tx_timestamp) AS mes_inicio,
SUM(amount) AS Volumen,
COUNT(*) AS evento_mes
FROM core.transactions
GROUP BY account_id,
DATE_TRUNC(amount, tx_timestamp)
)
SELECT account_id, mes_inicio, Volumen, evento_mes,
LAG(mes_inicio) OVER (PARTITION BY account_id
ORDER BY mes_inicio) AS Preobservacion,
LAG(Volumen) OVER (PARTITION BY account_id
ORDER BY mes_inicio) AS Proobservacion,
(Volumen - LAG(Volumen) OVER (PARTITION BY
account_id ORDER BY mes_inicio)) AS diferencia_Vo
FROM Volumen
ORDER BY account_id, mes_inicio;
