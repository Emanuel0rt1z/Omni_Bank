ANALYZE audit.universal_cdc_ledger;
ANALYZE core.transactions;
ANALYZE audit.review_windows;

SELECT event_id, record_id, record_at, payload ->>
'new_balance' AS 'new_balance'
FROM audit.universal_cdc_ledger
WHERE event_type = 'BALANCE-UPDATE' AND payload ?
'new_balance';

EXPLAIN (ANALYZE, BUFFERS)
SELECT event_id FROM audit.universal_cdc_ledger
WHERE payload ? 'new_balance';

EXPLAIN (ANALYZE, BUFFERS)
SELECT transaction_id FROM core.transactions
WHERE to_tsvector('spanish', Coalesce(description, ''))
@@ plainto_tsquery('spanish', 'Abono');

EXPLAIN (ANALYZE, BUFFERS)
SELECT window_id FROM audit.review_windows
WHERE review_period @> TIMESTAMPTZ
'2026-09-15 00:00+00';

REFRESH MATERIALIZED VIEW CONCURRENTLY
analytics.mv_monthly_account_volume;

SELECT (SELECT COUNT(*) FROM core.transactions) AS
base_count,
SELECT COALESCE(SUM(tx_count), 0) FROM
analytics.mv_monthly_account_volume) AS
materialized_count;