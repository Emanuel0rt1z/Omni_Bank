EXPLAIN (ANALYZE, BUFFERS)
SELECT account_id, tx_timestamp
FROM core.accounts
WHERE account_number = 'ACCT-1001' AND
tx_timestamp >= DATE '2026-09-01'
ORDER BY tx_timestamp DESC, account_id LIMIT 3;

CREATE INDEX idx_core_accoun
ON core.accounts (account_id, tx_timestamp DESC)
INCLUDE (tx_timestamp)
ANALYZE core.accounts;
EXPLAIN (ANALYZE, BUFFERS)
SELECT account_id, tx_timestamp FROM core.accounts
WHERE account_number = 'ACCT-1001' AND tx_timestamp
>= DATE '2026-09-01' ORDER BY tx_timestamp DESC,
account_id LIMIT 3;

SELECT account_id, tx_timestamp
FROM core.accounts
WHERE account_number = 'ACCT-1001' AND
tx_timestamp >= DATE '2026-09-01' ORDER BY
tx_timestamp DESC, account_id LIMIT 3;