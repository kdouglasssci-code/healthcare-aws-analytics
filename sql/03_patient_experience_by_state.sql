-- Compares patient experience risk by state.
-- The HAVING clause keeps the output focused on states with at least 10 hospitals.

SELECT
  state,
  COUNT(*) AS hospitals,
  ROUND(AVG(patient_experience_score), 2) AS avg_patient_experience_score,
  SUM(high_patient_experience_risk) AS high_risk_hospitals,
  ROUND(AVG(high_patient_experience_risk) * 100, 2) AS high_risk_rate_percent,
  ROUND(AVG(weighted_avg_readmission_ratio), 4) AS avg_weighted_readmission_ratio
FROM healthcare_analytics.hospital_patient_experience
GROUP BY state
HAVING COUNT(*) >= 10
ORDER BY high_risk_rate_percent DESC, hospitals DESC;
