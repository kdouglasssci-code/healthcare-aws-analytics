# Project Summary

## Project

Healthcare AWS Analytics: Patient Experience Risk

## Business Question

Which hospitals appear most at risk for poor patient experience, and what operational or quality indicators are associated with that risk?

## Data

The project uses public CMS hospital quality datasets:

- Hospital General Information
- HCAHPS hospital patient survey data
- FY 2026 Hospital Readmissions Reduction Program data

The final analytical dataset includes hospitals that have both usable HCAHPS patient experience data and readmissions data.

## Method

1. Cleaned raw CMS source files in Python.
2. Preserved hospital `Facility ID` values as text.
3. Created a hospital-level patient experience score from HCAHPS.
4. Aggregated readmission measures to hospital level.
5. Added discharge-weighted readmission features.
6. Flagged hospitals in the bottom quartile of patient experience scores as high risk.
7. Uploaded the cleaned CSV to Amazon S3.
8. Created an Athena external table over the S3 data.
9. Queried the dataset in Athena with reusable SQL files.
10. Built local charts and an Amazon QuickSight dashboard.

## Results

- Final dataset: 2,690 hospitals
- High-risk hospitals: 702
- High-risk rate: 26.1%
- High-risk hospitals had a lower average patient experience score than non-high-risk hospitals.
- High-risk hospitals had a higher average weighted readmission ratio than non-high-risk hospitals.

## Dashboard

The QuickSight dashboard includes:

- KPI cards for total hospitals, high-risk hospitals, and high-risk rate
- State-level high-risk rate bar chart
- Patient experience comparison by risk group
- Weighted readmission ratio comparison by risk group
- High-risk hospital detail table

Dashboard screenshots:

![QuickSight dashboard overview](images/quicksight-dashboard-overview.png)

![QuickSight dashboard detail](images/quicksight-dashboard-detail.png)

## Portfolio Value

This project demonstrates an end-to-end analytics workflow:

- Healthcare data cleaning with Python
- Cloud storage with Amazon S3
- Serverless SQL querying with Amazon Athena
- Dashboarding with Amazon QuickSight
- Clear documentation and reusable SQL assets
