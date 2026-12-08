SELECT category, quantity_sold, SUM(total_revenue) OVER (PARTITION BY category ORDER BY SUM(total_revenue) DESC) AS sales FROM amazon_sales;
SELECT category, customer_region, price,
RANK() OVER (PARTITION BY customer_region ORDER BY price DESC) AS Region_rank
FROM amazon_sales;
SELECT order_id, pro_id, discounted_price, CASE
    WHEN discounted_price > 400 THEN '80% discount'
    ELSE '20% discount'
END AS discount_percentage FROM amazon_sales;