# BAST → Billing Status di BigQuery

Prototipe kecil untuk melacak status penagihan proyek, dari penawaran harga sampai pembayaran, menggunakan Google BigQuery.

## Masalah
Di perusahaan system integrator, invoice baru boleh dibuat setelah klien menandatangani BAST (Berita Acara Serah Terima). Kalau statusnya tidak dipantau, bisa ada proyek yang BAST-nya sudah ada tapi belum ditagih, sehingga uang perusahaan tertahan. Prototipe ini membantu Finance melihat status setiap proyek dan nilai yang belum ditagih per customer.

## Alur data
customer → quotation → project → BAST → invoice → lunas

| Tabel | Primary key | Foreign key | Isi |
|---|---|---|---|
| customers | customer_id | – | Data klien |
| quotations | quotation_id | customer_id | Penawaran harga dan statusnya |
| projects | project_id | quotation_id | Proyek dari penawaran yang diterima |
| bast | bast_id | project_id | Tanggal serah terima dan penanda tangan |
| invoices | invoice_id | bast_id | Tagihan dan status pembayaran |

Setiap informasi disimpan di satu tabel saja (normalisasi), lalu disambungkan lewat ID dengan JOIN.

## Logika status
View `v_billing_status` menentukan status setiap proyek:

| Kondisi | Status |
|---|---|
| Belum ada BAST | Belum BAST |
| Ada BAST, belum ada invoice | BAST belum ditagih |
| Ada invoice, belum dibayar | Sudah ditagih |
| Invoice sudah dibayar | Lunas |

- BAST dan invoice digabung dengan `LEFT JOIN`, supaya proyek yang belum punya BAST atau invoice tetap muncul (nilainya NULL).
- `CASE WHEN` mengikuti urutan alur bisnis. Kalau pengecekan invoice ditaruh paling atas, proyek tanpa BAST akan salah diberi label "BAST belum ditagih".

## Hasil
Data contoh berisi 3 customer dan 5 proyek, dan disusun supaya keempat status muncul. Dengan begitu hasil view bisa dicek terhadap jawaban yang sudah diketahui.

- Total nilai **BAST belum ditagih: Rp320 juta** (PT Pabrik Sejahtera Rp200 juta, Dinas Kominfo Kota Damai Rp120 juta). Ini uang yang tertahan karena proses internal.
- Total nilai **sudah ditagih tapi belum dibayar: Rp50 juta** (Bank Maju). Ini perlu dikejar ke customer.

(screenshot hasil query)

## File
- `01_create_tables.sql`: membuat 5 tabel beserta data contoh
- `02_v_billing_status.sql`: view status penagihan
- `03_summary_per_customer.sql`: ringkasan nilai per customer

## Catatan teknis
- Dijalankan di BigQuery sandbox (gratis), region `asia-southeast2` (Jakarta).
- Sandbox tidak mendukung `INSERT`, jadi tabel dibuat dengan `CREATE TABLE ... AS SELECT`.

## Pengembangan berikutnya
- API dengan Cloud Run supaya status bisa diakses aplikasi lain
- IAM / authorized view supaya Finance hanya bisa membaca view, bukan tabel mentah
- Generator data dummy (Python Faker) untuk menguji dengan data yang lebih besar# bast-billing-status-bigquery
