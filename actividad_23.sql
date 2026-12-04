CREATE OR REPLACE FUNCTION core.fn_signed_amount(
p_type core.tipo_transaccion, p_amount numeric)
RETURNS numeric LANGUAGE sql IMMUTABLE
STRICT AS $$
SELECT CASE WHEN p_type = 'DEPOSIT' THEN p_amount
ELSE -p_amount
END;
$$;

CREATE OR REPLACE PROCEDURE core.prc_record_deposit
(p_account_id uuid, p_amount numeric)
LANGUAGE plpgsql
AS $$
DECLARE v_is_active boolean;
BEGIN
IF p_amount IS NULL OR p_amount <= 0 THEN
RAISE EXCEPTION 'El importe debe ser positivo';
END IF;

SELECT is_active
INTO v_is_active
FROM core.accounts
WHERE account_id = p_account_id
FOR UPDATE;
IF NOT FOUND THEN RAISE EXCEPTION 'La Cuenta no
existe';
END IF;
IF NOT v_is_active THEN RAISE EXCEPTION 'La
Cuenta se encuentra Inactiva';
END IF;

UPDATE core.accounts SET balance = balance + p_amount,
updated_at = CURRENT_TIMESTAMP
WHERE account_id = p_account_id;

INSERT INTO core.transactions (account_id, tx_type,
amount, description)
VALUES (p_account_id, 'DEPOSIT', p_amount, 'Deposito
seguro')
END;
$$;

SELECT account_number, balance AS balance_inicial,
(SELECT COUNT(*) FROM core.transactions
WHERE account_id = a.account_id) AS eventos
FROM core.accounts a WHERE account_number
= 'ACCT-1001'

BEGIN;