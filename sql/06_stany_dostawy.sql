-- Pytanie 4: W których stanach Brazylii dostawy trwają najdłużej i najczęściej się spóźniają?
-- Techniki: CTE, agregacja z FILTER, HAVING, DENSE_RANK
WITH stany AS (
  SELECT c.customer_state AS stan,
         COUNT(*) AS zamowienia,
         AVG(EXTRACT(EPOCH FROM o.order_delivered_customer_date - o.order_purchase_timestamp) / 86400) AS sr_dni_dostawy,
         100.0 * COUNT(*) FILTER (WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date) / COUNT(*) AS proc_spoznionych
  FROM orders o
  JOIN customers c USING (customer_id)
  WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL
  GROUP BY c.customer_state
  HAVING COUNT(*) >= 300
)
SELECT DENSE_RANK() OVER (ORDER BY proc_spoznionych DESC) AS miejsce,
       stan, zamowienia,
       ROUND(sr_dni_dostawy, 1)   AS sr_dni_dostawy,
       ROUND(proc_spoznionych, 1) AS proc_spoznionych
FROM stany
ORDER BY proc_spoznionych DESC;
