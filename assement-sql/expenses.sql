WITH revenue AS (
    SELECT DATE_TRUNC('month', datetime) AS month,
           SUM(amount) AS revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY month
),
expenses_cte AS (
    SELECT DATE_TRUNC('month', datetime) AS month,
           SUM(amount) AS expense
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY month
)
SELECT r.month,
       r.revenue,
       COALESCE(e.expense, 0) AS expense,
       (r.revenue - COALESCE(e.expense, 0)) AS profit,
       CASE 
           WHEN (r.revenue - COALESCE(e.expense, 0)) > 0 THEN 'PROFITABLE'
           ELSE 'NOT_PROFITABLE'
       END AS status
FROM revenue r
LEFT JOIN expenses_cte e ON r.month = e.month;