--GROUP BY , DISTINCT , ORDER BY , MULTIPLE GROUP BY , HAVING CLAUSE

SELECT city,COUNT(customer_name) FROM sales
GROUP BY city;

SELECT DISTINCT(category) FROM sales

SELECT city,SUM(price) AS total FROM sales
GROUP BY city
ORDER BY total DESC;

SELECT customer_name,COUNT(product) FROM sales
GROUP  BY customer_name;

SELECT customer_name,COUNT(DISTINCT(product)) FROM sales
GROUP  BY customer_name;

SELECT customer_name,category,SUM(price) FROM sales
GROUP BY customer_name,category
ORDER BY customer_name;

SELECT customer_name,COUNT(DISTINCT(product)) AS total FROM sales
GROUP  BY customer_name
HAVING COUNT(DISTINCT(product))>0;

SELECT * FROM sales;

