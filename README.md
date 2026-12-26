# HR Employee Attrition Analytics — Excel, Power BI, Python & SQL

Business Analyst portfolio project analysing why employees leave, by department, job role, overtime, income, tenure and satisfaction.

## Business problem
Attrition increases hiring and training cost and loses institutional knowledge. HR needs to know which groups are at highest risk so retention actions (workload, pay review, career paths) can be targeted.

## Data source (real Kaggle dataset)
- IBM HR Analytics Employee Attrition & Performance — Kaggle: https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset
- Download the CSV into a local `data/` folder as `hr_attrition.csv` (raw data is not redistributed here; follow the dataset licence on Kaggle).

## Tools
- **Excel** — PivotTables, conditional formatting and dashboard with slicers (department, job role, overtime)
- **Power BI** — DAX attrition measures and interactive dashboard (below)
- **Python (pandas)** — EDA (`python/hr_attrition_analysis.py`)
- **SQL** — KPI queries (`sql/hr_attrition_queries.sql`)

## KPIs
- Attrition rate % = employees who left / total employees
- Attrition by department, job role, overtime, marital status, age band
- Average monthly income and years at company, left vs stayed
- Attrition by job satisfaction and work-life balance scores

## Power BI DAX
```DAX
Total Employees = COUNTROWS(hr_attrition)
Employees Left = CALCULATE([Total Employees], hr_attrition[Attrition] = "Yes")
Attrition Rate % = DIVIDE([Employees Left], [Total Employees])
Avg Monthly Income = AVERAGE(hr_attrition[MonthlyIncome])
```

## Excel dashboard design
- KPI cells: Total Employees, Employees Left, Attrition Rate %
- PivotTables: attrition by Department, JobRole and OverTime; charts linked to pivots
- Slicers: Department, Gender, OverTime

## Recommendations framework
- Review overtime and workload in high-attrition roles.
- Benchmark pay for roles where leavers earn less than stayers.
- Strengthen onboarding and early-tenure support if attrition is highest in early years.
- Track attrition rate monthly by department as the HR KPI.

## Repository structure
- `python/hr_attrition_analysis.py` — pandas EDA script
- `sql/hr_attrition_queries.sql` — SQL KPI queries
