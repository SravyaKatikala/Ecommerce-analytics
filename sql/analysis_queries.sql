
-- ==========================================
-- E-COMMERCE SALES AND BUSINESS ANALYTICS
-- ==========================================

USE ecommerce_analytics;


-- 1. VIEW FIRST 10 RECORDS
SELECT *
FROM superstore
LIMIT 10;


-- 2. TOTAL NUMBER OF RECORDS
SELECT COUNT(*) AS total_records
FROM superstore;


-- 3. CHECK TABLE STRUCTURE
DESCRIBE superstore;


-- 4. CHECK DATE RANGE
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM superstore;


-- 5. CHECK MISSING VALUES
SELECT
    SUM(order_id IS NULL) AS missing_order_ids,
    SUM(customer_id IS NULL) AS missing_customer_ids,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(sales IS NULL) AS missing_sales,
    SUM(profit IS NULL) AS missing_profit
FROM superstore;


-- 6. OVERALL BUSINESS PERFORMANCE
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS total_products,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS average_order_value,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_percentage
FROM superstore;


-- 7. SALES AND PROFIT BY CATEGORY
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;


-- 8. SUBCATEGORY PERFORMANCE
SELECT
    `sub-category`,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY `sub-category`
ORDER BY total_profit DESC;


-- 9. YEARLY SALES AND PROFIT TRENDS
SELECT
    YEAR(order_date) AS order_year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- 10. MONTHLY SALES AND PROFIT TRENDS
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;


-- ==========================================
-- E-COMMERCE SALES ANALYTICS
-- SQL ANALYSIS - PART 2
-- ==========================================

USE ecommerce_analytics;


-- 11. SALES AND PROFIT BY CUSTOMER SEGMENT
-- Which customer segment contributes the most?

SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;


-- 12. REGIONAL PERFORMANCE
-- Which regions generate the highest sales and profit?

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;


-- 13. TOP 10 COUNTRIES BY SALES
-- Which countries contribute the most revenue?

SELECT
    country,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY country
ORDER BY total_sales DESC
LIMIT 10;


-- 14. TOP 10 CUSTOMERS BY SALES
-- Who are the highest-value customers?

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- 15. DISCOUNT IMPACT ON PROFITABILITY
-- How do different discount levels relate to profit?

SELECT
    discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_transactions
FROM superstore
GROUP BY discount
ORDER BY discount;


-- 16. SHIPPING MODE ANALYSIS
-- Which shipping methods are most frequently used?

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(shipping_days), 2) AS average_shipping_days
FROM superstore
GROUP BY ship_mode
ORDER BY total_orders DESC;


-- 17. PROFITABLE AND LOSS-MAKING PRODUCTS
-- Which individual products generate losses?

SELECT
    product_id,
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY product_id, product_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;


-- 18. TOP 10 PRODUCTS BY SALES
-- Which products generate the highest revenue?

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY product_id, product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 19. ORDERS BY PRIORITY
-- How are orders distributed across priority levels?

SELECT
    order_priority,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY order_priority
ORDER BY total_orders DESC;


-- 20. SHIPPING DURATION ANALYSIS
-- How long does it take to ship orders?

SELECT
    ship_mode,
    ROUND(AVG(shipping_days), 2) AS average_shipping_days,
    MIN(shipping_days) AS minimum_shipping_days,
    MAX(shipping_days) AS maximum_shipping_days,
    COUNT(*) AS total_records
FROM superstore
GROUP BY ship_mode
ORDER BY average_shipping_days;


-- ==========================================
-- E-COMMERCE SALES ANALYTICS
-- ADVANCED SQL ANALYSIS
-- ==========================================

USE ecommerce_analytics;


-- 21. TOP 5 CUSTOMERS BY SALES USING A SUBQUERY
-- Find customers whose sales are among the top 5 customer totals.

SELECT
    customer_id,
    customer_name,
    total_sales
FROM (
    SELECT
        customer_id,
        customer_name,
        ROUND(SUM(sales), 2) AS total_sales
    FROM superstore
    GROUP BY customer_id, customer_name
) AS customer_sales
ORDER BY total_sales DESC
LIMIT 5;


-- 22. PRODUCTS GENERATING ABOVE-AVERAGE SALES
-- Find products whose total sales exceed average product sales.

SELECT
    product_id,
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY product_id, product_name
HAVING SUM(sales) > (
    SELECT AVG(product_total)
    FROM (
        SELECT SUM(sales) AS product_total
        FROM superstore
        GROUP BY product_id
    ) AS product_averages
)
ORDER BY total_sales DESC;


-- 23. RANK CATEGORIES BY PROFIT
-- Rank categories based on total profit.

SELECT
    category,
    ROUND(SUM(profit), 2) AS total_profit,
    RANK() OVER (
        ORDER BY SUM(profit) DESC
    ) AS profit_rank
FROM superstore
GROUP BY category;


-- 24. RANK TOP 10 CUSTOMERS
-- Rank customers based on their total sales.

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS customer_rank
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY customer_rank
LIMIT 10;


-- 25. TOP PRODUCT IN EACH CATEGORY
-- Find the highest-selling product in every category.

WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY SUM(sales) DESC
        ) AS product_rank
    FROM superstore
    GROUP BY category, product_id, product_name
)
SELECT
    category,
    product_name,
    ROUND(total_sales, 2) AS total_sales
FROM product_sales
WHERE product_rank = 1;


-- 26. RUNNING TOTAL OF MONTHLY SALES
-- Calculate cumulative sales across the dataset.

WITH monthly_sales AS (
    SELECT
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT
    order_year,
    order_month,
    ROUND(total_sales, 2) AS monthly_sales,
    ROUND(
        SUM(total_sales) OVER (
            ORDER BY order_year, order_month
        ), 2
    ) AS cumulative_sales
FROM monthly_sales
ORDER BY order_year, order_month;


-- 27. YEAR-OVER-YEAR SALES GROWTH
-- Compare sales with the previous year.

WITH yearly_sales AS (
    SELECT
        YEAR(order_date) AS order_year,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY YEAR(order_date)
),
sales_comparison AS (
    SELECT
        order_year,
        total_sales,
        LAG(total_sales) OVER (
            ORDER BY order_year
        ) AS previous_year_sales
    FROM yearly_sales
)
SELECT
    order_year,
    ROUND(total_sales, 2) AS current_year_sales,
    ROUND(previous_year_sales, 2) AS previous_year_sales,
    ROUND(
        (total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0) * 100,
        2
    ) AS sales_growth_percentage
FROM sales_comparison
ORDER BY order_year;


-- 28. PROFIT CONTRIBUTION BY CATEGORY
-- Calculate each category's percentage contribution to total profit.

SELECT
    category,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(
            (SELECT SUM(profit) FROM superstore), 0
        ) * 100,
        2
    ) AS profit_contribution_percentage
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;


-- 29. CUSTOMER PURCHASE FREQUENCY
-- Classify customers based on their number of orders.

WITH customer_orders AS (
    SELECT
        customer_id,
        customer_name,
        COUNT(DISTINCT order_id) AS total_orders
    FROM superstore
    GROUP BY customer_id, customer_name
)
SELECT
    customer_id,
    customer_name,
    total_orders,
    CASE
        WHEN total_orders >= 20 THEN 'High Frequency'
        WHEN total_orders >= 10 THEN 'Medium Frequency'
        ELSE 'Low Frequency'
    END AS customer_type
FROM customer_orders
ORDER BY total_orders DESC;


-- 30. SALES CONTRIBUTION BY REGION
-- Calculate each region's contribution to total sales.

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        SUM(sales) / NULLIF(
            (SELECT SUM(sales) FROM superstore), 0
        ) * 100,
        2
    ) AS sales_contribution_percentage
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

