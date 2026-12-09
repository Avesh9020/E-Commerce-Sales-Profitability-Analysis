# E-Commerce Sales, Profitability & Customer Retention Analytics
**Portfolio project | SQL • Python • Power BI • Excel**

## Business problem
The business lacks an integrated view of sales, profitability, discount effectiveness, customer repeat behavior and regional performance. This project analyzes transactional data to help management make evidence-based pricing, merchandising and customer-engagement decisions.

## Objectives
- Measure revenue, profit, margin, sales trend and order performance.
- Evaluate category, product, regional and customer performance.
- Investigate discount-profit relationship and repeat-purchase behavior.
- Present findings in an interactive Power BI dashboard.

## Dataset
Synthetic, generated for portfolio practice. Five relational tables: customers, products, regions, orders and order_items. It is not real company data.

## Tools
Python (pandas, matplotlib), SQL (MySQL 8 compatible), Excel, Power BI.

## Repository structure
- `data/`: CSV tables and Excel workbook
- `sql/`: schema and analytical queries
- `python/`: analysis script and notebook
- `powerbi/`: DAX measures and dashboard design guide
- `reports/`: written report
- `presentation/`: presentation slides

## Run
1. Install Python 3.10+ and `pip install pandas matplotlib`.
2. Run `python python/analysis.py`.
3. Import CSVs into MySQL and run `sql/01_schema.sql`; load the CSVs using your preferred import method (Workbench/Table Data Import Wizard).
4. Run queries from `sql/02_analysis_queries.sql`.
5. Import tables into Power BI; establish relationships; use DAX in `powerbi/DAX_Measures.txt`; follow dashboard guide.
6. Validate KPI definitions and filters before presenting results.

## KPI definitions
Revenue = quantity × unit price × (1 − discount); Cost = quantity × unit cost; Profit = Revenue − Cost; Margin = Profit ÷ Revenue. Primary performance metrics use Delivered orders. Returned and Cancelled statuses are analyzed separately.

## Important limitations
Data is synthetic; patterns and findings are illustrative, not real-world business evidence. Customer retention is represented through repeat orders and cohort approximations. This is a portfolio demonstration, not production BI infrastructure.

## Business recommendations
Use the analysis to test targeted offers rather than blanket discounts, prioritize profitable product/category mixes, investigate low-margin SKUs and weak regions, and develop customer reactivation strategies for one-time buyers.


## Power BI Dashboard Screenshots

### 1. Product & Regional Analysis

![Product & Regional Analysis](Ecommerce_Analytics_Portfolio/05_Images/product-regional-analysis.png)

### 2. Executive Overview

![Executive Overview](Ecommerce_Analytics_Portfolio/05_Images/executive-overview.png)


