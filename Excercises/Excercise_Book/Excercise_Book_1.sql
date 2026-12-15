USE spsimcox_ap;
SELECT *
FROM vendors INNER JOIN invoices USING (vendor_id); -- 3 other easy ways to write same line
