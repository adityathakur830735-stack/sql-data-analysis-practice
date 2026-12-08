SELECT o.OrderID, c.CustomerName, c.City, p.ProductName, p.ProductCategory, p.Price FROM orders o JOIN customers c ON c.CustomerID = o.CustomerID JOIN products p ON p.ProductID = o.ProductId;
SELECT c.CustomerName FROM customers c LEFT JOIN orders o ON c.CustomerID = o.CustomerID WHERE o.CustomerID IS NULL;
CREATE VIEW sales AS SELECT o.PaymentMode, SUM(o.Price) FROM orders o GROUP BY o.PaymentMode;
SELECT * FROM sales;
DELIMITER //
CREATE PROCEDURE revenue()
BEGIN
    SELECT o.PaymentMode, SUM(o.Price) FROM orders o GROUP BY o.PaymentMode;
END //
DELIMITER ;
CALL revenue();