BEGIN;
CREATE SCHEMA IF NOT EXISTS analytics;
CREATE OR REPLACE VIEW analytics.vw_customer_activity
AS SELECT a.account_id, a.account_number, a.account_type,
a.currency,
COALESCE(COUNT(t.transaction_id), 0) AS tx_count,
COALESCE(SUM(t.amount), 0) AS gross_volume,
MAX(t.tx_timestamp) AS last_tx_timestamp
FROM core.accounts a LEFT JOIN core.transaction t
ON a.account_id = t.account_id
GROUP BY a.account_id, a.account_number, a.account_type,
a.currency;
CREATE MATERIALIZED VIEW IF NOT EXISTS
analytics.mv_monthly_account_volume AS
SELECT a.account_id, a.account_number, date_trunc
('month', t.tx_timestamp)::date
WITH DATA;

CREATE UNIQUE INDEX IF NOT EXISTS
uq_analytics_monthly_account_volume ON
analytics.mv_monthly_account_volume(account_id, tx_month)
REFRESH MATERIALIZED VIEW CONCURRENTLY
analytics.mv_monthly_account_volume;
COMMIT;

SELECT account_number, account_type, tx_count,
gross_volume
FROM analytics.vw_customer_activity
ORDER BY account_number;

SELECT account_number, tx_month, tx_count, gross_volume
FROM analytics.mv_monthly_account_volume
ORDER BY tx_month, account_number;

SELECT
(SELECT COUNT(*) FROM analytics.vw_customer_activity)
AS total_cuentas,
(SELECT SUM(tx_count) FROM analytics.mv_monthly_account_volume)
AS total_transaction,
(SELECT SUM(gross_volume) FROM analytics.mv_monthly_account_volume)
AS volume_global;