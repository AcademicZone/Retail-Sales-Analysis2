# Retail Sales Data Analysis

## Project overview
This beginner-friendly portfolio project analyses a fictional retail company's sales transactions. The goal is to understand revenue, profit, product performance, customer geography, payment preferences and monthly trends.

## Business questions
1. What is total revenue and estimated gross profit?
2. Which product categories contribute the most revenue and profit?
3. How does revenue change month by month?
4. Which products generate the highest revenue?
5. Which cities contribute the most sales?
6. Which payment methods are used most often?
7. What is the average order value?

## Tools
- SQL (SQLite) for querying and analysis
- Excel for initial inspection and optional pivot tables
- Power BI for an optional interactive dashboard

## Repository structure
```text
Retail_Sales_Analysis/
├── data/
│   └── retail_sales.csv
├── sql/
│   └── analysis_queries.sql
├── reports/
│   └── insights_template.md
└── README.md
```

## Dataset
`data/retail_sales.csv` contains 150 fictional order records from 2025. It includes order date, customer, city, product, category, quantity, selling price, unit cost and payment method. No real customer information is used.

## How to run
1. Download the CSV file.
2. Open DB Browser for SQLite or another SQLite client.
3. Create a database and import the CSV as a table named `retail_sales`.
4. Open `sql/analysis_queries.sql`.
5. Run each query and review the results.

## Key calculations
- Revenue = Quantity × Unit Price
- Gross Profit = Quantity × (Unit Price − Unit Cost)
- Average Order Value = Total Revenue ÷ Number of Orders

## Important note
This is a practice dataset created for portfolio learning. Results describe only this fictional sample and should not be presented as real-world company performance.

## Next improvement
Build a Power BI dashboard with KPI cards for Revenue, Gross Profit, Orders and Average Order Value, plus charts for monthly revenue, category performance, top products and city-wise sales.
