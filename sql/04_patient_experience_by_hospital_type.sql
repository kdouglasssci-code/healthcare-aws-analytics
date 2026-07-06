-- Summarizes patient experience risk by hospital type.
-- This helps identify whether certain facility categories have higher risk rates.

SELECT
  hospital_type,
  COUNT(*) AS hospitals,
  ROUND(AVG(patient_experience_score), 2) AS avg_patient_experience_score,
  SUM(high_patient_experience_risk) AS high_risk_hospitals,
  ROUND(AVG(high_patient_experience_risk) * 100, 2) AS high_risk_rate_percent,
  ROUND(AVG(hospital_overall_rating), 2) AS avg_hospital_overall_rating
FROM healthcare_analytics.hospital_patient_experience
GROUP BY hospital_type
ORDER BY high_risk_rate_percent DESC, hospitals DESC;
