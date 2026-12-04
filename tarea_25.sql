SELECT amount, tx_type FROM core.transactions
WHERE tx_type = 'WITHDRAWAL' AND is_active = 'True'
ORDER BY tx_timestamp, amount;
CREATE INDEX idx_omny_bank_retiros
ON core.accounts (tx_type, tx_timestamp) WHERE
is_active = 'TRUE';
EXPLAIN (ANALYZE, BUFFERS)
SELECT amount, tx_type FROM core.accounts
WHERE tx_type = 'WITHDRAWAL' AND is_active = 'TRUE'
ORDER BY tx_timestamp, amount;