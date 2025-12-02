--  A1. For every user, get user_id and their last booked room_no

SELECT 
    u.user_id,
    b.room_no
FROM users u
JOIN bookings b 
    ON u.user_id = b.user_id
WHERE b.booking_date = (
        SELECT MAX(b2.booking_date)
        FROM bookings b2
        WHERE b2.user_id = u.user_id
    );

-- A2. Get booking_id and total billing amount for every booking in November 2021

SELECT 
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
WHERE DATE(bc.bill_date) BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY bc.booking_id;


-- A3. Get bill_id and bill amount of all bills in October 2021 having bill amount > 1000

SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
WHERE DATE(bc.bill_date) BETWEEN '2021-10-01' AND '2021-10-31'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


-- A4. Determine the most and least ordered item of each month in 2021

WITH monthly_totals AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS qty
    FROM booking_commercials bc
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked AS (
    SELECT
        month,
        item_id,
        qty,
        RANK() OVER (PARTITION BY month ORDER BY qty DESC) AS most_rank,
        RANK() OVER (PARTITION BY month ORDER BY qty ASC) AS least_rank
    FROM monthly_totals
)
SELECT 
    month,
    item_id,
    qty,
    CASE WHEN most_rank = 1 THEN 'MOST ORDERED' END AS status
FROM ranked
WHERE most_rank = 1

UNION ALL

SELECT
    month,
    item_id,
    qty,
    CASE WHEN least_rank = 1 THEN 'LEAST ORDERED' END AS status
FROM ranked
WHERE least_rank = 1;


-- A5. Find customers with the second-highest bill value for each month of 2021

WITH bill_totals AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        b.user_id,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, bc.bill_id, b.user_id
),
ranked AS (
    SELECT
        month,
        user_id,
        bill_id,
        bill_amount,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rnk
    FROM bill_totals
)
SELECT 
    month,
    user_id,
    bill_id,
    bill_amount
FROM ranked
WHERE rnk = 2;
