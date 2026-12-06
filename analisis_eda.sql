-- TP3 BIGQUERY
-- Exploratory Data Analysis (EDA)
-- Dataset: thelook_ecommerce

-- 1. Distribusi status pesanan
SELECT status, COUNT(*) AS jumlah_pesanan
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
ORDER BY jumlah_pesanan DESC;

-- 2. Jumlah pesanan per tahun
SELECT EXTRACT(YEAR FROM created_at) AS tahun,
       COUNT(*) AS jumlah_pesanan
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY tahun
ORDER BY tahun;

-- 3. Jumlah item dalam pesanan
SELECT num_of_item, COUNT(*) AS jumlah_pesanan
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY num_of_item
ORDER BY num_of_item;

-- 4. Rata-rata item berdasarkan status
SELECT status,
       ROUND(AVG(num_of_item), 2) AS rata_rata_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
ORDER BY status;

-- 5. Jumlah pesanan per bulan
SELECT FORMAT_DATE('%Y-%m', DATE(created_at)) AS bulan,
       COUNT(*) AS jumlah_pesanan
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY bulan
ORDER BY bulan;

-- 6. Pemeriksaan ID pesanan
SELECT COUNT(*) AS total_data,
       COUNTIF(order_id IS NULL) AS order_id_kosong,
       COUNT(DISTINCT order_id) AS order_id_unik,
       COUNT(*) - COUNT(DISTINCT order_id) AS data_duplikat
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- 7. Pemeriksaan kesesuaian jumlah item
WITH jumlah_item AS (
  SELECT order_id, COUNT(*) AS item_aktual
  FROM `bigquery-public-data.thelook_ecommerce.order_items`
  GROUP BY order_id
)
SELECT COUNT(*) AS total_pesanan,
       COUNTIF(o.num_of_item != COALESCE(i.item_aktual, 0))
         AS jumlah_tidak_sesuai
FROM `bigquery-public-data.thelook_ecommerce.orders` o
LEFT JOIN jumlah_item i ON o.order_id = i.order_id;

-- 8. Pemeriksaan email duplikat
SELECT LOWER(TRIM(email)) AS email,
       COUNT(*) AS jumlah_akun
FROM `bigquery-public-data.thelook_ecommerce.users`
WHERE email IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1
ORDER BY jumlah_akun DESC;
