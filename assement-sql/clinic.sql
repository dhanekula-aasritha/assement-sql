WITH clinic_profit AS (
    SELECT c.state,
           cs.cid,
           DATE_TRUNC('month', cs.datetime) AS month,
           SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e 
      ON cs.cid = e.cid 
     AND DATE_TRUNC('month', cs.datetime) = DATE_TRUNC('month', e.datetime)
    GROUP BY c.state, cs.cid, month
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rank
    FROM clinic_profit
    WHERE month = DATE '2021-09-01'
)
SELECT state, cid, profit
FROM ranked
WHERE rank = 2;