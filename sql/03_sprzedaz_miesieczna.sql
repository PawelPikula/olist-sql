-- Pytanie 1: Jak rosła sprzedaż i jaka była dynamika miesiąc do miesiąca?
-- Techniki: CTE, DATE_TRUNC, funkcja okna LAG
WITH miesiace AS (
  SELECT DATE_TRUNC('month', o.order_purchase_timestamp)::date AS miesiac,
         COUNT(DISTINCT o.order_id)                            AS zamowienia,
         SUM(oi.price)                                         AS przychod
  FROM orders o
  JOIN order_items oi USING (order_id)
  WHERE o.order_status = 'delivered'
  GROUP BY 1
)
SELECT miesiac,
       zamowienia,
       ROUND(przychod) AS przychod_brl,
       ROUND(100.0 * (przychod / LAG(przychod) OVER (ORDER BY miesiac) - 1), 1) AS zmiana_mm_proc
FROM miesiace
WHERE miesiac BETWEEN '2017-01-01' AND '2018-08-01'   -- pełne miesiące z wiarygodną liczbą zamówień
ORDER BY miesiac;
