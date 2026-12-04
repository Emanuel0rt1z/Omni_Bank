CREATE OR REPLACE VIEW analytics.vw_account_
recorded_flow AS
SELECT t.transaction_id, t.account_id, t.tx_timestamp,
t.tx_type, t.amount, core.fn_signed_amount(t.tx_type,
t.amount) AS signed_flow,
SUM(t.amount) OVER (
PARTITION BY t.account_id ORDER BY t.tx_timestamp,
t.transaction_id ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW) AS cumulative_gross_volume,
COUNT(*) OVER (
PARTITION BY t.account_id ORDER BY t.tx_timestamp
RANGE BETWEEN INTERVAL '72 hours' PRECEDING AND
CURRENT ROW) AS events_72h
FROM core.transactions t;

SELECT a.account_number, v.transaction_id, v.events_72h
FROM analytics.vw_account_recorded_flow v
JOIN core.accounts a USING (account_id)
WHERE a.account_number = 'ACCT-1001'
AND v.tx_timestamp = TIMESTAMPTZ '2026-09-03
10:00+00';

WITH account_cnts AS (
SELECT customer_id, COUNT(DISTINCT account_id)
AS account_cnt
FROM core.accounts GROUP BY customer_id), customer_flow
AS (SELECT a.customer_id, COALESCE(SUM(t.amount), 0))
AS gross_volume, COALESCE(SUM(core.fn_signed_amount
(t.tx_type, t.amount)), 0) AS net_recorded_flow
FROM core.accounts a LEFT JOIN core.transactions t
USING (account_id) GROUP BY a.customer_id