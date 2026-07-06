-- Lists hospitals flagged as high risk for poor patient experience.
-- Useful for reviewing specific hospitals behind the aggregate patterns.

SELECT
  facility_id,
  facility_name,
  state,
  hospital_type,
  hospital_ownership,
  patient_experience_score,
  hospital_overall_rating,
  weighted_avg_readmission_ratio,
  total_discharges
FROM healthcare_analytics.hospital_patient_experience
WHERE high_patient_experience_risk = 1
ORDER BY patient_experience_score ASC, weighted_avg_readmission_ratio DESC
LIMIT 50;
