BEGIN;
INSERT INTO core.transactions (transaction_id, account_id,
tx_type, amount, tx_timestamp, description)
VALUES
('10000000-0000-0000-0000-000000000005', 'aaaaaaaa
-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'WITHDRAWAL',
75, '2026-10-01 10:00+00', 'Retiro histórico de octubre'),
('10000000-0000-0000-0000-000000000006', 'bbbbbbbb-
bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'DEPOSIT', 125,
'2026-10-02 10:00+00', 'Depósito histórico de octubre')
ON CONFLICT (transaction_id) DO NOTHING;

COMMIT;

SELECT a.account_number, a.currency,
COALESCE(SUM(t.amount), 0) AS Volumen_total,
DENSE_RANK() OVER (ORDER BY COALESCE(SUM(
t.amount), 0) DESC, a.account_number ASC) AS List_ranking,
NTILE(2) OVER (ORDER BY COALESCE(SUM(t.amount),
0) DESC, a.account_number ASC) AS bucket_ntile
FROM core.accounts a
LEFT JOIN core.transactions t ON a.account_id = t.account_id
WHERE a.is_active = true
GROUP BY a.account_id, account_number, a.currency
ORDER BY ranking_Volumen, a.account_number;

SELECT
t.account_id, t.transaction_id, t.amount,
LAG(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp ASC, t.transaction_id ASC)
AS Importe_anterior_lag,
LEAD(t.amount) OVER (PARTITION BY t.account_id
ORDER BY t.tx_timestamp ASC, t.transaction_id ASC)
AS Importe_siguiente
FROM core.transactions t
ORDER BY t.account_id, t.tx_timestamp ASC,
t.transaction_id ASC;
