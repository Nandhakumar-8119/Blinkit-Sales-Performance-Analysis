Blinkit Retail Performance Analysis using MySQL and Power BI

Project Overview

I created this project to practice end-to-end data analysis using MySQL and Power BI.

The project is based on Blinkit retail data. I used this dataset to analyze sales performance, product categories, outlet performance, outlet size, location tier, ratings, and establishment year trends.

The main objective of this project is to understand how retail sales data can be analyzed and converted into useful business insights.

Workflow

Data Import → MySQL Analysis → Power BI Dashboard → Business Insights

Tools Used

* Excel
* MySQL
* Power BI
* Power Query
* DAX
* ODBC Connector

Dataset Details

The dataset contains grocery retail records with product, outlet, sales, rating, and visibility details.

Key columns used:

* Item Identifier
* Item Type
* Item Fat Content
* Item Visibility
* Item Weight
* Outlet Identifier
* Outlet Size
* Outlet Type
* Outlet Location Type
* Outlet Establishment Year
* Sales Value
* Rating

Project Workflow

1. MySQL

The cleaned and formatted dataset was imported into MySQL using the Table Import Wizard.

I used SQL queries to validate the data, check missing values, calculate KPIs, and analyze sales performance by product, outlet, fat content, location, and establishment year.

I also practiced SQL concepts such as:

* GROUP BY
* Aggregate functions
* DISTINCT count
* ORDER BY
* LIMIT
* Window functions
* RANK
* DENSE_RANK
* ROW_NUMBER
* PARTITION BY

2. Power BI

After completing the SQL analysis, I connected MySQL to Power BI using an ODBC connection.

In Power BI, I created a three-page interactive dashboard:

1. Overview
2. Product Analysis
3. Outlet Analysis

## Dashboard Pages

## 1. Overview

The Overview page gives a complete summary of Blinkit retail performance.

It includes:

* Total Sales
* Average Sales
* Total Items
* Total Outlets
* Unique Products
* Sales by Item Type
* Sales by Outlet Type
* Sales by Outlet Size
* Sales by Location Tier
* Sales by Establishment Year

![Overview Dashboard](Images/Overview.png)

2. Product Analysis

The Product Analysis page focuses on product-level performance.

It includes:

* Sales by Item Type
* Top Products by Sales
* Sales by Fat Content
* Sales Trend by Establishment Year
* Product-related slicers

![Product Analysis](Images/Product.png)

3. Outlet Analysis

The Outlet Analysis page focuses on outlet-level performance.

It includes:

* Sales by Outlet Type
* Sales by Outlet Size
* Sales by Location Tier
* Average Rating by Outlet Type
* Outlet-based filters

![Outlet Analysis](Images/outlet.png)

Key Insights

* Some item types contribute more to overall sales than others.
* Fat content categories show a clear sales distribution.
* Outlet type and outlet size have a strong impact on total sales.
* Location tier helps identify stronger sales regions.
* Establishment year analysis helps compare sales performance across outlets.

What I Learned

Through this project, I practiced:

* Importing and analyzing data in MySQL
* Writing SQL queries for business questions
* Using GROUP BY and aggregate functions
* Understanding window functions
* Connecting MySQL with Power BI using ODBC
* Creating DAX measures
* Designing a multi-page Power BI dashboard
* Preparing a GitHub-ready portfolio project

## Project Structure

```text
Blinkit/
│
├── Dataset/
│   └── blinkit_grocery_data.csv
│
├── SQL/
│   └── blinkit_analysis_queries.sql
│
├── PowerBI/
│   └── blinkit_dashboard.pbix
│
├── Images/
│   ├── overview_dashboard.png
│   ├── product_analysis.png
│   └── outlet_analysis.png
│
└── README.md
```

Author

Nandhakumar Ravichandran
