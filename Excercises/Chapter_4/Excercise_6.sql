USE spsimcox_mgs;
SELECT category_name, product_id
FROM categories c LEFT JOIN products p
	ON c.category_id = p.category_id -- join using also
    WHERE p.product_id IS NULL;