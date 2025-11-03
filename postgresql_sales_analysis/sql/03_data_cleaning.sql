DELETE FROM sales WHERE order_id IS NULL OR product_id IS NULL;
DELETE FROM sales WHERE ctid NOT IN (SELECT MIN(ctid) FROM sales GROUP BY order_id, product_id);