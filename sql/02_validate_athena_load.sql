-- Confirms Athena is reading the same row counts produced by the notebook.
-- Expected result: 2,690 hospitals and 702 high-risk hospitals.

SELECT
  COUNT(*) AS hospital_count,
  SUM(high_patient_experience_risk) AS high_risk_hospitals,
  ROUND(AVG(high_patient_experience_risk) * 100, 2) AS high_risk_rate_percent
FROM healthcare_analytics.hospital_patient_experience;
