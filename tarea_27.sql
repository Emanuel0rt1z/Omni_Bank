GRANT UPDATE (balance) ON core.accounts TO
omnibank_app;

DROP POLICY IF EXISTS accounts_update_own_active
ON core.accounts;
CREATE POLICY accounts_update_own_active ON
core.accounts
FOR UPDATE TO omnibank_app
USING (
  customer_id = NULLIF(current_setting('omnibank.
  customer_id', true), '')
  AND is_active = true
);

SELECT account_number, customer_id, balance, is_active
FROM core.accounts
WHERE account_number IN ('ACCT-1001', 'ACCT-2001')
ORDER BY account_number;

BEGIN;
SET LOCAL ROLE omnibank_app;
SELECT set_config('omnibank.customer_id', '11111111-
1111-1111-1111-111111111111', true);

SELECT account_number, customer_id, balance, is_active
FROM core.accounts
ORDER BY account_number