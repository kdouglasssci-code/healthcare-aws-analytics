-- Looks at whether hospitals flagged as high risk have different readmission patterns.
-- This uses the discharge-weighted readmission fields added during notebook cleanup.

SELECT
  high_patient_experience_risk,
  COUNT(*) AS hospitals,
  ROUND(AVG(patient_experience_score), 2) AS avg_patient_experience_score,
  ROUND(AVG(weighted_avg_readmission_ratio), 4) AS avg_weighted_readmission_ratio,
  ROUND(AVG(weighted_avg_predicted_rate), 2) AS avg_weighted_predicted_readmission_rate,
  ROUND(AVG(weighted_avg_expected_rate), 2) AS avg_weighted_expected_readmission_rate,
  ROUND(AVG(total_discharges), 0) AS avg_total_discharges
FROM healthcare_analytics.hospital_patient_experience
GROUP BY high_patient_experience_risk
ORDER BY high_patient_experience_risk DESC;
