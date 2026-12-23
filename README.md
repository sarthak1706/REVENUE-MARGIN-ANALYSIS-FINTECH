# Revenue & Margin Analysis – FinTech

### Mamo Technolabs | Data Analytics Internship | Task 2

---

## 1. Project Overview

The **Revenue & Margin Analysis – FinTech** project focuses on analysing the financial performance of a micro-lending startup serving small shop owners.

The project uses SQL and Python to analyse revenue, operational costs, net profit, profit margins, monthly revenue growth, sector-wise profitability, lender performance, field partner performance and loan repayment behaviour.

The main objective is to generate meaningful business insights and support data-driven financial decisions.

## 2. Project Objectives

- Analyse overall revenue, total costs and net profit.
- Calculate monthly revenue and Month-over-Month (MoM) growth.
- Identify the highest and lowest performing sectors.
- Evaluate lender and field partner performance.
- Analyse loan repayment status and late repayment patterns.
- Compare late repayment rates using statistical testing.
- Understand database structure and relationships through an ER diagram.

## 3. Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL Workbench | Database management |
| SQL | Data analysis and querying |
| Python | Statistical analysis |
| Google Colab | Running Python notebook |
| Pandas | Data analysis |
| Matplotlib | Data visualization |
| GitHub | Project storage and documentation |

## 4. Database Description

The project uses a MySQL database named `fintech_revenue`, containing six tables.

| Table Name | Records |
|---|---:|
| borrowers | 300 |
| field_partners | 20 |
| lenders | 40 |
| loans | 500 |
| repayments | 3,753 |
| loan_financials | 500 |
| **Total** | **5,113** |

## 5. SQL Analysis

A total of 10 analytical SQL queries were developed and executed to evaluate the financial and operational performance of the lending business.

### Queries Performed

| Query No. | Analysis |
|---|---|
| 01 | Overall Revenue and Profit Analysis |
| 02 | Monthly Revenue Analysis |
| 03 | Month-over-Month Revenue Growth |
| 04 | Sector-wise Revenue and Profitability |
| 05 | Lender Performance Analysis |
| 06 | Field Partner Performance Analysis |
| 07 | Loan Repayment Status Analysis |
| 08 | Late Repayment Percentage by Sector |
| 09 | Borrower Repayment Performance |
| 10 | Field Partner Repayment Performance |

### SQL Concepts Used

- INNER JOIN
- GROUP BY and ORDER BY
- Aggregate Functions
- Common Table Expressions (CTEs)
- Window Functions
- LAG()
- CASE Statements
- Date Functions
- Subqueries and calculations

Each analytical query is maintained in a separate `.sql` file inside the `SQL` folder for better organisation and readability.

## 6. Key Business Findings

### Overall Financial Performance

| Metric | Result |
|---|---:|
| Total Revenue | 2,577,780.13 |
| Total Cost | 1,247,295.03 |
| Net Profit | 1,330,485.10 |
| Profit Margin | 51.61% |

### Sector-wise Performance

- **Highest Revenue:** Clothing – 579,580.98
- **Highest Net Profit:** Retail – 297,078.75
- **Highest Profit Margin:** Grocery – 53.01%
- **Lowest Revenue:** Food Services – 418,091.10
- **Lowest Profit Margin:** Food Services – 50.13%

### Repayment Analysis

- Total repayment records: 3,753
- Paid repayments: 2,512
- Late repayments: 1,103
- Unpaid repayments: 138
- Highest late repayment percentage: Retail – 32.12%

## 7. Statistical Analysis

A Two-Proportion Z-Test was performed using Python to compare late repayment rates between the Clothing and Retail sectors.

### Statistical Test Results

| Metric | Result |
|---|---:|
| Clothing Late Repayment Rate | 26.75% |
| Retail Late Repayment Rate | 32.12% |
| Z-Statistic | -2.3948 |
| P-Value | 0.016629 |
| Significance Level | 0.05 |

### Interpretation

Since the p-value (0.016629) is less than 0.05, the difference in late repayment proportions between Clothing and Retail is statistically significant at the 5% significance level.

Retail has a higher observed late repayment rate than Clothing.

## 8. Entity Relationship Diagram (ER Diagram)

The database contains six tables connected through primary key and foreign key relationships.

The main relationships include:

- Borrowers → Loans (One-to-Many)
- Borrowers → Repayments (One-to-Many)
- Loans → Repayments (One-to-Many)
- Lenders → Loans (One-to-Many)
- Field Partners → Loans (One-to-Many)
- Loans → Loan Financials (One-to-One)

The ER diagram was created using MySQL Workbench to understand the database structure and table relationships.

## 9. Project Structure

```text
REVENUE-MARGIN-ANALYSIS-FINTECH/
│
├── Dataset/
│   ├── borrowers.csv
│   ├── field_partner.csv
│   ├── lender.csv
│   ├── loan.csv
│   ├── loan_finance.csv
│   └── repayments.csv
│
├── SQL/
│   ├── 01_Overall_Revenue_and_Profit_Analysis.sql
│   ├── 02_Monthly_Revenue_Analysis.sql
│   ├── 03_Month_over_Month_Revenue_Growth.sql
│   ├── 04_Sector_Wise_Revenue_and_Profitability.sql
│   ├── 05_Lender_Performance_Analysis.sql
│   ├── 06_Field_Partner_Performance_Analysis.sql
│   ├── 07_Loan_Repayment_Status_Analysis.sql
│   ├── 08_Late_Repayment_Percentage_by_Sector.sql
│   ├── 09_Borrower_Repayment_Performance.sql
│   └── 10_Field_Partner_Repayment_Performance.sql
│
├── FinTech_Statistical_Analysis.ipynb
├── Finetech_ER_Diagram.mwb
├── Revenue & Margin Analysis Report.pdf
└── README.md
```

## 10. Project Deliverables

- **Dataset:** Source data used for financial and repayment analysis.
- **SQL Scripts:** Ten separate analytical SQL query files.
- **Statistical Analysis Notebook:** Python notebook containing the Two-Proportion Z-Test.
- **ER Diagram:** Database schema and table relationships.
- **Query Results Document:** Detailed query outputs, findings and business explanations.

## 11. Conclusion

This project provided practical experience in SQL-based financial analysis, database management, business performance analysis and statistical testing.

Through this project, I gained hands-on experience in analysing revenue, costs, profit margins, monthly growth, sector profitability, lender performance and repayment behaviour.

The analysis demonstrates how SQL and Python can be used together to extract meaningful business insights and support data-driven decision-making.



---


Developed as part of the Data Analytics Internship at MaMo TechnoLabs LLP.

Author: Sarthak Patel
---

*This project was completed as part of the Mamo Technolabs Data Analytics Internship.*
