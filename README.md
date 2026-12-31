# 🏦 Banking Data Analytics Dashboard | SQL & Power BI

## 📌 Project Overview

This is an end-to-end Banking Data Analytics project developed to explore banking operations, customer demographics, account transactions, and loan performance using **MySQL and Microsoft Power BI**.

The project involves working with banking data, performing data cleaning and transformation using SQL, creating analytical tables and KPIs, and building an interactive three-page Power BI dashboard to convert raw data into meaningful business insights.

This project demonstrates practical knowledge of SQL, data preparation, business analysis, and data visualization as part of my Data Analytics learning journey.

---

## 🎯 Problem Statement

Banking institutions generate large amounts of data related to customers, accounts, transactions, and loans.

Analyzing this information manually can make it difficult to understand transaction patterns, customer distribution, banking performance, and loan activities.

The objective of this project is to analyze banking data using SQL and develop an interactive Power BI dashboard that helps users:

- Monitor overall banking performance.
- Understand deposit and withdrawal trends.
- Analyze customer demographics across districts.
- Compare account balances across different banks.
- Evaluate loan distribution and loan performance.
- Identify trends and meaningful business insights.

---

## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL | Data cleaning, transformation and analysis |
| SQL | Queries, joins, CTEs, subqueries and window functions |
| Microsoft Power BI | Interactive dashboard development |
| Microsoft Excel | Data preparation and manipulation |
| GitHub | Project documentation and version control |

---

## 📂 Project Structure

```text
Banking-Data-Analytics-Dashboard/
│
├── Dashboard/
│   └── README.md
│
├── Dashboard_screenshot/
│   ├── Banking_Overview.png
│   ├── Customer_Demographics.png
│   ├── Loan_Analysis.png
│   └── README.md
│
├── Dataset/
│   └── Banking Dataset Files
│
├── Documentation/
│   ├── Data_Cleaning_Documentation.pdf
│   └── README.md
│
├── SQL/
│   ├── Data_Cleaning_Transformation.sql
│   └── README.md
│
└── README.md
```

---

## 🔄 Project Workflow

1. **Data Understanding:** Explored banking tables and understood their relationships and attributes.

2. **Data Cleaning:** Identified missing values, handled inconsistent data, and performed necessary corrections.

3. **Data Transformation:** Modified date formats, transformed categorical values, and calculated customer age.

4. **SQL Analysis:** Used joins, aggregations, CTEs, subqueries, CASE statements, and window functions to prepare analytical datasets.

5. **KPI Development:** Created banking performance, customer demographic, and account balance analytical tables.

6. **Power BI Development:** Connected the processed data to Power BI and developed an interactive dashboard with charts, KPI cards, and filters.

7. **Business Insights:** Analyzed banking trends, customer distribution, account activity, and loan performance.

---

## 📊 Dashboard Overview

The Power BI dashboard consists of three interactive pages.

### 1. Banking Performance Overview

This page provides an overview of banking operations, account activity, deposits, withdrawals, and bank-wise balances.

**Key Performance Indicators:**

| KPI | Dashboard Value |
|---|---:|
| Total Accounts | 5K |
| Total Deposits | 400.21K |
| Total Withdrawals | 648.37K |
| Total Transactions | 1M |

**Visualizations:**
- Deposits vs Withdrawals by Year
- Banking Activity vs Balance Comparison
- Transactions by Account Type
- Total Balance by Bank
- Total Transactions by Year

**Dashboard Preview:**

![Banking Performance Overview](Dashboard_screenshot/Banking_Overview.png)

### 2. Customer Demographic Analysis

This page focuses on customer distribution, gender composition, and demographic patterns across different districts.

**Key Performance Indicators:**

| KPI | Dashboard Value |
|---|---:|
| Total Clients | 5K |
| Total Districts | 77 |
| Male Clients | 2.77K |
| Female Clients | 2.60K |

**Visualizations:**
- District-wise Customer Demographics Map
- Gender Composition Across Districts
- Female-to-Male Client Ratio
- Top 10 Districts by Client Population
- Average Customer Age by District

**Dashboard Preview:**

![Customer Demographic Analysis](Dashboard_screenshot/Customer_Demographics.png)

### 3. Customer, Product & Loan Insights

This page provides an overview of loan distribution, loan status, loan amounts, and loan trends over time.

**Key Performance Indicators:**

| KPI | Dashboard Value |
|---|---:|
| Total Loans | 145 |
| Total Loan Amount | 35M |
| Total Loan Payments | 591K |
| Total Loan Accounts | 145 |

**Visualizations:**
- Sum of Loan Amount by Status
- Loan Portfolio Distribution by Status
- Loan Count by Duration
- Loan Amount Trend Over Time

**Dashboard Preview:**

![Customer Product and Loan Insights](Dashboard_screenshot/Loan_Analysis.png)

---

## 💡 Key Business Insights

Based on the dashboard visualizations:

1. **Banking Activity:** The dashboard displays approximately 1 million transactions, providing an overview of overall banking activity.

2. **Deposit and Withdrawal Comparison:** The displayed withdrawal count (648.37K) is higher than the deposit count (400.21K).

3. **Transaction Growth:** Total transactions show an increasing trend from 2017 to 2022.

4. **Customer Distribution:** Customer demographic analysis covers 77 districts, helping compare customer distribution geographically.

5. **Leading District:** Hl.m. Praha appears as the district with the highest customer population in the Top 10 district comparison.

6. **Loan Portfolio:** The dashboard includes 145 loans with a total loan amount of 35M.

7. **Loan Trend:** The loan amount trend reaches its highest displayed point in 2020 before declining in 2021.

---

## 🧮 SQL Concepts Applied

The following SQL concepts were used during data cleaning, transformation, and analysis:

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (SUM, COUNT, AVG, MAX)
- CASE Statements
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER)
- Date Functions (YEAR, MONTH, TIMESTAMPDIFF, DATE_ADD)
- NULL Handling
- Data Validation and Duplicate Checks
- CREATE TABLE AS SELECT

### Important SQL Analysis

- Cleaned missing bank values in transaction records.
- Calculated customer age using birth date and transaction date.
- Created customer demographic KPI tables.
- Identified the latest monthly account balance using ROW_NUMBER().
- Developed banking KPI tables using transaction and balance summaries.
- Performed duplicate and invalid-value validation checks.

---

## 📁 Project Files

| Folder | Description |
|---|---|
| Dashboard | Power BI dashboard information and access details |
| Dashboard_screenshot | Screenshots of all three dashboard pages |
| Dataset | Banking dataset used in the project |
| Documentation | Data cleaning and manipulation documentation |
| SQL | SQL scripts for data cleaning, transformation and analysis |

---

## 🚀 How to Explore This Project

1. Clone or download this GitHub repository.
2. Explore the Dataset folder to understand the banking data.
3. Open the SQL folder to review the cleaning and analytical queries.
4. Refer to the Documentation folder for data manipulation details.
5. Explore the Dashboard_screenshot folder to view the dashboard pages.
6. Open the Power BI project using the `.pbix` file.

**Power BI Dashboard:** [Add your Google Drive PBIX sharing link here]

---

## 📚 What I Learned

Through this project, I gained practical experience in:

- Understanding and analyzing relational datasets.
- Cleaning and transforming raw banking data using SQL.
- Writing complex SQL queries for business analysis.
- Creating analytical tables and calculating KPIs.
- Using Power BI to develop interactive dashboards.
- Converting data into meaningful business insights.
- Organizing and documenting a data analytics project using GitHub.

---

## 👨‍💻 About Me

**Ayush Bharote**

Aspiring Data Analyst | BE – Artificial Intelligence and Data Science

Interested in transforming raw data into meaningful insights through SQL, Power BI, and data analytics.

**Technical Skills:** SQL | MySQL | Power BI | Excel | Data Cleaning | Data Visualization

---

⭐ Thank you for visiting my project! Feel free to explore the repository and share your feedback.
