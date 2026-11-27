-- Project Unicorn: SQL analysis (PostgreSQL)
-- Tables: customers, orders, order_details, product

-- 1. How many customers do we have in the data?
SELECT
    COUNT(DISTINCT customer_id) AS "# Customers"
FROM customers AS c;

-- 2. What was the city with the most profit for the company in 2015?
SELECT
    o.shipping_city AS "Most Profitable City"
FROM order_details AS od
JOIN orders AS o
    ON od.order_id = o.order_id
WHERE o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
GROUP BY o.shipping_city
ORDER BY SUM(od.order_profits) DESC
LIMIT 1;

-- 3. In 2015, what was the most profitable city's profit?
SELECT
    TO_CHAR(SUM(od.order_profits), '$999,999,999.99') AS "Total Profit"
FROM order_details AS od
JOIN orders AS o
    ON od.order_id = o.order_id
WHERE o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
GROUP BY o.shipping_city
ORDER BY SUM(od.order_profits) DESC
LIMIT 1;

-- 4. How many different cities do we have in the data?
--    (City name only, not similar city names in different states)
SELECT
    COUNT(DISTINCT o.shipping_city) AS "# Cities"
FROM orders AS o;

-- 5. What is the most profitable city in the State of Tennessee?
SELECT
    o.shipping_city AS "Most Profitable City"
FROM order_details AS od
JOIN orders AS o
    ON o.order_id = od.order_id
WHERE o.shipping_state = 'Tennessee'
GROUP BY o.shipping_city
ORDER BY SUM(od.order_profits) DESC
LIMIT 1;

-- 6. What is the distribution of customer types in the data?
SELECT
    customer_segment AS "Customer Segmentation",
    COUNT(DISTINCT customer_id) AS "# Customers"
FROM customers AS c
GROUP BY customer_segment;

-- 7. Which was the biggest order regarding sales in 2015?
SELECT
    o.order_id AS "Order ID",
    TO_CHAR(SUM(od.order_sales), '$999,999,999.99') AS "Biggest Sale"
FROM order_details AS od
JOIN orders AS o
    ON o.order_id = od.order_id
WHERE o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
GROUP BY o.order_id
ORDER BY SUM(od.order_sales) DESC
LIMIT 1;

-- 8. Display customer names for customers in the segment 'Consumer' or 'Corporate'.
--    How many customers are there in total?
SELECT
    c.customer_name AS "Customer Name",
    c.customer_segment AS "Segmentation",
    (SELECT COUNT(DISTINCT customer_id)
       FROM customers
      WHERE customer_segment IN ('Consumer', 'Corporate')) AS "# Total Customers"
FROM customers AS c
WHERE c.customer_segment IN ('Consumer', 'Corporate')
ORDER BY "Customer Name";

-- 9. Difference between the largest and smallest order quantities for product id 100
SELECT
    MAX(od.quantity) - MIN(od.quantity) AS "Delta for Prod.ID 100"
FROM order_details AS od
WHERE od.product_id = 100;

-- 10. Percent of products in the category 'Furniture'
SELECT
    TO_CHAR(ROUND(COUNT(p.product_id) * 100.0 / (SELECT COUNT(product_id) FROM product), 2), '99.99%') AS "Product %age"
FROM product AS p
WHERE p.product_category = 'Furniture';

-- 11. Manufacturers with more than 1 product in the product table, with their number of products
--     (Not sorted, no DISTINCT, as it affects output order)
SELECT
    p.product_manufacturer AS "Manufacturers",
    COUNT(p.product_id) AS "# Products"
FROM product AS p
GROUP BY p.product_manufacturer
HAVING COUNT(p.product_id) > 1;

-- 12. Product subcategories and their number of products, most to least
SELECT
    p.product_subcategory AS "Subcategory",
    COUNT(p.product_id) AS "# Products"
FROM product AS p
GROUP BY p.product_subcategory
ORDER BY "# Products" DESC;

-- 14. Product ids and sum of quantities, where for each sale the product quantity is >= 100
SELECT
    od.product_id AS "Product IDs",
    SUM(od.quantity) AS "Sum of Quantity"
FROM order_details AS od
GROUP BY od.order_sales, od.product_id
HAVING SUM(od.quantity) >= 100;

-- Bonus: Join all database tables into one dataset with all unique columns (exported as .csv)
SELECT
    c.customer_id, c.customer_name, c.customer_segment,
    od.order_details_id, od.order_id, od.product_id, od.quantity,
    od.order_discount, od.order_profits, od.order_profit_ratio, od.order_sales,
    o.order_date, o.shipping_city, o.shipping_state, o.shipping_region,
    o.shipping_country, o.shipping_postal_code, o.shipping_date, o.shipping_mode,
    p.product_name, p.product_category, p.product_subcategory, p.product_manufacturer
FROM customers AS c
FULL JOIN orders AS o
    ON c.customer_id = o.customer_id
FULL JOIN order_details AS od
    ON o.order_id = od.order_id
FULL JOIN product AS p
    ON od.product_id = p.product_id;
