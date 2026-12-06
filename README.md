# thelook eCommerce SQL Data Analysis

## Tujuan Project
Project ini bertujuan untuk mengeksplorasi karakteristik katalog produk, aktivitas pemesanan pelanggan, serta performa penjualan per kategori pada platform e-commerce menggunakan SQL di Google BigQuery. Hasil analisis ini disusun untuk membantu tim Product, CRM, dan Manajemen Bisnis memahami struktur katalog serta nilai penjualan tiap kategori.

## Dataset
Analisis ini menggunakan dataset publik **`bigquery-public-data.thelook_ecommerce`** di Google BigQuery, mencakup 26 kategori produk pada tabel utama berikut:
- **`products`**: Data katalog produk (`id`, `name`, `category`, `department`, `brand`, `retail_price`).
- **`orders`**: Data transaksi pesanan pelanggan (`order_id`, `user_id`, `status`, `created_at`).
- **`users`**: Data profil pelanggan (`id`, `first_name`, `last_name`).
- **`order_items`**: Data item terjual per pesanan beserta nilai transaksi aktual (`product_id`, `sale_price`).

## Pertanyaan Bisnis
1. **Karakteristik Produk:** Bagaimana gambaran atribut produk (nama, kategori, department, brand, dan harga retail) pada 20 data awal di tabel `products`?
2. **Jumlah Produk per Kategori:** Berapa jumlah produk pada masing-masing kategori di tabel `products`?
3. **Evaluasi Kategori Produk Terbanyak:** Kategori mana saja yang memiliki jumlah produk terbanyak hingga paling sedikit?
4. **Pelanggan yang Melakukan Pemesanan:** Siapa saja pelanggan yang memiliki pesanan beserta ID pesanan, status pesanan, dan tanggal pembuatannya?
5. **Analisis Penjualan per Kategori:** Kategori produk mana yang menyumbang total nilai penjualan (`sale_price`) terbesar hingga terkecil?

## Business Insights

1. **Kategori dengan Jumlah Produk Terbanyak (Hasil Soal 3):**  
   Dari 26 kategori pada tabel `products`, jumlah produk paling banyak berada pada **Intimates** (2.363 produk), diikuti **Jeans** (1.999 produk) dan **Tops & Tees** (1.868 produk). Sementara itu, kategori dengan jumlah produk paling sedikit adalah **Clothing Sets** (37 produk) dan **Jumpsuits & Rompers** (162 produk). Data ini membantu tim Product melihat kategori mana yang paling banyak memiliki daftar produk di katalog.

   ![Chart Jumlah Produk per Kategori](assets/total_products%20by%20category.png)
   
3. **Kontribusi Nilai Penjualan Terbesar per Kategori:**  
   Berdasarkan akumulasi `sale_price` dari gabungan tabel `products` dan `order_items`, **Outerwear & Coats** menjadi penyumbang nilai penjualan terbesar (**$1,280,908.68**), diikuti **Jeans** (**$1,252,910.10**) dan **Sweaters** (**$849,924.19**), sedangkan **Clothing Sets** berada di posisi terendah (**$18,361.97**). Temuan ini memberikan gambaran bagi tim bisnis mengenai kategori mana yang menjadi penggerak utama nilai transaksi sehingga dapat diprioritaskan dalam strategi promosi dan ketersediaan stok.

   ![Chart Total Penjualan per Kategori](assets/total_sales%20by%20category.png)

## Struktur Repository
- [Query](thelook_ecommerce_project_1.sql) — Berisi seluruh query SQL untuk Assignment 1 sampai Assignment 5.
- `README.md` — Dokumentasi tujuan project, dataset, pertanyaan bisnis, dan insight analisis.
