# QuickSight Dashboard Layout

Use this layout as the build guide for the Amazon QuickSight dashboard.

The finished dashboard uses the Athena-backed dataset in direct-query mode.

## Dashboard Title

Hospital Patient Experience Risk

## Top Row: KPI Tiles

1. Total Hospitals
   - Visual type: KPI
   - Field: `facility_id`
   - Aggregation: count distinct
   - Expected value: 2,690

2. High-Risk Hospitals
   - Visual type: KPI
   - Field: `high_patient_experience_risk`
   - Aggregation: sum
   - Expected value: 702

3. High-Risk Rate
   - Visual type: KPI
   - Field: `high_patient_experience_risk`
   - Aggregation: average
   - Format: percent
   - Expected value: 26.1%

## Main Visual

High-Risk Rate by State

- Visual type: horizontal bar chart
- Y axis: `state`
- Value: `high_patient_experience_risk`
- Aggregation: average
- Format: percent
- Sort: descending by average high-risk rate

## Comparison Visuals

Create a calculated field named `risk_group` so the dashboard uses labels instead of `0` and `1`:

```text
ifelse(
    {high_patient_experience_risk} = 1,
    'High risk',
    'Not high risk'
)
```

Average Patient Experience Score by Risk Group

- Visual type: bar chart
- Dimension: `risk_group`
- Value: `patient_experience_score`
- Aggregation: average
- Format: number, not percent

Weighted Readmission Ratio by Risk Group

- Visual type: bar chart
- Dimension: `risk_group`
- Value: `weighted_avg_readmission_ratio`
- Aggregation: average
- Format: number, not percent
- Suggested precision: two decimals on the axis; two to four decimals in labels/tooltips

## Detail Table

High-Risk Hospital List

- Visual type: table
- Filter: `high_patient_experience_risk = 1`
- Sort: `patient_experience_score` ascending
- Fields:
  - `facility_name`
  - `state`
  - `hospital_type`
  - `hospital_ownership`
  - `patient_experience_score`
  - `hospital_overall_rating`
  - `weighted_avg_readmission_ratio`
  - `total_discharges`

## State Chart Note

The state chart shows top states by high-risk rate. Smaller states can have fewer hospitals, which can make their risk rates look more extreme.

Recommended subtitle:

```text
Top states by risk rate; smaller states may have fewer hospitals
```

Recommended tooltip:

- `facility_id`, count distinct, renamed to `Hospital count`

## Formatting Notes

- Use percent formatting only for `high_patient_experience_risk` when it is averaged as a rate.
- Use number formatting for `patient_experience_score`.
- Use number formatting for `weighted_avg_readmission_ratio`.
- Use `risk_group` labels in comparison charts instead of showing `0` and `1`.

## Screenshots

Finished dashboard screenshots are stored in:

```text
docs/images/quicksight-dashboard-overview.png
docs/images/quicksight-dashboard-detail.png
```

## Local Mockup

Open this file in a browser to see the layout mockup:

```text
dashboard/mock_dashboard_layout.html
```
