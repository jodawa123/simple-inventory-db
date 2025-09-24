-- get all products with their categories
SELECT p.product_name, c.category_name, p.price
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_name;

-- find low-stock items
SELECT p.product_name, i.quantity, i.min_stock_level
FROM inventory i
JOIN products p ON i.product_id = p.product_id
WHERE i.quantity < i.min_stock_level;


-- get total stock in each category
SELECT c.category_name, 
       SUM(p.price * i.quantity) AS total_value
FROM products p
JOIN inventory i ON p.product_id = i.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_value DESC;


-- find all products from a specific supplier
SELECT p.product_name, p.price, c.category_name
FROM products p
JOIN suppliers s ON p.supplier_id = s.supplier_id
JOIN categories c ON p.category_id = c.category_id
WHERE s.supplier_name = 'Rabb Unnei Farms';

