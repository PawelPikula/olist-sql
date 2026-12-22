-- Pytanie 2: Które kategorie produktów generują największy przychód i ile kategorii daje 80% sprzedaży?
-- Techniki: CTE, COALESCE, funkcje okna SUM() OVER (), skumulowana suma, RANK
WITH kategorie AS (
  SELECT COALESCE(t.product_category_name_english, 'unknown') AS kategoria,
         SUM(oi.price)                                         AS przychod
  FROM order_items oi
  JOIN orders o              USING (order_id)
  JOIN products p            USING (product_id)
  LEFT JOIN category_translation t USING (product_category_name)
  WHERE o.order_status = 'delivered'
  GROUP BY 1
)
SELECT RANK() OVER (ORDER BY przychod DESC)                                   AS miejsce,
       kategoria,
       ROUND(przychod)                                                        AS przychod_brl,
       ROUND(100 * przychod / SUM(przychod) OVER (), 1)                       AS udzial_proc,
       ROUND(100 * SUM(przychod) OVER (ORDER BY przychod DESC) / SUM(przychod) OVER (), 1) AS udzial_skumulowany_proc
FROM kategorie
ORDER BY przychod DESC;
