USE spsimcox_ap;
SELECT vendor_name, invoice_number, invoice_date, invoice_total
FROM invoices i
	JOIN 
	(SELECT vendor_id, MIN(invoice_date) AS oldest_invoice_date
	 FROM invoices
	 GROUP BY vendor_id) old_inv
	 ON i.vendor_id = old_inv.vendor_id AND i.invoice_date = old_inv.OLDEST_invoice_date
     JOIN
     vendors v ON i.vendor_id = v.vendor_id  
ORDER BY vendor_name;
