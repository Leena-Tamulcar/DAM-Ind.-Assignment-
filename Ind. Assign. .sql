CREATE TABLE customer_shopping_trends (
    customer_id INTEGER PRIMARY KEY,
    age INTEGER,
    gender TEXT,
    item_purchased TEXT,
    category TEXT,
    purchase_amount_usd REAL,
    location TEXT,
    size TEXT,
    color TEXT,
    season TEXT,
    review_rating REAL,
    subscription_status TEXT,
    shipping_type TEXT,
    discount_applied TEXT,
    promo_code_used TEXT,
    previous_purchases INTEGER,
    payment_method TEXT,
    frequency_of_purchases TEXT
);

INSERT INTO customer_shopping_trends
VALUES (
    1, 55, 'Male', 'Blouse', 'Clothing', 53,
    'Kentucky', 'L', 'Gray', 'Winter', 3.1,
    'Yes', 'Express', 'Yes', 'Yes', 14,
    'Venmo', 'Fortnightly'
);

Q. Display the structure of the customer shopping trends table.
PRAGMA table_info(customer_shopping_trends);

SELECT, DISTINCT, aliases and WHERE
Q. Display all records from the customer shopping trends table.
SELECT *
FROM customer_shopping_trends;

Display customer ID, age, gender, category and purchase amount.
SELECT customer_id, age, gender, category, purchase_amount_usd
FROM customer_shopping_trends;

Display all unique product categories available in the dataset.
SELECT DISTINCT category
FROM customer_shopping_trends;

Display all unique combinations of gender and product category.
SELECT DISTINCT gender, category
FROM customer_shopping_trends;

SELECT
    customer_id AS "Customer ID",
    purchase_amount_usd AS "Purchase Amount",
    review_rating AS "Customer Rating"
FROM customer_shopping_trends;

SELECT item_purchased, category
FROM customer_shopping_trends
WHERE category = 'Clothing';

Display customers who did not purchase products from the Clothing category.
SELECT item_purchased, category
FROM customer_shopping_trends
WHERE category != 'Clothing';

Find customers whose purchase amount is greater than or equal to $100.
SELECT customer_id, purchase_amount_usd
FROM customer_shopping_trends
WHERE purchase_amount_usd >= 100;

Find customers who have an active subscription and have made more than 10 previous purchases.
SELECT customer_id, subscription_status, previous_purchases
FROM customer_shopping_trends
WHERE subscription_status = 'Yes'
AND previous_purchases > 10;

Find customers who used either Credit Card or PayPal as their payment method.
SELECT customer_id, payment_method
FROM customer_shopping_trends
WHERE payment_method = 'Credit Card'
OR payment_method = 'PayPal';

Display customers who do not have an active subscription.
SELECT customer_id, subscription_status
FROM customer_shopping_trends
WHERE NOT subscription_status = 'Yes';

BETWEEN, IN and NOT IN
Q. Find customers whose purchase amount is between $20 and $50.
SELECT customer_id, purchase_amount_usd
FROM customer_shopping_trends
WHERE purchase_amount_usd BETWEEN 20 AND 50;

SELECT customer_id, item_purchased, category
FROM customer_shopping_trends
WHERE category IN ('Clothing', 'Footwear', 'Accessories');

Display customers who did not purchase products from Clothing, Footwear or Accessories categories.
SELECT customer_id, item_purchased, category
FROM customer_shopping_trends
WHERE category NOT IN ('Clothing', 'Footwear', 'Accessories');

Find customers whose age is between 20 and 40 years.
SELECT customer_id, age, gender
FROM customer_shopping_trends
WHERE age BETWEEN 20 AND 40;

SELECT customer_id, payment_method
FROM customer_shopping_trends
WHERE payment_method IN ('Cash', 'Credit Card', 'PayPal');

Display customers who did not shop during Winter or Summer.
SELECT customer_id, season, category
FROM customer_shopping_trends
WHERE season NOT IN ('Winter', 'Summer');
