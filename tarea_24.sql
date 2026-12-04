CREATE OR REPLACE FUNCTION core.fn_guard_tx_immutable()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
RAISE EXCEPTION 'Historial inmutable: no se permite
% en core.transactions', TG_OP;
END; $$;
DROP TRIGGER IF EXISTS trg_guard_tx_immutable ON
core.transactions;

CREATE TRIGGER trg_guard_tx_immutable
BEFORE UPDATE OR DELETE ON core.transactions
FOR EACH ROW EXECUTE FUNCTION core.fn_guard_tx_
immutable ();

SELECT transaction_id, account_id, tx_type, amount
FROM core.transactions
WHERE transaction_id = '10000000-0000-0000-0000-
000000000001'::uuid;

DO $$
BEGIN
  UPDATE core.transactions
  SET amount = 999
  WHERE transaction_id = '10000000-0000-0000-00-
  0-000000000001'::uuid;
  EXCEPTION WHEN OTHERS THEN
  RAISE NOTICE 'ERROR UPDATE: %', SQLERRM;
END;
$$;