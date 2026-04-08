-- ============================================================================
-- Clinic Management System - Queries (Part B)
-- ============================================================================

-- ============================================================================
-- Question 1: Find the revenue we got from each sales channel in a given year
-- ============================================================================
-- Logic: Group clinic_sales by sales_channel and sum the amount for a specific year
-- Note: Replace 2021 with the desired year

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- ============================================================================
-- Question 2: Find top 10 the most valuable customers for a given year
-- ============================================================================
-- Logic: Group clinic_sales by customer (uid), sum the amount, 
--        and order by total amount in descending order, limit to top 10

SELECT TOP 10
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spending
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY cs.uid, c.name
ORDER BY total_spending DESC;

-- ============================================================================
-- Question 3: Find month wise revenue, expense, profit, status 
--             (profitable / not-profitable) for a given year
-- ============================================================================
-- Logic: Aggregate revenue and expenses by month separately, 
--        then join them to calculate profit and status

WITH monthly_revenue AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
monthly_expenses AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS expenses
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT 
    COALESCE(mr.month, me.month) AS month,
    COALESCE(mr.revenue, 0) AS revenue,
    COALESCE(me.expenses, 0) AS expenses,
    COALESCE(mr.revenue, 0) - COALESCE(me.expenses, 0) AS profit,
    CASE 
        WHEN COALESCE(mr.revenue, 0) - COALESCE(me.expenses, 0) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM monthly_revenue mr
FULL OUTER JOIN monthly_expenses me ON mr.month = me.month
ORDER BY month;

-- ============================================================================
-- Question 4: For each city find the most profitable clinic for a given month
-- ============================================================================
-- Logic: Calculate profit (revenue - expenses) for each clinic per month,
--        then rank and filter for the most profitable one per city

WITH clinic_monthly_profit AS (
    SELECT 
        c.cid,
        c.clinic_name,
        c.city,
        MONTH(cs.datetime) AS month,
        SUM(cs.amount) AS revenue,
        COALESCE(SUM(e.amount), 0) AS expenses,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit,
        ROW_NUMBER() OVER (PARTITION BY c.city, MONTH(cs.datetime) ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount), 0) DESC) AS rank
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid AND YEAR(cs.datetime) = 2021
    LEFT JOIN expenses e ON c.cid = e.cid AND MONTH(e.datetime) = MONTH(cs.datetime) AND YEAR(e.datetime) = 2021
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY c.cid, c.clinic_name, c.city, MONTH(cs.datetime)
)
SELECT 
    city,
    month,
    cid,
    clinic_name,
    revenue,
    expenses,
    profit
FROM clinic_monthly_profit
WHERE rank = 1
ORDER BY city, month;

-- ============================================================================
-- Question 5: For each state find the second least profitable clinic 
--             for a given month
-- ============================================================================
-- Logic: Similar to Q4, calculate profit for each clinic per month,
--        then rank in ascending order (least profitable) and filter for rank = 2

WITH clinic_monthly_profit AS (
    SELECT 
        c.cid,
        c.clinic_name,
        c.state,
        MONTH(cs.datetime) AS month,
        SUM(cs.amount) AS revenue,
        COALESCE(SUM(e.amount), 0) AS expenses,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit,
        ROW_NUMBER() OVER (PARTITION BY c.state, MONTH(cs.datetime) ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount), 0) ASC) AS rank
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid AND YEAR(cs.datetime) = 2021
    LEFT JOIN expenses e ON c.cid = e.cid AND MONTH(e.datetime) = MONTH(cs.datetime) AND YEAR(e.datetime) = 2021
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY c.cid, c.clinic_name, c.state, MONTH(cs.datetime)
)
SELECT 
    state,
    month,
    cid,
    clinic_name,
    revenue,
    expenses,
    profit
FROM clinic_monthly_profit
WHERE rank = 2
ORDER BY state, month;
