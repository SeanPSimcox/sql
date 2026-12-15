USE spsimcox_ap;
SELECT vendor_name, invoice_date, invoice_number, invoice_sequence, line_item_amount
FROM vendors v
JOIN invoices i ON v.vendor_id = i.vendor_id
JOIN invoice_line_items ili ON i.invoice_id = ili.invoice_id
ORDER BY v.vendor_name, i.invoice_date, i.invoice_number, ili.invoice_sequence;