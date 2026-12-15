USE spsimcox_ap;
SELECT vendor_name, default_account_number, account_description
FROM vendors
JOIN general_ledger_accounts
ON vendors.default_account_number = general_ledger_accounts.account_number;