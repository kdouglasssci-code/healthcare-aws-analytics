# Healthcare AWS Analytics: Patient Experience Risk

This project analyzes U.S. hospital patient experience risk using public CMS hospital quality datasets. The workflow cleans and combines raw CMS files in Python, uploads the finished analytical dataset to Amazon S3, queries it with Amazon Athena, and saves SQL outputs for portfolio reporting and dashboarding.

## Project Question

Which hospitals appear most at risk for poor patient experience, and what operational or quality indicators are associated with that risk?

The project defines a hospital as high risk when its patient experience score falls in the bottom quartile of the final analytical dataset.

## Tools Used

- Python
- pandas and NumPy
- Jupyter Notebook
- Amazon S3
- Amazon Athena
- Amazon QuickSight
- SQL

## Data Sources

The raw data comes from CMS hospital quality files stored locally in `data/raw/`:

- `Hospital_General_Information.csv`
- `HCAHPS-Hospital.csv`
- `FY_2026_Hospital_Readmissions_Reduction_Program_Hospital.csv`

CMS means Centers for Medicare & Medicaid Services. HCAHPS means Hospital Consumer Assessment of Healthcare Providers and Systems.

Raw CMS CSV files are not committed to the repository because the HCAHPS export is large. See `data/raw/README.md` for the expected local filenames.

## Workflow

1. Load raw CMS hospital datasets.
2. Preserve `Facility ID` values as text so leading zeros are not lost.
3. Create one patient experience score per hospital from HCAHPS.
4. Aggregate readmission measures to hospital level.
5. Add both simple and discharge-weighted readmission features.
6. Merge patient experience, readmissions, and hospital descriptive data.
7. Create the `high_patient_experience_risk` target flag.
8. Save the cleaned modeling dataset locally.
9. Upload the cleaned CSV to Amazon S3.
10. Create an Athena external table over the S3 data.
11. Run SQL queries in Athena and save the query results.
12. Create local dashboard charts from the Athena result files.
13. Build and publish a QuickSight dashboard from the Athena-backed dataset.

## Key Outputs

The cleaned dataset is saved at:

```text
data/processed/hospital_patient_experience_modeling_dataset.csv
```

Final dataset size:

- 2,690 hospitals
- 20 columns
- 702 hospitals flagged as high patient experience risk
- 26.1% high-risk rate

The final dataset includes only hospitals with both usable HCAHPS patient experience data and readmissions data.

## Athena SQL Queries

SQL files are stored in `sql/`:

| File | Purpose |
|---|---|
| `01_create_athena_table.sql` | Creates the Athena database and external table over the S3 CSV |
| `02_validate_athena_load.sql` | Confirms Athena reads 2,690 hospitals and 702 high-risk hospitals |
| `03_patient_experience_by_state.sql` | Compares patient experience risk by state |
| `04_patient_experience_by_hospital_type.sql` | Summarizes risk by hospital type |
| `05_readmissions_vs_patient_experience.sql` | Compares readmission metrics for high-risk vs non-high-risk hospitals |
| `06_high_risk_hospital_list.sql` | Lists specific hospitals flagged as high risk |

Athena result CSVs are saved in:

```text
data/athena_results/
```

Local dashboard charts are created in:

```text
dashboard/
```

QuickSight dashboard screenshots are saved in:

```text
docs/images/
```

## QuickSight Dashboard

The final dashboard was built in Amazon QuickSight using the Athena table as a direct-query dataset.

![QuickSight dashboard overview](docs/images/quicksight-dashboard-overview.png)

![QuickSight dashboard detail](docs/images/quicksight-dashboard-detail.png)

## Sample Findings

The Athena validation query matched the notebook output:

| Metric | Value |
|---|---:|
| Hospitals | 2,690 |
| High-risk hospitals | 702 |
| High-risk rate | 26.1% |

Top states by high-risk rate among states with at least 10 hospitals:

| State | Hospitals | Avg patient experience score | High-risk hospitals | High-risk rate |
|---|---:|---:|---:|---:|
| CT | 25 | 86.20 | 13 | 52.00% |
| NY | 123 | 85.14 | 56 | 45.53% |
| MD | 40 | 86.00 | 18 | 45.00% |
| FL | 158 | 85.88 | 70 | 44.30% |
| NM | 21 | 85.57 | 9 | 42.86% |

High-risk hospitals had lower average patient experience scores and higher weighted readmission ratios than non-high-risk hospitals:

| Risk flag | Hospitals | Avg patient experience score | Avg weighted readmission ratio |
|---:|---:|---:|---:|
| 1 | 702 | 82.86 | 1.0219 |
| 0 | 1,988 | 88.91 | 0.9973 |

## Project Structure

```text
.
├── data/
│   ├── athena_results/
│   ├── processed/
│   └── raw/
├── dashboard/
│   ├── avg_patient_experience_by_risk_group.png
│   ├── mock_dashboard_layout.html
│   ├── top_states_by_high_risk_rate.png
│   └── weighted_readmission_ratio_by_risk_group.png
├── docs/
│   ├── images/
│   ├── github_publish_checklist.md
│   ├── project_summary.md
│   └── quicksight_dashboard_layout.md
├── notebooks/
│   ├── 01_exploration_portfolio_ready.ipynb
│   └── 02_dashboard_charts.ipynb
├── sql/
│   ├── 01_create_athena_table.sql
│   ├── 02_validate_athena_load.sql
│   ├── 03_patient_experience_by_state.sql
│   ├── 04_patient_experience_by_hospital_type.sql
│   ├── 05_readmissions_vs_patient_experience.sql
│   └── 06_high_risk_hospital_list.sql
├── requirements.txt
└── README.md
```

## How To Run Locally

Install dependencies:

```bash
pip install -r requirements.txt
```

Open and run the notebook:

```text
notebooks/01_exploration_portfolio_ready.ipynb
```

The notebook creates:

```text
data/processed/hospital_patient_experience_modeling_dataset.csv
```

After downloading Athena query results, run the dashboard notebook:

```text
notebooks/02_dashboard_charts.ipynb
```

This notebook creates chart PNGs in:

```text
dashboard/
```

## AWS Setup Summary

The cleaned CSV was uploaded to Amazon S3 under a `processed/` prefix. Athena query results were written to a separate `athena-results/` prefix.

In Athena:

1. Set the query result location to the S3 `athena-results/` prefix.
2. Run `sql/01_create_athena_table.sql`.
3. Run `sql/02_validate_athena_load.sql`.
4. Run the remaining analysis queries.
5. Download result CSVs into `data/athena_results/`.

The Athena table uses `OpenCSVSerde` to read the CSV and includes the table property `use.null.for.invalid.data=true` so blank numeric fields are treated as `NULL`.

## QuickSight Setup Summary

In QuickSight:

1. Granted QuickSight access to Athena and the S3 bucket.
2. Created an Athena data source in the same AWS region as the Athena table.
3. Selected the `healthcare_analytics.hospital_patient_experience` table.
4. Published the dataset using direct query.
5. Built KPI, bar chart, and table visuals.
6. Published the dashboard.

The dashboard layout is documented in:

```text
docs/quicksight_dashboard_layout.md
```

GitHub publishing notes are documented in:

```text
docs/github_publish_checklist.md
```

## Future Improvements

- Add a machine learning notebook to predict `high_patient_experience_risk`.
- Add calculated fields for more dashboard-friendly labels and state sample-size filtering.
- Add more visuals comparing patient experience, readmissions, survey response rate, and hospital overall rating.
