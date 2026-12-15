USE spsimcox_mgs;
SELECT last_name, first_name, order_date, product_name, item_price, discount_amount, quantity
FROM customers c
	JOIN orders USING (customer_id)
    JOIN order_items USING (order_id)
    JOIN products USING (product_id)
ORDER BY last_name, first_name, order_date, product_name;