SET autocommit = 0;
SET sql_safe_updates = 0;
USE amazon;
UPDATE amazon_sales SET category = 'Fitness' WHERE order_id = '3';
SELECT * FROM amazon_sales;
COMMIT;
ROLLBACK;
SELECT customer_region, SUM(total_revenue), AVG(total_revenue) FROM amazon_sales GROUP BY customer_region HAVING SUM(total_revenue) > AVG(total_revenue);
SELECT customer_region, SUM(total_revenue) FROM amazon_sales GROUP BY customer_region HAVING SUM(total_revenue) > (SELECT AVG(total_revenue) FROM amazon_sales);