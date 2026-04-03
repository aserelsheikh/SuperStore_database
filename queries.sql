-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database
INSERT INTO `stocks` (`id`, `name`, `quantity`, `total_price`, `datetime`)
VALUES (1, 'tomatoes', '25', '250', '08/05/2006 03:05:15 PM');

INSERT INTO `category` (`stock_id`, `category`, `price`, `datetime`)
VALUES (1, 'vegtables', '250', '08/05/2006 03:05:15 PM');

INSERT INTO `customers` (`id`, `name`, `address`, `phone`)
VALUES (1, 'حاتم الحادي', 'الاسماعيلية', '01155826125');

INSERT INTO `sales` (`datetime`, `receipt_id` , `customer_id` , `total_price`, `paid`)
VALUES ('08/05/2006 03:05:15 PM' , '1', '1', '300', '300');

INSERT INTO `receipts` (`id`, `datetime`, `stock_id`, `quantity_saled`, `price`)
VALUES (1, '08/05/2006 03:05:15 PM', '1', '25', '08/05/2006 03:05:15 PM');

SELECT `category`, SUM(`price`) AS `cost`
FROM `category`
GROUP BY `category`
ORDER BY `cost` DESC
;

-- Running Total of Sales Over Time
SELECT 
  DATE(s.datetime) AS sale_date ,
  SUM(s.total_price) AS daily_total ,
  SUM(SUM(s.total_price)) OVER (ORDER BY DATE(s.datetime)) AS running_total
FROM sale s
GROUP BY sale_date
ORDER BY sale_date ;

-- Customers Inactive for 60+ Days
SELECT 
  c.name ,
  MAX(s.datetime) AS last_purchase
FROM sale s
JOIN customer c ON s.customer_id = c.id
GROUP BY c.name
HAVING MAX(s.datetime) < CURDATE() - INTERVAL 60 DAY ;

-- Category Sales Contribution %
SELECT 
  cat.category ,
  ROUND(SUM(r.price * r.quantity_saled) * 100.0 / 
    (SELECT SUM(price * quantity_saled) FROM receipt) , 2) AS percent_of_total
FROM category cat
JOIN receipt r ON cat.stock_id = r.stock_id
GROUP BY cat.category
ORDER BY percent_of_total DESC ;

-- Average Basket Size (Items per Receipt)
SELECT 
  AVG(item_count) AS avg_items_per_receipt
FROM (
  SELECT 
    receipt_id ,
    COUNT(*) AS item_count
  FROM receipt
  GROUP BY receipt_id
) AS per_receipt ;

-- Top-Selling Product per Category
WITH ranked_product AS (
  SELECT 
    cat.category ,
    st.name AS product_name ,
    SUM(r.quantity_saled) AS total_qty ,
    RANK() OVER (PARTITION BY cat.category ORDER BY SUM(r.quantity_saled) DESC) AS rnk
  FROM receipt r
  JOIN stock st ON r.stock_id = st.id
  JOIN category cat ON st.id = cat.stock_id
  GROUP BY cat.category , st.name
)
SELECT * 
FROM ranked_product
WHERE rnk = 1 ;

-- Track Price Changes Over Time
SELECT 
  st.name ,
  r.datetime ,
  r.price ,
  LAG(r.price) OVER (PARTITION BY st.name ORDER BY r.datetime) AS previous_price ,
  r.price - LAG(r.price) OVER (PARTITION BY st.name ORDER BY r.datetime) AS price_diff
FROM receipt r
JOIN stock st ON r.stock_id = st.id ;

-- Estimate Profit per Product
SELECT 
  st.name ,
  SUM(r.quantity_saled * (r.price - (st.total_price / NULLIF(st.quantity , 0)))) AS estimated_profit
FROM receipt r
JOIN stock st ON r.stock_id = st.id
GROUP BY st.name
ORDER BY estimated_profit DESC ;

-- Repeat Customers
SELECT 
  c.name ,
  COUNT(DISTINCT s.id) AS sales_count
FROM sale s
JOIN customer c ON s.customer_id = c.id
GROUP BY c.name
HAVING COUNT(DISTINCT s.id) >= 2 ;

-- Avg Days Between Purchases per Customer
WITH purchase AS (
  SELECT 
    customer_id ,
    datetime ,
    LAG(datetime) OVER (PARTITION BY customer_id ORDER BY datetime) AS last_purchase
  FROM sale
)
SELECT 
  customer_id ,
  ROUND(AVG(DATEDIFF(datetime , last_purchase)) , 1) AS avg_days_between
FROM purchase
WHERE last_purchase IS NOT NULL
GROUP BY customer_id ;

-- Most Volatile Products (Price Std Dev)
SELECT 
  st.name ,
  STDDEV(r.price) AS price_std_dev
FROM receipt r
JOIN stock st ON r.stock_id = st.id
GROUP BY st.name
ORDER BY price_std_dev DESC
LIMIT 10 ;