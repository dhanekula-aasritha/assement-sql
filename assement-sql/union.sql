WITH item_orders AS (
    SELECT DATE_TRUNC('month', bc.bill_date) AS month,
           bc.item_id,
           SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rank_desc,
           RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rank_asc
    FROM item_orders
)
SELECT month, item_id, total_qty, 'MOST_ORDERED' AS type
FROM ranked
WHERE rank_desc = 1

UNION ALL

SELECT month, item_id, total_qty, 'LEAST_ORDERED' AS type
FROM ranked
WHERE rank_asc = 1;