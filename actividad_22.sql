BEGIN;
CREATE OR REPLACE FUNCTION core.fn_customer_gross
(p_customer_id uuid) RETURNS numeric
LANGUAGE plpgsql STABLE AS $$
DECLARE v_gross_volume numeric;
BEGIN SELECT COALESCE(SUM(t.amount), 0)
INTO v_gross_volume
FROM core.accounts a JOIN core.transactions t ON
a.account_id = t.account_id
WHERE a.customer_id = p_customer_id;

RETURN v_gross_volume;
END;
$$;
COMMIT;

SELECT c.first_name || ' ' || c.last_name AS cliente,
c.customer_id, core.fn_customer_gross(c.customer_id)
AS volumen_bruto
FROM core.customer c
WHERE c.first_name IN ('Jonh', 'Humberto');

SELECT c.first_name || ' ' || c.last_name AS cliente,
COALESCE(SUM(t.amount), 0) AS volumen_bruto
FROM core.customer c LEFT JOIN core.accounts a ON
c.customer_id = a.customer_id
LEFT JOIN core.transactions t ON a.account_id =
t.account_id WHERE c.first_name IN('John', 'Humberto')
GROUP BY c.customer_id, c.first_name, c.last_name;