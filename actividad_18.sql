SELECT SUM(balance) AS total_activo
FROM core.accounts
WHERE is_active = true;

SELECT
  CASE
    WHEN GROUPING(currency) = 1 THEN 'ALL CURRENCIES'
    ELSE currency::text
  END AS currency,
  CASE
    WHEN GROUPING(account_type) = 1 THEN 'ALL ACCOUNT TYPES'
    ELSE account_type
  END AS account_type,
  SUM(balance) AS total_balance,
  GROUPING(currency) AS g_currency,
  GROUPING(account_type) AS g_account_type,
  CASE
    WHEN GROUPING(currency) = 1 AND GROUPING(account_type) = 1 THEN 'Total General'
    WHEN GROUPING(account_type) = 1 THEN 'Subtotal Moneda'
    ELSE 'Detalle'
  END AS nivel_agregacion
FROM core.accounts
WHERE is_active = true
GROUP BY ROLLUP(currency, account_type)
ORDER BY GROUPING(currency), GROUPING(account_type), currency, account_type;
