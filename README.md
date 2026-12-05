# Olist E-commerce Analysis (SQL + Power BI)

Analysis of the [Brazilian E-commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (~100k orders, 2016–2018) using **SQL Server** for analysis and **Power BI** for the dashboard.

![Dashboard](images/dashboard.png)

## Business questions
| File | Questions |
|---|---|
| `sql/01_olist_basics.sql` | Orders by status, payment types, delivered orders and unique customers, total GMV, monthly GMV |
| `sql/02_olist_revenue.sql` | Top 10 states by revenue and AOV, review coverage, top 10 categories, orders by value band and by number of items |
| `sql/03_olist_customers_delivery.sql` | Repeat-customer rate, repeat vs one-time customer value, delivery time and late-delivery rate |

## Key metrics (delivered orders)
| Metric | Value |
|---|---|
| Orders | 96,478 |
| GMV (price + freight) | 15.42M BRL |
| AOV | 159.83 BRL |
| Late delivery rate | 8.1% |
| Average delivery time | 12.5 days |

## Key insights
1. **Very low retention:** only ~3% of customers (2,801 / 93,358) bought 2+ times; most customers buy once.
2. **Repeat customers are worth more:** their AOV is lower (~146 vs ~161 BRL), but each spends ~309 BRL in total, almost **2x** a one-time customer, so retention programs (next-order vouchers, after-sales care) can lift revenue.
3. **Revenue is concentrated in SP:** São Paulo leads with ~5.77M BRL, about 2.8x RJ (~2.06M BRL), yet has the lowest AOV in the top 10 (~142 BRL).
4. **Top category:** health_beauty generates the most revenue (~1.41M BRL), followed by watches_gifts and bed_bath_table.
5. **Bigger baskets, bigger orders:** orders with 3+ items have the highest AOV (~371 BRL) but only 2,243 orders, while most orders contain a single item (86,843 orders, AOV ~150 BRL).
6. **Delivery is slow:** average delivery takes ~12.5 days; 8.1% of orders arrive after the estimated date, with the highest late rates in AL, MA and PI (northeast states).
7. **Strong growth:** monthly GMV grew steadily through 2017, peaking in Nov 2017 (Black Friday), then stayed around 1M BRL/month in 2018.

## Recommendations
- Launch retention offers for first-time buyers to raise the 3% repeat rate.
- Encourage multi-item baskets (bundles, free-shipping thresholds) to raise AOV.
- Improve logistics for northeast states (AL, MA, PI) to reduce late deliveries.

## Tools
SQL Server (CTE, JOIN, CASE WHEN, DATEDIFF) · Power BI (DAX: CALCULATE, SUMX, DISTINCTCOUNT, DIVIDE, ALLEXCEPT)

## Files
- `sql/*.sql`: SQL analysis scripts with comments and insights
- `dashboard/olist_model.pbix`: Power BI dashboard
- `images/dashboard.png`: dashboard screenshot
