CREATE MATERIALIZED VIEW IF NOT EXISTS
analytics.mv_customer_flow AS (
SELECT customer_id, COUNT(DISTINCT account_id)
AS account_cnt FROM core.accounts GROUP BY
customer_id), customer_flow AS (
SELECT a.customer_id, COALESCE(SUM(t.amount),
0) AS gross_volume,
COALESCE(SUM(core.fn_signed_amount(t.tx_type,
t.amount)), 0) AS net_recorded_flow
FROM core.accounts a LEFT JOIN core.transactions
t USING (account_id)
GROUP BY a.customer_id
)
SELECT c.customer_id, c.email, COALESCE(ac.account_
cnt, 0) AS account_cnt,
COALESCE(cf.gross_volume, 0) AS gross_volume,
COALESCE(cf.net_recorded_flow) AS net_recorded_flow
FROM core.customer c LEFT JOIN account_cnts
ac USING (customer_id)
LEFT JOIN customer_flow cf USING (customer_id)
WITH DATA;

CREATE UNIQUE INDEX IF NOT EXISTS uq_mv_
customer_flow ON analytics.mv_customer_flow (
customer_id);
SELECT email, account_cnt, gross_volume, net_
recorded_flow
FROM analytics.mv_customer_flow ORDER BY email
