
SELECT 
    u.user_id,
    b.room_no
FROM users u
LEFT JOIN bookings b ON u.user_id = b.user_id
WHERE (u.user_id, b.booking_date) IN (
    SELECT user_id, MAX(booking_date)
    FROM bookings
    GROUP BY user_id
)
ORDER BY u.user_id;



SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(b.booking_date) = 2021 
  AND MONTH(b.booking_date) = 11
GROUP BY b.booking_id
ORDER BY b.booking_id;


SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021 
  AND MONTH(bc.bill_date) = 10
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY bill_amount DESC;



-- Most ordered item per month
WITH monthly_items AS (
    SELECT 
        YEAR(bc.bill_date) AS year,
        MONTH(bc.bill_date) AS month,
        i.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity,
        ROW_NUMBER() OVER (PARTITION BY MONTH(bc.bill_date) ORDER BY SUM(bc.item_quantity) DESC) AS rank_desc,
        ROW_NUMBER() OVER (PARTITION BY MONTH(bc.bill_date) ORDER BY SUM(bc.item_quantity) ASC) AS rank_asc
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_id, i.item_name
)
SELECT 
    year,
    month,
    'Most Ordered' AS item_type,
    item_id,
    item_name,
    total_quantity
FROM monthly_items
WHERE rank_desc = 1

UNION ALL

SELECT 
    year,
    month,
    'Least Ordered' AS item_type,
    item_id,
    item_name,
    total_quantity
FROM monthly_items
WHERE rank_asc = 1
ORDER BY month, item_type;


WITH customer_monthly_bills AS (
    SELECT 
        b.user_id,
        MONTH(bc.bill_date) AS month,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount,
        ROW_NUMBER() OVER (PARTITION BY MONTH(bc.bill_date) ORDER BY SUM(bc.item_quantity * i.item_rate) DESC) AS bill_rank
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY b.user_id, MONTH(bc.bill_date)
)
SELECT 
    month,
    user_id,
    bill_amount
FROM customer_monthly_bills
WHERE bill_rank = 2
ORDER BY month, bill_amount DESC;
