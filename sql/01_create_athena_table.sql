-- Creates the Athena database and external table for the cleaned hospital dataset.
-- Run the CREATE DATABASE statement first, then run the CREATE EXTERNAL TABLE statement.

CREATE DATABASE IF NOT EXISTS healthcare_analytics;

CREATE EXTERNAL TABLE IF NOT EXISTS healthcare_analytics.hospital_patient_experience (
  facility_id string,
  patient_experience_score double,
  completed_surveys double,
  survey_response_rate double,
  readmission_measure_count int,
  avg_readmission_ratio double,
  max_readmission_ratio double,
  weighted_avg_readmission_ratio double,
  avg_predicted_rate double,
  weighted_avg_predicted_rate double,
  avg_expected_rate double,
  weighted_avg_expected_rate double,
  total_discharges double,
  facility_name string,
  state string,
  hospital_type string,
  hospital_ownership string,
  emergency_services string,
  hospital_overall_rating double,
  high_patient_experience_risk int
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
  'separatorChar' = ',',
  'quoteChar' = '"',
  'escapeChar' = '\\'
)
STORED AS TEXTFILE
LOCATION 's3://healthcare-analytics-katherine-2026-674963338468-us-east-2-an/processed/'
TBLPROPERTIES (
  'skip.header.line.count'='1',
  'use.null.for.invalid.data'='true'
);
