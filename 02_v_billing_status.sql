CREATE OR REPLACE VIEW sims_demo.v_billing_status AS
SELECT
  c.customer_name,
  p.project_id,
  p.project_name,
  p.contract_value,
  b.bast_date,
  i.invoice_date,
  i.paid_date,
  CASE
    WHEN b.bast_id IS NULL    THEN 'Belum BAST'
    WHEN i.invoice_id IS NULL THEN 'BAST belum ditagih'
    WHEN i.is_paid = FALSE    THEN 'Sudah ditagih'
    ELSE 'Lunas'
  END AS billing_status
FROM sims_demo.projects p
JOIN sims_demo.quotations q   ON p.quotation_id = q.quotation_id
JOIN sims_demo.customers c    ON q.customer_id = c.customer_id
LEFT JOIN sims_demo.bast b    ON p.project_id = b.project_id
LEFT JOIN sims_demo.invoices i ON b.bast_id = i.bast_id;
