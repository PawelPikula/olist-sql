-- Import plików CSV z folderu data/ (uruchom z głównego folderu projektu: psql -d olist -f sql/02_import.sql)
\copy customers            FROM 'data/olist_customers_dataset.csv'            CSV HEADER
\copy sellers              FROM 'data/olist_sellers_dataset.csv'              CSV HEADER
\copy products             FROM 'data/olist_products_dataset.csv'             CSV HEADER
\copy category_translation FROM 'data/product_category_name_translation.csv'  CSV HEADER
\copy orders               FROM 'data/olist_orders_dataset.csv'               CSV HEADER
\copy order_items          FROM 'data/olist_order_items_dataset.csv'          CSV HEADER
\copy payments             FROM 'data/olist_order_payments_dataset.csv'       CSV HEADER
\copy reviews              FROM 'data/olist_order_reviews_dataset.csv'        CSV HEADER

-- Kontrola liczby wierszy
SELECT 'customers' AS tabela, COUNT(*) FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers;
