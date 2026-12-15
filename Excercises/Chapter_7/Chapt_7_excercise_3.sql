USE spsimcox_ap;
SELECT account_number, account_description
FROM general_ledger_accounts gla
WHERE NOT EXISTS
	(SELECT *
    FROM invoice_line_items
    WHERE account_number = gla.account_number)
    ORDER BY account_number;