CREATE OR REPLACE TABLE sims_demo.customers AS
SELECT * FROM UNNEST(ARRAY<STRUCT<customer_id STRING, customer_name STRING, industry STRING, city STRING>>[
  ('C01', 'Bank Maju', 'Bank', 'Jakarta'),
  ('C02', 'PT Pabrik Sejahtera', 'Manufaktur', 'Bekasi'),
  ('C03', 'Dinas Kominfo Kota Damai', 'Pemerintah', 'Bandung')
]);

CREATE OR REPLACE TABLE sims_demo.quotations AS
SELECT * FROM UNNEST(ARRAY<STRUCT<quotation_id STRING, customer_id STRING, quotation_date DATE, amount NUMERIC, status STRING>>[
  ('Q01', 'C01', DATE '2026-08-01', 100000000, 'Accepted'),
  ('Q02', 'C01', DATE '2026-08-15',  50000000, 'Accepted'),
  ('Q03', 'C02', DATE '2026-09-01', 200000000, 'Accepted'),
  ('Q04', 'C02', DATE '2026-09-10',  75000000, 'Rejected'),
  ('Q05', 'C03', DATE '2026-09-20', 120000000, 'Accepted'),
  ('Q06', 'C03', DATE '2026-10-01',  80000000, 'Accepted')
]);

CREATE OR REPLACE TABLE sims_demo.projects AS
SELECT * FROM UNNEST(ARRAY<STRUCT<project_id STRING, quotation_id STRING, project_name STRING, start_date DATE, contract_value NUMERIC>>[
  ('P01', 'Q01', 'Instalasi jaringan kantor pusat', DATE '2026-08-10', 100000000),
  ('P02', 'Q02', 'Upgrade firewall cabang',         DATE '2026-08-25',  50000000),
  ('P03', 'Q03', 'Pengadaan server pabrik',         DATE '2026-09-10', 200000000),
  ('P04', 'Q05', 'Data center mini dinas',          DATE '2026-10-01', 120000000),
  ('P05', 'Q06', 'Wi-Fi publik taman kota',         DATE '2026-10-15',  80000000)
]);

CREATE OR REPLACE TABLE sims_demo.bast AS
SELECT * FROM UNNEST(ARRAY<STRUCT<bast_id STRING, project_id STRING, bast_date DATE, signed_by STRING>>[
  ('B01', 'P01', DATE '2026-10-20', 'Budi (IT Manager Bank Maju)'),
  ('B02', 'P02', DATE '2026-11-10', 'Budi (IT Manager Bank Maju)'),
  ('B03', 'P03', DATE '2026-11-25', 'Sari (Plant Manager)'),
  ('B04', 'P04', DATE '2026-11-28', 'Andi (Kabid TIK)')
]);

CREATE OR REPLACE TABLE sims_demo.invoices AS
SELECT * FROM UNNEST(ARRAY<STRUCT<invoice_id STRING, bast_id STRING, invoice_date DATE, amount NUMERIC, is_paid BOOL, paid_date DATE>>[
  ('I01', 'B01', DATE '2026-10-25', 100000000, TRUE,  DATE '2026-11-15'),
  ('I02', 'B02', DATE '2026-11-12',  50000000, FALSE, NULL)
]);
