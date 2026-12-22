-- Pytanie 7: Jak klienci płacą i czy przy wyższych kwotach częściej rozkładają płatność na raty?
-- Techniki: CTE, CASE, agregacja z FILTER
WITH zamowienia AS (
  SELECT p.order_id,
         MAX(p.payment_type) FILTER (WHERE p.payment_sequential = 1) AS glowna_metoda,
         MAX(p.payment_installments)                                 AS raty,
         SUM(p.payment_value)                                        AS wartosc
  FROM payments p
  GROUP BY p.order_id
)
SELECT CASE
         WHEN wartosc < 50   THEN '1. do 50 BRL'
         WHEN wartosc < 100  THEN '2. 50-100 BRL'
         WHEN wartosc < 200  THEN '3. 100-200 BRL'
         WHEN wartosc < 500  THEN '4. 200-500 BRL'
         ELSE                     '5. ponad 500 BRL'
       END                                                                   AS przedzial,
       COUNT(*)                                                              AS zamowienia,
       ROUND(100.0 * COUNT(*) FILTER (WHERE glowna_metoda = 'credit_card') / COUNT(*), 1) AS proc_karta,
       ROUND(AVG(raty) FILTER (WHERE glowna_metoda = 'credit_card'), 1)      AS sr_liczba_rat_karta
FROM zamowienia
GROUP BY 1
ORDER BY 1;
