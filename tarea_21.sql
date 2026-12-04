BEGIN;
REFRESH MATERIALIZED VIEW CONCURRENTLY
analytics.mv_monthly_account_volume;
COMMIT;

SELECT date_trunc('month', tx_timestamp)::date AS mes,
COUNT(transaction_id) AS total_eventos,
SUM(amount) AS volumen_total
FROM core.transactions
GROUP BY date_trunc('month', tx_timestamp)::date
ORDER BY mes;

SELECT tx_month AS mes,
SUM(tx_count) AS total_eventos,
SUM(gross_volume) AS volumen_total
FROM analytics.mv_monthly_account_volume
GROUP BY tx_month
ORDER BY mes;

SELECT COUNT(*) AS total_cuentas
FROM analytics.vw_customer_activity;