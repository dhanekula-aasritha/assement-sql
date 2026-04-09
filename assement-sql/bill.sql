SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i 
  ON bc.item_id = i.item_id
WHERE DATE_TRUNC('month', bc.bill_date) = DATE '2021-10-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;