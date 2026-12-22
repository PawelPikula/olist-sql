-- Pytanie 6: Jak bardzo przychód jest skoncentrowany u największych sprzedawców?
-- Techniki: CTE, NTILE, funkcje okna
WITH sprzedawcy AS (
  SELECT oi.seller_id, SUM(oi.price) AS przychod
  FROM order_items oi
  JOIN orders o USING (order_id)
  WHERE o.order_status = 'delivered'
  GROUP BY 1
),
grupy AS (
  SELECT przychod, NTILE(10) OVER (ORDER BY przychod DESC) AS decyl
  FROM sprzedawcy
)
SELECT decyl,
       COUNT(*)                                              AS sprzedawcy,
       ROUND(SUM(przychod))                                  AS przychod_brl,
       ROUND(100 * SUM(przychod) / SUM(SUM(przychod)) OVER (), 1) AS udzial_proc
FROM grupy
GROUP BY decyl
ORDER BY decyl;
