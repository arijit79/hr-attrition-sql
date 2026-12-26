# HR Employee Attrition Analysis (SQL)

By **Arijit Majumder** — fresher Data Analyst (MBA Data Analytics, EIILM Kolkata). Learning portfolio project.

**Tools:** MySQL/SQL (window functions, CASE, aggregation), Excel for checks

**Data source:** Clearly-labelled realistic synthetic HR dataset modelled on the well-known IBM HR Attrition structure (1,470 employees). Queries verified against the included database; insights computed from the data.

![Dashboard](dashboard.png)

## Key insights
- Overall attrition 21.6% across 1,470 employees (317 leavers).
- Overtime is the strongest signal: 39.7% attrition with overtime vs 13.9% without — 2.8x higher.
- Sales has the highest department attrition at 26.4%.
- Employees earning under 4k/month leave at 29.9% vs 16.9% for 8k+.
- Early tenure is risky: under-2-years attrition 33.9%.

## Files
- `dashboard.png`
- `sql_queries.sql`
- `hr_attrition.db`
- `data/hr_attrition.csv`
- `results/ (6 query outputs)`

## 60-second interview explanation
I analysed 1,470 employee records in SQL — department, overtime, income band, tenure and role, including a RANK() window function for role risk. Overtime employees leave at over double the rate, so my recommendation is workload review and overtime caps in Sales first, where attrition is highest.

## LinkedIn post draft (reach format)
Overtime employees quit at 40%.
Non-overtime? 14%.

I ran SQL on 1,470 employee records — Sales attrition is 26.4%, and low income + early tenure stack the risk.

Should overtime be capped, or paid much better?

#DataAnalyst #SQL #HRAnalytics
