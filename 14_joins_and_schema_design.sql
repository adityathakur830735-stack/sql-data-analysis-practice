USE amazon;
CREATE TABLE cust_data(
order_id VARCHAR(20),
customer_id VARCHAR(20) PRIMARY KEY,
category VARCHAR(20),
cust_name VARCHAR(20),
quantity INT,
price INT,
net_amount INT,
city VARCHAR(20),
state VARCHAR(20)
);

CREATE TABLE prod_data(
order_id VARCHAR(20),
product_id VARCHAR(20),
product_name VARCHAR(20),
category VARCHAR(20),
FOREIGN KEY(order_id) REFERENCES cust_data(order_id)
);

CREATE TABLE orders_data(
order_id VARCHAR(20),
customer_id VARCHAR(20),
product_id VARCHAR(20),
FOREIGN KEY (order_id) REFERENCES cust_data(order_id),
FOREIGN KEY (customer_id) REFERENCES cust_data(customer_id),
FOREIGN KEY (product_id) REFERENCES prod_data(product_id)
);
ALTER TABLE orders_data DROP PRIMARY KEY;
ALTER TABLE orders_data ADD CONSTRAINT PRIMARY KEY (order_id);
SELECT c.CustomerName, SUM(o.Quantity) FROM orders o JOIN customers c ON o.CustomerID = c.CustomerID GROUP BY c.CustomerName ORDER BY SUM(o.Quantity) DESC LIMIT 1;