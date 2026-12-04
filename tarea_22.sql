BEGIN;
CREATE OR REPLACE FUNCTION core.fn_account_tx_
count(p_account_id uuid) RETURNS bigint
LANGUAGE plpgsql STABLE AS $$ DECLARE
v_tx_count bigint;
BEGIN SELECT COALESCE(COUNT(*), 0) INTO v_tx_count
FROM core.transactions
WHERE account_id = p_account_id;
RETURN v_tx_count;
END;
$$;
COMMIT;

SELECT a.account_number, COALESCE(t.account_cnt, 0) AS
tx_count_directo
FROM core.account a LEFT JOIN (SELECT account_id,
COUNT(*) AS cnt FROM core.transactions GROUP BY
account_id) t.counts ON a.account_id = t.counts.account_id
WHERE a.account_number IN ('ACCT-3002', 'ACCT-1001');

SELECT a.account_number, a.account_id,
core.fn_account_tx_count(a.account_id) AS tx_count_fn
FROM core.accounts a WHERE a.account_number
IN ('ACCT-3002', 'ACCT-1001');

SELECT '00000000-0000-0000-0000-000000000000'::uuid
AS uuid_desconocido, core.fn_account_tx_count
('00000000-0000-0000-0000-000000000000'::uuid)
AS tx_count_desconocido;