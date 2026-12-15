USE spsimcox_mgs;
SELECT email_address,
	COUNT(DISTINCT product_id) AS number_of_products
FROM customers
	NATURAL JOIN orders
    NATURAL JOIN order_items
GROUP BY email_address
HAVING number_of_products > 1
ORDER BY email_address ASC;