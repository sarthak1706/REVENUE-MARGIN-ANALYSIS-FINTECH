# Revenue & Margin Analysis – FinTech

### Mamo Technolabs – Data Analytics Internship | Task 2

## 1. Project Introduction

The **Revenue & Margin Analysis – FinTech** project focuses on analysing the financial performance of a micro-lending startup serving small shop owners.

The project uses SQL and Python to analyse revenue, operational costs, net profit, profit margins, monthly revenue growth, sector-wise profitability, lender performance, field partner performance and loan repayment behaviour.

## 2. Project Objectives

- Analyse overall revenue, total cost and net profit.
- Calculate monthly revenue and Month-over-Month (MoM) growth.
- Identify the highest and lowest performing sectors.
- Analyse lender and field partner financial performance.
- Examine repayment status and late repayment patterns.
- Compare late repayment rates using statistical testing.
- Understand database structure and relationships through an ER diagram.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| MySQL Workbench | Database management and SQL queries |
| SQL | Data analysis and business queries |
| Python | Statistical analysis |
| Google Colab | Running Python notebook |
| Pandas | Data analysis |
| Matplotlib | Data visualization |
| GitHub | Project storage and documentation |

## 4. Database Description

The project uses a database named `fintech_revenue` containing six tables.

| Table Name | Records |
|---|---:|
| borrowers | 300 |
| field_partners | 20 |
| lenders | 40 |
| loans | 500 |
| repayments | 3,753 |
| loan_financials | 500 |

**Total records: 5,113**

## 5. SQL Analysis

A total of 10 analytical SQL queries were performed.

The analysis covers:

1. Overall Revenue and Profit Analysis
2. Monthly Revenue Analysis
3. Month-over-Month Revenue Growth
4. Sector-wise Revenue and Profitability
5. Lender Performance
6. Field Partner Financial Performance
7. Repayment Status Analysis
8. Late Repayment Percentage by Sector
9. Borrower Repayment Performance
10. Field Partner Repayment Performance

### SQL Concepts Used

- INNER JOIN
- GROUP BY and ORDER BY
- Aggregate Functions
- Common Table Expressions (CTEs)
- Window Functions
- LAG()
- CASE Statements
- Date Functions

## 6. Key Business Findings

- Total Revenue: 2,577,780.13
- Total Cost: 1,247,295.03
- Net Profit: 1,330,485.10
- Overall Profit Margin: 51.61%
- Highest Revenue Sector: Clothing
- Highest Net Profit Sector: Retail
- Highest Profit Margin Sector: Grocery
- Highest Late Repayment Percentage: Retail (32.12%)

## 7. Statistical Analysis

A Two-Proportion Z-Test was performed using Python to compare late repayment rates between Clothing and Retail sectors.

| Metric | Result |
|---|---:|
| Clothing Late Rate | 26.75% |
| Retail Late Rate | 32.12% |
| Z-Statistic | -2.3948 |
| P-Value | 0.016629 |

Since the p-value is less than 0.05, the difference in late repayment proportions is statistically significant at the 5% significance level.

## 8. Entity Relationship Diagram (ER Diagram)

The ER diagram represents the relationships between the six database tables:

- Borrowers and Loans
- Borrowers and Repayments
- Loans and Repayments
- Lenders and Loans
- Field Partners and Loans
- Loans and Loan Financials

## 9. Project Files

- `Dataset/` – Project dataset files.
- `FinTech_Revenue_Margin_Analysis.sql` – Ten analytical SQL queries.
- `Mamo_Technolabs_Task2_FinTech_Database.sql` – Database creation and data loading script.
- `FinTech_Statistical_Analysis.ipynb` – Python statistical analysis notebook.
- `Finetech_ER_Diagram.mwb` – MySQL Workbench ER diagram.
- `Revenue & Margin Analysis Report.pdf` – Query results and business analysis report.

## 10. Conclusion

This project provided practical experience in SQL-based financial analysis, database management, business performance analysis and statistical testing.

It helped develop an understanding of revenue and margin analysis, repayment behaviour, sector profitability and data-driven business insights.

Developed as part of the Data Analytics Internship at MaMo TechnoLabs LLP.

Author: Sarthak Patel
---

*This project was completed as part of the Mamo Technolabs Data Analytics Internship.*
