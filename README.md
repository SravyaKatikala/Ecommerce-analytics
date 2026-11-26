# E-commerce Sales and Business Performance Analytics

## Project Overview
An end-to-end data analytics project that analyzes Global Superstore sales data to identify business trends, evaluate product performance, understand customer behavior, and generate actionable business insights.

The project uses Python for data cleaning and exploratory data analysis, MySQL for data storage and SQL-based analysis, and Power BI for interactive dashboard development.

## Tech Stack
- **Programming:** Python
- **Data Analysis:** Pandas, NumPy
- **Data Visualization:** Matplotlib, Seaborn
- **Database:** MySQL
- **Business Intelligence:** Power BI, DAX
- **Tools:** Jupyter Notebook, MySQL Workbench, Power BI Desktop

## Dataset
The project uses the Global Superstore dataset containing:
- 51,290 records
- 24 original columns
- 25,035 unique orders
- 1,590 unique customers
- 10,292 unique products
- Sales data across 147 countries
- Order dates from 2011 to 2014

## Project Workflow

### 1. Data Cleaning and Preparation
- Loaded and inspected the original dataset using Pandas.
- Investigated missing values and duplicate records.
- Converted order and shipping dates into appropriate datetime formats.
- Created additional features such as order year, month, quarter, profit margin, and shipping duration.
- Exported the cleaned dataset for further analysis.

### 2. Exploratory Data Analysis
Performed analysis to understand:
- Overall sales and profit performance.
- Monthly and yearly sales trends.
- Category and sub-category performance.
- Top-selling products.
- Customer segment performance.
- Regional and country-wise sales.
- Discount and shipping performance.
- Loss-making products.

### 3. SQL Analysis
Imported the cleaned dataset into MySQL and performed:
- Aggregations and grouping.
- Filtering and sorting.
- Subqueries and nested queries.
- Common Table Expressions (CTEs).
- Window functions such as RANK(), DENSE_RANK(), ROW_NUMBER(), and LAG().
- Customer, product, regional, and profitability analysis.

### 4. Power BI Dashboard
Developed a three-page interactive dashboard:

**Sales Overview**
- Total Sales, Total Profit, Total Orders, and Total Customers.
- Monthly sales trend.
- Sales and profit by category.

**Product Performance**
- Sales by sub-category.
- Top 10 products by sales.
- Profit by category.
- Loss-making products.
- Discount impact on profit.

**Customer & Regional Analysis**
- Sales by region.
- Top 10 countries by sales.
- Sales by customer segment.
- Top 10 customers by sales.
- Sales and profit by shipping mode.

Added synchronized Year, Category, and Region slicers to enable interactive filtering across dashboard pages