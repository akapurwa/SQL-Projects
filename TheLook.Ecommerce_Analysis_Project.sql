/*Project: thelook eCommerce SQL Analysis
Dataset: bigquery-public-data.thelook_ecommerce

Assignment 1: 
1. Analisis Produk
Tim Product ingin mengetahui karakteristik produk yang dijual. Tampilkan nama produk,
kategori, department, merek, dan harga retail dari tabel products. Batasi hasil menjadi 20
produk pertama.
*/

select
  name,
  category,
  department,
  brand,
  retail_price
from bigquery-public-data.thelook_ecommerce.products
limit 20
;

/*
Assignment 2:
2. Identifikasi Produk Premium
Tim Marketing ingin menyiapkan kampanye untuk produk premium. Cari produk dengan
retail_price di atas 100. Tampilkan nama produk, kategori, merek, dan harga retail, lalu
urutkan dari harga tertinggi ke terendah. 
*/

select
  name,
  category,
  department,
  brand,
  retail_price
from `bigquery-public-data.thelook_ecommerce.products`
where retail_price > 100
order by retail_price desc
;

/* 
Assignment 3:
3. Evaluasi Kategori Produk
Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah
produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk
terbesar.
*/

select 
  category,
  count (*) as total_products
from `bigquery-public-data.thelook_ecommerce.products`
group by category
order by total_products desc
;

/*
Assignment 4:
Tim CRM ingin melihat pelanggan yang melakukan pemesanan. Gabungkan tabel users dan
orders untuk menampilkan ID pesanan, status pesanan, tanggal pesanan dibuat, serta nama
depan dan nama belakang pelanggan.
*/

select
  o.order_id, 
  o.status, 
  o.created_at, 
  u.first_name, 
  u.last_name
from `bigquery-public-data.thelook_ecommerce.orders` as o
inner join `bigquery-public-data.thelook_ecommerce.users` as u
on o.user_id = u.id
;

/* 
Assignment 5:
5. Analisis Penjualan per Kategori
Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. Gabungkan
tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori.
Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar. Gunakan
order_items.sale_price sebagai nilai transaksi per item.
*/

select 
  p.category,
  round (sum (o.sale_price),2) as total_sales
from `bigquery-public-data.thelook_ecommerce.products` as p
inner join `bigquery-public-data.thelook_ecommerce.order_items` as o
on p.id = o.product_id
group by p.category
order by total_sales desc
;
