USE spsimcox_ap;
SELECT gla.account_number, gla.account_description
FROM general_ledger_accounts gla LEFT JOIN invoice_line_items ili
		ON gla.account_number = ili.account_number
			WHERE ili.invoice_id IS NULL
ORDER BY gla.account_number;
