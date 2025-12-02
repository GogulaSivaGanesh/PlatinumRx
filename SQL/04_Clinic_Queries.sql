-- B1. Revenue from each sales channel for a given year
SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021  -- Change year as needed
GROUP BY sales_channel;


-- B2. Top 10 most valuable customers of a given year
SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


-- B3. Month-wise revenue, expense, profit & status

WITH rev AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY month
),
exp AS (
    SELECT
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY month
)
SELECT 
    r.month,
    r.revenue,
    e.expense,
    (r.revenue - e.expense) AS profit,
    CASE WHEN (r.revenue - e.expense) > 0 THEN 'Profitable'
         ELSE 'Not Profitable'
    END AS status
FROM rev r
LEFT JOIN exp e USING(month);

-- B4. For each city, find the most profitable clinic for a given month
WITH sale_monthly AS (
    SELECT 
        c.cid,
        c.city,
        DATE_FORMAT(s.datetime, '%Y-%m') AS month,
        SUM(s.amount) AS revenue
    FROM clinics c
    JOIN clinic_sales s ON c.cid = s.cid
    WHERE YEAR(s.datetime) = 2021
    GROUP BY c.cid, c.city, DATE_FORMAT(s.datetime, '%Y-%m')
),
expense_monthly AS (
    SELECT
        e.cid,
        DATE_FORMAT(e.datetime, '%Y-%m') AS month,
        SUM(e.amount) AS expense
    FROM expenses e
    WHERE YEAR(e.datetime) = 2021
    GROUP BY e.cid, DATE_FORMAT(e.datetime, '%Y-%m')
),
profit_calc AS (
    SELECT
        sm.city,
        sm.cid,
        sm.month,
        sm.revenue - COALESCE(em.expense, 0) AS profit
    FROM sale_monthly sm
    LEFT JOIN expense_monthly em
        ON sm.cid = em.cid AND sm.month = em.month
),
ranked AS (
    SELECT 
        *,
        RANK() OVER (PARTITION BY city, month ORDER BY profit DESC) AS rn
    FROM profit_calc
)
SELECT city, month, cid, profit
FROM ranked
WHERE rn = 1;


-- B5. For each state, find the second least profitable clinic for a given month

WITH sale_monthly AS (
    SELECT 
        c.cid,
        c.state,
        DATE_FORMAT(s.datetime, '%Y-%m') AS month,
        SUM(s.amount) AS revenue
    FROM clinics c
    JOIN clinic_sales s ON c.cid = s.cid
    WHERE YEAR(s.datetime) = 2021
    GROUP BY c.cid, c.state, DATE_FORMAT(s.datetime, '%Y-%m')
),
expense_monthly AS (
    SELECT
        e.cid,
        DATE_FORMAT(e.datetime, '%Y-%m') AS month,
        SUM(e.amount) AS expense
    FROM expenses e
    WHERE YEAR(e.datetime) = 2021
    GROUP BY e.cid, DATE_FORMAT(e.datetime, '%Y-%m')
),
profit_calc AS (
    SELECT
        sm.state,
        sm.cid,
        sm.month,
        sm.revenue - COALESCE(em.expense, 0) AS profit
    FROM sale_monthly sm
    LEFT JOIN expense_monthly em
        ON sm.cid = em.cid AND sm.month = em.month
),
ranked AS (
    SELECT 
        *,
        DENSE_RANK() OVER (PARTITION BY state, month ORDER BY profit ASC) AS rn
    FROM profit_calc
)
SELECT state, month, cid, profit
FROM ranked
WHERE rn = 2;
