-- Pytanie 5: Ilu klientów wraca na kolejne zakupy i po jakim czasie?
-- Techniki: CTE, ROW_NUMBER, LEAD, customer_unique_id zamiast customer_id
WITH zakupy AS (
  SELECT c.customer_unique_id,
         o.order_purchase_timestamp,
         ROW_NUMBER() OVER (PARTITION BY c.customer_unique_id ORDER BY o.order_purchase_timestamp) AS nr_zakupu,
         LEAD(o.order_purchase_timestamp) OVER (PARTITION BY c.customer_unique_id ORDER BY o.order_purchase_timestamp) AS nastepny_zakup
  FROM orders o
  JOIN customers c USING (customer_id)
  WHERE o.order_status = 'delivered'
),
klienci AS (
  SELECT customer_unique_id, MAX(nr_zakupu) AS liczba_zakupow
  FROM zakupy
  GROUP BY 1
)
SELECT (SELECT COUNT(*) FROM klienci)                                                        AS klienci,
       (SELECT COUNT(*) FROM klienci WHERE liczba_zakupow > 1)                               AS powracajacy,
       (SELECT ROUND(100.0 * AVG((liczba_zakupow > 1)::int), 1) FROM klienci)                AS proc_powracajacych,
       (SELECT ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (
                 ORDER BY EXTRACT(EPOCH FROM nastepny_zakup - order_purchase_timestamp) / 86400)::numeric)
          FROM zakupy WHERE nr_zakupu = 1 AND nastepny_zakup IS NOT NULL)                    AS mediana_dni_do_2_zakupu;
