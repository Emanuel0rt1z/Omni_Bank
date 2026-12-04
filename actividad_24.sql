CREATE SCHEMA IF NOT EXISTS audit;
CREATE TABLE IF NOT EXISTS audit.universal_cdc_ledger
(event_id bigserial PRIMARY KEY,
source_table text NOT NULL,
event_type text NOT NULL,
record_id uuid NOT NULL,
payload jsonb NOT NULL,
recorded_at timestamptz NOT NULL DEFAULT CURRENT_
TIMESTAMP);

CREATE OR REPLACE FUNCTION audit.log_balance_change
() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  IF NEW.balance IS DISTINCT FROM OLD.balance THEN
  INSERT INTO audit.universal_cdc_ledger (source_table,
  event_type, record_id, payload)
  VALUES ('core.accounts', 'BALANCE_UPDATE',
  NEW.account_id, jsonb_build_object ('old_balance',
  OLD.balance, 'new_balance', NEW.balance)
  );
  END IF;
  RETURN NEW;
END; $$;
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_trigger
  WHERE tgrelid = 'core.accounts'::regclass AND
  tgname = 'trg_audit_balance') THEN
  CREATE TRIGGER trg_audit_balance AFTER
  UPDATE OF balance ON core.accounts FOR EACH
  ROW EXECUTE FUNCTION audit.log_balance_change ();
  END IF; END$$;