# Customer Segmentation & Marketing Analytics System

End-to-end customer analytics solution to identify purchasing patterns, segment customers by behavior, and analyze CLV, retention, and campaign performance.

## Tech Stack
Python, SQL, Tableau, Scikit-learn

## Project Structure
```
data/        - raw datasets (customers, transactions, campaigns)
sql/         - SQL scripts for customer, CLV, and retention analysis
notebooks/   - Python notebooks for segmentation and CLV modeling
tableau/     - dashboard build guide
reports/     - analysis and insights reports
screenshots/ - dashboard previews
```

## Workflow
1. Run SQL scripts in `sql/` for exploratory analysis.
2. Run `notebooks/01_customer_segmentation.ipynb` to generate customer segments.
3. Run `notebooks/02_clv_analysis.ipynb` to compute CLV metrics.
4. Build Tableau dashboards following `tableau/dashboard_guide.md`.
5. Review findings in `reports/`.

## Setup
```bash
pip install -r requirements.txt
jupyter notebook
```

## Key Results
- Identified 4 customer segments (High Value, Frequent Shoppers, Low Engagement, At Risk).
- Computed CLV tiers (High/Mid/Low Value) for targeted marketing.
- Analyzed campaign conversion rates across channels to guide budget allocation.

## Dashboards
See `screenshots/` for previews of the Tableau dashboards described in `tableau/dashboard_guide.md`.
