
USE mydatabase;
SHOW TABLES;

SELECT * FROM mytable LIMIT 5;

SELECT gender,SUM(purchase_amount_usd) AS revenue FROM mytable
GROUP BY gender

SELECT customer_id, purchase_amount_usd FROM mytable
WHERE discount_applied='Yes' and purchase_amount_usd>=(select AVG(purchase_amount_usd) FROM mytable);

SELECT item_purchased , ROUND(AVG(review_rating),2) AS "Average Rating"
FROM mytable
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC
LIMIT 5;

SELECT shipping_type, ROUND(AVG(purchase_amount_usd),2)
FROM mytable
WHERE shipping_type in ('Standard','Express')
GROUP BY shipping_type;

SELECT subscription_status,
ROUND(SUM(purchase_amount_usd),2) AS total_spend,
ROUND(AVG(purchase_amount_usd),2) AS avg_spend,
COUNT(customer_id) AS total_customers
FROM mytable
GROUP BY subscription_status
ORDER BY total_spend DESC,avg_spend DESC;

SELECT item_purchased,
ROUND(100*SUM(CASE WHEN discount_applied='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS discount_rate
FROM mytable
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;

WITH customer_type AS(
SELECT customer_id,previous_purchases,
CASE 
	WHEN previous_purchases=1 THEN 'NEW'
    WHEN previous_purchases BETWEEN 2 AND 10 THEN 'RETURNING'
    ELSE 'LOYAL'
    END AS customer_segment
FROM mytable
)
SELECT customer_segment,COUNT(*) AS "NUMBER OF CUSTOMER"
FROM customer_type
GROUP BY customer_segment

WITH item_counts AS (
    SELECT
        category,
        item_purchased,
        COUNT(customer_id) AS total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY COUNT(customer_id) DESC
        ) AS item_rank
    FROM mytable
    GROUP BY category, item_purchased
)
SELECT
    item_rank,
    category,
    item_purchased,
    total_orders
FROM item_counts
WHERE item_rank<=3

SELECT age_group,
SUM(purchase_amount_usd) as total_revenue
FROM mytable
GROUP BY age_group
ORDER BY total_revenue DESC

DESCRIBE mytable

