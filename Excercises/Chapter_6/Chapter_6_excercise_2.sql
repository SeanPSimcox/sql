USE spsimcox_mgs;
SELECT category_name, 
	COUNT(*) AS 'product count',
    MAX(list_price) AS max_list_price
FROM categories c
	JOIN products p ON c.category_id = p.category_id
GROUP BY category_name
ORDER BY `product count` DESC; 