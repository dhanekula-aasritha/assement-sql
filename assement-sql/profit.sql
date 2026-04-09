WITH clinic_profit AS (
    SELECT cs.cid,
           DATE_TRUNC('month', cs.datetime) AS month,
           SUM(cs.amount) AS revenue,
           COALESCE(SUM(e.amount), 0) AS expense,
           SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    LEFT JOIN expenses e 
      ON cs.cid = e.cid 
     AND DATE_TRUNC('month', cs.datetime) = DATE_TRUNC('month', e.datetime)
    GROUP BY cs.cid, month
)
SELECT *
FROM clinic_profit
WHERE month = DATE '2021-09-01'
ORDER BY profit DESC
LIMIT 1;