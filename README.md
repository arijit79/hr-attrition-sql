# HR Employee Attrition Analysis (SQL)

![Dashboard](dashboard.png)

By **Arijit Majumder** — fresher Data Analyst (MBA in Data Analytics, EIILM Kolkata). Learning portfolio project. My BBA was in HR, so this project sits at the crossing of both my degrees: HR questions, answered with SQL.

**Business problem:** One in five employees is leaving. Who is most likely to quit, and what should HR fix first — pay, workload, or early-tenure support?

**Tools:** SQL (MySQL-compatible, verified on the included database), Excel for sanity checks.

## Key insights at a glance

| Metric | Value | What it means for the business |
|---|---|---|
| Employees analysed | 1,470 | Full workforce snapshot, not a sample |
| Overall attrition | 21.6% (317 leavers) | Roughly 1 in 5 employees leaves — replacement cost is a real budget line |
| Attrition with overtime | 39.7% (436 employees) | Overtime staff quit at nearly 2 in 5 |
| Attrition without overtime | 13.9% (1,034 employees) | Overtime = 2.8x the attrition risk |
| Highest-attrition department | Sales, 26.4% (295 employees) | Sales is bleeding faster than R&D (21.0%) and HR (17.5%) |
| Attrition under ₹4k/month income | 29.9% | Lowest-paid band leaves most |
| Attrition at ₹8k+/month | 16.9% | Higher pay roughly halves the risk vs the lowest band |
| Attrition under 2 years tenure | 33.9% (118 employees) | New joiners are the second-riskiest group after overtime staff |
| Median income: leavers vs stayers | ₹4,537 vs ₹5,454 | Leavers earn about ₹900/month less at the median |
| Riskiest role | Sales Representative, 23.9% | Frontline sales roles churn first |

## Detailed findings

1. **Overtime is the single strongest signal.** 39.7% of overtime employees left vs 13.9% without — a 2.8x difference, bigger than department, pay band or tenure. Recommendation: audit overtime hours by team, cap sustained overtime, and add headcount or comp-off where overtime is structural, starting with Sales. Paying overtime better helps, but the data says workload itself is the driver.
2. **Sales attrition (26.4%) is a revenue risk, not just an HR metric.** R&D is 21.0%, HR 17.5%. Every Sales leaver takes client relationships and pipeline knowledge. Recommendation: exit-interview theme review for Sales specifically, plus target/commission structure check — frontline Sales Representatives churn at 23.9%, the highest of any role.
3. **Low pay and attrition move together.** Under ₹4k/month: 29.9% attrition. ₹4–8k: 18.2%. ₹8k+: 16.9%. Median leaver earns ₹4,537 vs ₹5,454 for stayers. Recommendation: review the bottom pay band first — a small correction there protects the group most likely to leave. This is correlation, not proof pay alone causes exits, but combined with overtime it paints the picture: low pay + long hours = exit.
4. **The first two years are the danger zone.** Under-2-years tenure attrition is 33.9%, vs 20.5% for 2+ years. Recommendation: structured onboarding, a buddy/mentor system, and a 6-month and 18-month check-in with the manager. Hiring is expensive; losing people before they become productive is the worst return.
5. **Job satisfaction matters, but less than workload.** Satisfaction 1 (lowest): 24.2% attrition. Satisfaction 4 (highest): 17.1%. A real gap, but smaller than the overtime gap — so engagement programmes alone will not fix a workload problem.
6. **Role risk ranking (RANK window function):** Sales Representative 23.9% (#1), Lab Technician 23.7% (#2), Manager 23.3% (#3), Research Scientist 20.7%, HR Executive 19.2%, Sales Executive 18.9%. Manager attrition at #3 is worth attention — managers leaving usually pulls team members after them.
7. **Age and distance are weak signals here.** Attrition is 22.1% for ≤30 and 22.1% for 40+, 19.7% in between — basically flat. Distance shows a mild pattern (≤10 km: 26.2%; 20+ km: 18.8%), opposite to the usual assumption. Recommendation: do not build retention policy on age or commute from this data; spend the effort on overtime, pay band and onboarding.

## How I built this — step by step

### 1. Data source (honest note)
Clearly-labelled **realistic synthetic HR dataset modelled on the well-known IBM HR Attrition structure**: 1,470 employees with `employee_id, age, department, job_role, monthly_income, overtime, years_at_company, job_satisfaction, distance_from_home_km, attrition`. Not any real company's employee data. Every percentage here comes from queries you can rerun on the included database/CSV.

### 2. Cleaning and checks
- 1,470 rows × 10 columns, no missing values, no duplicates.
- Confirmed `attrition` is a clean Yes/No (317 Yes / 1,153 No) and `overtime` is Yes/No (436 / 1,034), so `SUM(attrition='Yes')` counting works reliably.
- Loaded into a table named `employees` (included as `hr_attrition.db`) so the SQL runs as-is.

### 3. The six SQL queries (`sql_queries.sql`)
Each query answers one business question, and its output is saved in `results/`:
1. **Overall rate** — `ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1)`. The `100.0` forces decimal division; `100*` with integers would truncate in some SQL dialects. Small detail, big difference.
2. **By department** — GROUP BY department, ORDER BY attrition_pct DESC so the worst department is row one.
3. **Overtime effect** — same pattern grouped by overtime. This produced the headline 39.7% vs 13.9%.
4. **Income bands** — `CASE WHEN monthly_income<4000 THEN 'Under 4k' WHEN monthly_income<8000 THEN '4k-8k' ELSE '8k+' END`. CASE is how you create business bands that do not exist as a column.
5. **Early tenure** — CASE on `years_at_company<2`, giving 33.9% vs 20.5%.
6. **Role ranking** — `RANK() OVER (ORDER BY 100.0*SUM(attrition='Yes')/COUNT(*) DESC)`. A window function ranks roles by risk without collapsing the rows — the skill interviewers specifically probe.

### 4. Dashboard design choices
- Headline attrition rate big, then the overtime comparison as the hero chart — it is the finding.
- Department and income-band bars sorted by risk descending, so HR reads worst-first.
- No pie charts for rates; bars compare percentages honestly.

### 5. Validation
Every query was executed against the included database and outputs saved as CSVs in `results/` (01–06). I also recomputed the headline splits independently from the CSV: 317/1,470 = 21.6%, overtime 173/436 ≈ 39.7%, Sales 78/295 ≈ 26.4%. SQL and CSV agree.

## Files in this repo

| File | What it is |
|---|---|
| `dashboard.png` | Dashboard screenshot above |
| `sql_queries.sql` | All 6 queries, commented by question |
| `hr_attrition.db` | Database with the `employees` table, ready to query |
| `data/hr_attrition.csv` | 1,470 employee records |
| `results/01–06_*.csv` | Saved output of each query |
| `README.md` | This file |

## How to reproduce
1. Open `hr_attrition.db` in any SQLite/MySQL-compatible tool (queries are MySQL-compatible SQL, verified on SQLite).
2. Run the queries in `sql_queries.sql` one by one against table `employees`.
3. Compare with `results/*.csv` — outputs should match row for row.
4. Or load `data/hr_attrition.csv` into MySQL as `employees` and run the same file.

## Skills demonstrated
SQL aggregation and GROUP BY, CASE-based banding, RANK() window function, percentage calculations without integer-division traps, turning HR questions into queries, ranking risk for prioritised action.

## What I learned
The strongest variable is not always the one people assume. I expected pay to dominate; overtime beat it by a wide margin. I also learned to check weak signals and say so — age and distance barely moved, and reporting that honestly is part of the job. And a technical lesson I will not forget: `100.0*` vs `100*` is the difference between 21.6% and a wrong, truncated answer.

## Limitations and next steps
- Synthetic data modelled on a known structure; real HR data needs privacy handling and would include performance ratings, manager, and exit reasons.
- Correlation is not causation: overtime, low pay and Sales department overlap, so next step is a combined cut (overtime × department × income band) and, with more data, a simple logistic-regression risk model.
- One snapshot, no dates — cannot see whether attrition is rising or seasonal.
- Next analysis: attrition cost estimate per department (replacement cost × leavers) to put a rupee figure on the Sales problem.

## 60-second interview explanation
"I analysed 1,470 employee records in SQL. I wrote six queries — overall rate, department, overtime, income band using CASE, early tenure, and a RANK window function for role risk — and saved every output. Attrition is 21.6% overall, but overtime employees leave at 39.7% versus 13.9% without, nearly triple. Sales is the worst department at 26.4%, the lowest pay band leaves at 29.9%, and under-two-year employees at 33.9%. My recommendation was workload review and overtime caps in Sales first, then bottom-band pay correction and stronger onboarding. I also checked age and distance and reported they were weak signals, because saying what does not matter is part of analysis."

## LinkedIn post draft (reach format)
Overtime employees quit at 40%.
Non-overtime? 14%.

I ran SQL on 1,470 employee records — Sales attrition is 26.4%, and low income + early tenure stack the risk.

Should overtime be capped, or paid much better?

#DataAnalyst #SQL #HRAnalytics
