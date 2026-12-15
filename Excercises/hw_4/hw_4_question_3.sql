USE spsimcox_ap;
SELECT v1.vendor_id, v1.vendor_name,
	CONCAT(v1.vendor_contact_first_name, ' ',v1.vendor_contact_last_name) AS contact_Name 
FROM vendors v1 JOIN vendors v2 
	WHERE v1.vendor_contact_last_name = v2.vendor_contact_last_name
		AND v1.vendor_id != v2.vendor_id
ORDER BY v1.vendor_contact_last_name  
