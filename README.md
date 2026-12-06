# TP3 BigQuery – AI Problem Framing

## Deskripsi
Repository ini dibuat untuk memenuhi tugas TP3 mata kuliah AI Problem Framing dan BigQuery. Tugas ini mencakup Problem Framing Canvas, Exploratory Data Analysis (EDA), dan Data Readiness Assessment menggunakan dataset dari Google BigQuery.

## Dataset
- Nama dataset: `thelook_ecommerce`
- Sumber: Google BigQuery Public Dataset
- Project: `bigquery-public-data`

## Tugas 1 – Problem Framing Canvas

### Studi Kasus
UMKM Kuliner – Warung Nasi Goreng di Medan.

### Deskripsi
Tugas ini membahas permasalahan penjualan harian Warung Nasi Goreng di Medan yang tidak stabil. Pemilik usaha belum mengetahui pola penjualan untuk merencanakan stok bahan dan promosi.

Solusi yang dirancang menggunakan pendekatan Artificial Intelligence (AI), yaitu regresi untuk memprediksi jumlah porsi nasi goreng yang terjual setiap hari berdasarkan riwayat transaksi, tanggal atau hari, menu, dan penjualan sebelumnya.

### Tujuan
Meningkatkan rata-rata penjualan harian sebesar 15% dalam 90 hari melalui keputusan stok dan promosi berbasis data transaksi.

### Kesimpulan
Prediksi penjualan dapat membantu pemilik warung merencanakan stok dan promosi berdasarkan data transaksi sehingga keputusan usaha menjadi lebih terarah.

## Tugas 2 – Exploratory Data Analysis (EDA)

Analisis dilakukan menggunakan dataset `thelook_ecommerce` di Google BigQuery untuk mengetahui:

1. Distribusi status pesanan.
2. Jumlah pesanan berdasarkan tahun.
3. Jumlah item dalam pesanan.
4. Rata-rata item berdasarkan status pesanan.
5. Jumlah pesanan berdasarkan bulan.
6. Pemeriksaan kualitas data dan email duplikat.

## Tugas 3 – Data Readiness Assessment 5C+1

Penilaian kesiapan data dilakukan menggunakan enam dimensi:

- Complete
- Consistent
- Correct
- Current
- Compliant
- Contextual

Skor penilaian awal: **26/30**.

## File Repository
- `analisis_eda.sql` – Kumpulan query SQL untuk analisis dan pemeriksaan kualitas data.
- `Problem Framing Canvas Usaha Nasi Goreng.pdf` – Dokumen Problem Framing Canvas Tugas 1.
- `Laporan_TP3_BigQuery Tugas 2 dan 3.pdf` – Laporan hasil analisis EDA dan Data Readiness Assessment.

## Anggota Kelompok
1. Rachel Clarita Oktaviana Br. Silaban
2. Sola Vide Br Surbakti
3. Putri DelimaYanti Sumbayak
