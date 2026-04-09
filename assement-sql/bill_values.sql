WITH bill_values AS (
    SELECT b.user_id,
           DATE_TRUNC('month', bc.bill_date) AS month,
           bc.bill_id,
           SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY b.user_id, month, bc.bill_id
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rank
    FROM bill_values
)
SELECT user_id, month, bill_id, bill_amount
FROM ranked
WHERE rank = 2;