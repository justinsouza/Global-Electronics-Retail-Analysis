
# Global Electronics Retail Analysis

## Project Overview

This project analyzes the sales, profitability, store performance, and customer purchasing behavior of a global electronics retailer.

The goal was to understand what drives business performance, identify trends, and provide recommendations based on the data.

I used PostgreSQL to clean and analyze the data, Excel to validate the results and create visualizations, and Power BI to build an interactive dashboard.

**Analysis Period:** January 2016 – February 2021

**Data Source:** [Maven Analytics – Global Electronics Retailer](https://mavenanalytics.io/data-playground/global-electronics-retailer)

## Why I Chose This Project

Growing up playing video games, I've always been fascinated by how electronics and technology have evolved. As I've gotten older, I've become more interested in the business behind these products, including what drives sales, profitability, and customer purchasing decisions.

This project gave me the opportunity to combine my personal interest in technology with my professional experience in sales and marketing and my growing passion for data analytics. I also wanted to challenge myself by completing an end-to-end business intelligence project using SQL, Excel, and Power BI.

## Interactive Dashboard

- [View Interactive Power BI Dashboard](https://app.powerbi.com/view?r=eyJrIjoiNDI0MjVjMTgtMGJmZC00Mzc4LTgzNzMtMTIzYzljOWYzYzZmIiwidCI6Ijc0NmQzZTAxLTlkMGYtNDIxOC05ZjQ0LWFhMWY5MzZlZWI2YyJ9)
- [View PDF Report](./power_bi/)

## Business Questions

1. How have revenue and gross profit changed over time?
2. Which products and product categories generate the most revenue and gross profit?
3. How does profitability vary across products and categories?
4. Which stores, countries, and sales channels perform best?
5. How does customer spending and repeat purchasing vary across customer groups?
6. What opportunities exist to improve business performance?

## Tools & Skills

| Tool | Skills |
|---|---|
| PostgreSQL | Data cleaning, data validation, joins, CTEs, CASE statements, aggregations, and views |
| Excel | Power Query, XLOOKUP, VLOOKUP, SUMIFS, COUNTIFS, PivotTables, conditional formatting, and charts |
| Power BI | Data modeling, table relationships, DAX, calculated columns, KPI cards, dashboards, and slicers |
| GitHub | Project documentation, file organization, and version control |

## Dataset

The original dataset contains 91,949 records across five tables.

| Table | Records |
|---|---:|
| Sales | 62,884 |
| Customers | 15,266 |
| Products | 2,517 |
| Stores | 67 |
| Exchange Rates | 11,215 |
| **Total** | **91,949** |

All financial calculations use product prices and costs in USD.

## Project Process

### 1. Data Cleaning & Validation — SQL

- Created five database tables and imported the data.
- Checked for missing values and duplicate records.
- Standardized data types and financial values.
- Checked for invalid and inconsistent values.
- Verified that related records matched across tables.
- Created a SQL view to simplify financial calculations and analysis.

### 2. Exploratory Data Analysis — SQL

- Calculated key performance metrics.
- Analyzed annual and monthly sales trends.
- Compared product revenue and profitability.
- Evaluated store, country, and sales channel performance.
- Analyzed customer spending and repeat purchasing behavior.

### 3. Data Analysis & Validation — Excel

- Imported cleaned data using Power Query.
- Combined data from separate tables using lookup functions.
- Created calculated columns and financial metrics.
- Used PivotTables and formulas to analyze business performance.
- Created charts to communicate findings.
- Compared Excel results with SQL results to verify accuracy.

### 4. Data Visualization — Power BI

- Built a relational data model.
- Created a date table for time-based analysis.
- Developed DAX measures and calculated columns.
- Built two interactive dashboard pages.
- Added filters to explore performance by year, country, product category, and sales channel.

## Key Performance Metrics

| Metric | Result |
|---|---:|
| Total Revenue | $55.76M |
| Estimated Cost of Goods Sold | $23.09M |
| Estimated Gross Profit | $32.66M |
| Gross Profit Margin | 58.58% |
| Total Orders | 26,326 |
| Units Sold | 197,757 |
| Unique Purchasing Customers | 11,887 |
| Average Order Value | $2,117.89 |
| Repeat Customer Rate | 61.18% |

## Key Findings

### Sales Trends

- Revenue increased from $6.95 million in 2016 to $18.26 million in 2019.
- Revenue declined by 49.11% in 2020.
- Gross profit margins remained relatively stable between 58% and 59%, despite changes in revenue.
- December and February generated the most revenue when comparing months across complete calendar years.

### Product Performance

- Computers was the highest-performing category, generating $19.30 million in revenue and $11.28 million in gross profit.
- Home Appliances ranked second in revenue at $10.80 million.
- Music, Movies and Audio Books had the highest gross profit margin at 60.98%.
- Eight of the ten highest-revenue products were computers.
- All ten highest-revenue products had gross profit margins of approximately 66.87%.

### Store & Sales Channel Performance

- Physical stores generated 79.55% of total revenue, while online sales generated 20.45%.
- The United States generated the most physical store revenue at $23.76 million.
- Canada had the highest average revenue per active physical store at $1.20 million.
- Gross profit margins were nearly identical between physical stores and online sales.

### Customer Performance

- Repeat customers accounted for 61.18% of customers and 82.39% of total revenue.
- Repeat customers spent nearly three times as much per customer as one-time customers.
- Average order values were similar between repeat and one-time customers. The main difference was how often they purchased.
- The United States had the highest repeat customer rate at 69.38%.
- Australia had the highest average order value but the lowest repeat customer rate at 37.69%.
- Customers aged 65 and older generated the most total revenue.
- Customer spending was nearly identical across genders.

## Business Recommendations

### 1. Focus on Customer Retention

Repeat customers generate more than 82% of total revenue. The business should explore loyalty programs, follow-up marketing campaigns, and incentives that encourage customers to make additional purchases.

### 2. Investigate the 2020 Revenue Decline

Revenue declined by nearly 50% in 2020. Further analysis of order volume, product sales, and store activity could help explain what contributed to this decline.

### 3. Focus on High-Performing Products

Computers generate the most revenue and gross profit. The business should evaluate opportunities to promote its highest-performing products.

### 4. Improve Customer Retention Across Markets

Australia and France had the lowest repeat customer rates. The business should investigate why customers in these markets purchase less frequently and explore ways to encourage repeat purchases.

### 5. Improve Store Performance Comparisons

Future analysis should account for store size and how long each store has been operating to provide a fairer comparison of store performance.

## Power BI Dashboard

The report contains two interactive pages.

### Executive Overview

- Key financial performance metrics
- Annual revenue and gross profit trends
- Monthly revenue trends
- Revenue by sales channel

### Detailed Performance

- Revenue and gross profit by product category
- Top 10 products by revenue
- Store performance by country
- Average revenue per store
- Customer spending by age group
- Revenue by customer type

## Data Limitations

- Revenue and gross profit are estimates based on product prices and costs provided in the dataset.
- Gross profit does not include operating expenses.
- The dataset ends in February 2021, so 2021 was excluded from full-year trend comparisons.
- March and April contain fewer recorded sales days. The reason for this is unknown.
- Revenue per store does not account for store size or how long each store has been open.
- Customers may appear in multiple age groups because age was calculated at the time of purchase.
- Repeat customer rates are calculated across the entire analysis period.
- The data identifies trends and relationships but does not explain what caused them.

## Project Files

| File | Description |
|---|---|
| [SQL Scripts](./sql/) | Data cleaning, validation, and analysis |
| [Excel Workbook](./Global_Electronics_Retail_Analysis.xlsx) | Data analysis, financial calculations, and charts |
| [Power BI Report](./power_bi/) | PDF report and interactive dashboard |
| [Sales Data](./sales_clean.csv) | Cleaned sales records |
| [Product Data](./products_clean.csv) | Cleaned product information |
| [Customer Data](./customers_clean.csv) | Cleaned customer information |
| [Store Data](./stores_clean.csv) | Cleaned store information |

## Conclusion

This project demonstrates my ability to complete a full business intelligence project, from cleaning raw data to building an interactive dashboard and providing business recommendations.

The analysis highlights the importance of customer retention, product performance, and understanding differences across markets and sales channels.

Using SQL, Excel, and Power BI, I analyzed business performance, validated my findings, and presented the results in a clear, accessible way.

## Author

**Justin Souza**

[GitHub Profile](https://github.com/justinsouza)

