SELECT
  customer_name,
  COUNT(*) AS jumlah_proyek,
  SUM(CASE WHEN billing_status = 'BAST belum ditagih' THEN contract_value ELSE 0 END) AS nilai_belum_ditagih,
  SUM(CASE WHEN billing_status = 'Sudah ditagih'      THEN contract_value ELSE 0 END) AS nilai_belum_dibayar
FROM sims_demo.v_billing_status
GROUP BY customer_name
ORDER BY nilai_belum_ditagih DESC;
