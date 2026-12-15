USE spsimcox_ap;
SELECT vendor_name, vendor_city, vendor_state
FROM vendors
WHERE CONCAT (vendor_state, vendor_city) NOT IN 
	(SELECT CONCAT (vendor_state, vendor_city) AS vendor_location
	 FROM vendors
	 GROUP BY vendor_state, vendor_city
	 HAVING COUNT(*) > 1)
 ORDER BY vendor_state, vendor_city;