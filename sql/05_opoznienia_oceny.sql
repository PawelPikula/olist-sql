-- Pytanie 3: Jak opóźnienie dostawy wpływa na ocenę klienta?
-- Techniki: CTE, CASE, EXTRACT, agregacja z FILTER
WITH dostawy AS (
  SELECT o.order_id,
         r.review_score,
         EXTRACT(DAY FROM o.order_delivered_customer_date - o.order_estimated_delivery_date) AS dni_opoznienia
  FROM orders o
  JOIN reviews r USING (order_id)
  WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
)
SELECT CASE
         WHEN dni_opoznienia <= 0  THEN '1. na czas lub wcześniej'
         WHEN dni_opoznienia <= 3  THEN '2. spóźnione 1-3 dni'
         WHEN dni_opoznienia <= 7  THEN '3. spóźnione 4-7 dni'
         ELSE                           '4. spóźnione ponad 7 dni'
       END                                                        AS grupa,
       COUNT(*)                                                   AS zamowienia,
       ROUND(AVG(review_score), 2)                                AS srednia_ocena,
       ROUND(100.0 * COUNT(*) FILTER (WHERE review_score = 1) / COUNT(*), 1) AS proc_ocen_1
FROM dostawy
GROUP BY 1
ORDER BY 1;
