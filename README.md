<img width="944" height="371" alt="image" src="https://github.com/user-attachments/assets/78a20678-acd9-43ae-93c9-aff1d667de6d" />



# AtliQ Hardware: Business Insights 360

**Live dashboard:** https://amankumar5633.github.io/atliq-business-insight-analytics/

A SQL-first analysis of 1.4 million sales rows for a fictional hardware company (AtliQ Hardware). It joins sales to prices, discounts, costs, forecasts, targets, market share and operating expenses to answer one question: **where does the company make and lose margin, and how much could it recover?**

The results are published as an interactive website (22 charts, 11 insights) and as an Excel dashboard.

## Key findings

| Finding | Evidence (FY2021 unless stated) |
|---|---|
| New products drove most of the growth | $320.6M of the $555.9M net sales increase (58%); volume $151.0M, mix $71.0M, price $21.6M |
| Discounts, not product cost, create margin gaps | COGS is 30.6–30.9% of gross sales for each of the 15 lowest-margin accounts, yet their margins are 19–27% |
| Post-invoice deductions are set by market | 45.5% in Germany vs 21.5% in Japan, with near-identical rates inside each market |
| Company-owned stores earn the most | Direct brick-and-mortar sales earn about 47.5–47.8% gross margin vs 36–37% through retailers, but are about 8% of sales |
| A 20% pre-invoice discount cap could recover up to $49.0M | +15.8% on gross margin; upper bound, assumes unchanged volumes |
| Forecasts were weak | 39.9% accuracy at customer × product × month level; the March 2020 COVID drop was missed by +549% |
| India and the USA lose money after operating costs | Net profit of −$49.4M and −$20.6M; the other 25 markets earn about $25M together |
| Sep–Dec 2021 landed close to target | Net sales 1.4% under target, gross margin 0.6% above |
| AtliQ's PC market share grew fast | From 0.06% (FY2018) to 5.87% (FY2022) |

## Data

Source: the Codebasics Resume Project Challenge dataset for the fictional company AtliQ Hardware (MySQL dumps `gdb041` and `gdb056`, plus three Excel files for targets, market share and operating expenses).

**Data-quality note:** the CSV exports in the public repository were cut off at 1,000 rows (for example, post-invoice deductions has about 1.96M rows in the dump). This project therefore loads the full SQL dumps and does not use the truncated CSVs for the fact tables.

## Method

1. Load both dumps into MySQL and the three Excel files into `atliq_work`.
2. Join sales to gross price, pre- and post-invoice deductions, manufacturing cost and freight; check join coverage (only 783 zero-quantity rows lacked post-invoice data and were excluded).
3. Compute net sales, COGS and gross margin; extend to net profit with operating expenses.
4. Run the analyses below, export each result to CSV, and build the charts from those CSVs.

**Analyses** (see `sql/`): yearly KPI trend, monthly P&L, price/volume/mix bridge, margin by market, customer Pareto, discount leakage, new and lost customers, ABC product classes, division/platform/channel mix, seasonality, anomaly flags, discount-cap what-if, forecast accuracy (by year, customer, category, market, month), actual vs target, market share, and net profit.

## Assumptions and limitations

- Fiscal year starts in September. FY2022 covers **Sep–Dec 2021 only** and is not comparable with full years.
- Net sales = gross sales × (1 − pre-invoice discount) × (1 − post-invoice deductions).
- COGS assumes freight and other costs apply to manufacturing cost.
- **Net profit assumes the advertising and other operating expense percentages apply to net sales.** They are large (roughly 35–70%), so net profit figures are indicative.
- The discount-cap what-if is an upper bound: it assumes customers buy the same volumes at smaller discounts.
- Targets cover Sep 2021–Aug 2022, so only Sep–Dec 2021 is compared with actuals (one missing Columbia December target is excluded).
- Market share covers the PC categories only; units are not stated in the source and FY2022 may be a full-year projection.
- Customer and market spellings follow the source data.

## Repository

```
├── index.html            # the live dashboard (GitHub Pages)
├── sql/                  # all SQL scripts, numbered in run order
├── results/              # exported CSV results
├── screenshots/          # dashboard images
└── README.md
```

## Tools

MySQL, SQL (CTEs, window functions), Excel, Chart.js, GitHub Pages.

## Credits

Dataset and challenge by [Codebasics](https://codebasics.io). The company is fictional; all figures are for practice and portfolio purposes.

**Author:** Aman Kumar Maurya · [LinkedIn](https://www.linkedin.com/in/aman-kumar-maurya-7870b9257/)
