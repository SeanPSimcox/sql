USE spsimcox_mgs;
SELECT product_name,
	SUM((item_price - discount_amount) * quantity) AS product_total
FROM products NATURAL JOIN order_items
GROUP BY product_name WITH ROLLUP;