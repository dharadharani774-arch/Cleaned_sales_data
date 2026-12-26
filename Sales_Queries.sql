SELECT category, SUM(sales) AS total_sales
FROM task1.sales
GROUP BY category
ORDER BY total_sales DESC;
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(sales) AS total_sales
FROM task1.sales
GROUP BY month
ORDER BY month;
SELECT order_date FROM task1.sales LIMIT 10;
SELECT DATE_FORMAT(STR_TO_DATE(order_date, '%d-%m-%Y'), '%Y-%m') AS month, SUM(sales) AS total_sales
FROM task1.sales
GROUP BY month
ORDER BY month;
SELECT discount, COUNT(*) AS orders, AVG(sales) AS avg_sales, SUM(sales) AS total_sales
FROM task1.sales
GROUP BY discount
ORDER BY discount;
SELECT customer_name, COUNT(*) AS orders, SUM(sales) AS total_sales
FROM task1.sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 5;