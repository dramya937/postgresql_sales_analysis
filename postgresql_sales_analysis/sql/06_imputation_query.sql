UPDATE sales SET quantity = (
SELECT ROUND(AVG(quantity)) FROM sales AS s2 WHERE s2.product_id = sales.product_id)
WHERE quantity IS NULL;