-- TASK 2: REVENUE & MARGIN ANALYSIS – FINTECH

USE fintech_revenue;

-- Query 1: Overall Revenue and Profit Analysis


SELECT
    ROUND(SUM(interest_revenue + processing_fee_revenue), 2)
        AS total_revenue,

    ROUND(SUM(funding_cost + operating_cost), 2)
        AS total_cost,

    ROUND(SUM(interest_revenue + processing_fee_revenue
        - funding_cost - operating_cost), 2)
        AS net_profit,

    ROUND(
        SUM(interest_revenue + processing_fee_revenue
            - funding_cost - operating_cost)
        / NULLIF(SUM(interest_revenue + processing_fee_revenue), 0)
        * 100, 2
    ) AS profit_margin_percentage

FROM loan_financials;

-- Query 2: Monthly Revenue Analysis
SELECT
    DATE_FORMAT(l.loan_date, '%Y-%m') AS month,

    COUNT(l.loan_id) AS total_loans,

    ROUND(SUM(lf.interest_revenue), 2) AS interest_revenue,

    ROUND(SUM(lf.processing_fee_revenue), 2)
        AS processing_fee_revenue,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue), 2) AS total_revenue

FROM loans l
JOIN loan_financials lf
    ON l.loan_id = lf.loan_id

GROUP BY DATE_FORMAT(l.loan_date, '%Y-%m')
ORDER BY month;

-- Query 3: Month-over-Month Revenue Growth
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(l.loan_date, '%Y-%m') AS month,

        SUM(lf.interest_revenue
            + lf.processing_fee_revenue) AS total_revenue

    FROM loans l
    JOIN loan_financials lf
        ON l.loan_id = lf.loan_id

    GROUP BY DATE_FORMAT(l.loan_date, '%Y-%m')
),

revenue_growth AS (
    SELECT
        month,
        total_revenue,

        LAG(total_revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue

    FROM monthly_revenue
)

SELECT
    month,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(
        (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_percentage

FROM revenue_growth
ORDER BY month;

-- Query 4: Sector-wise Revenue and Profitability
SELECT
    l.sector,

    COUNT(l.loan_id) AS total_loans,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue), 2) AS total_revenue,

    ROUND(SUM(lf.funding_cost
        + lf.operating_cost), 2) AS total_cost,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue
        - lf.funding_cost
        - lf.operating_cost), 2) AS net_profit,

    ROUND(
        SUM(lf.interest_revenue
            + lf.processing_fee_revenue
            - lf.funding_cost
            - lf.operating_cost)
        / NULLIF(SUM(lf.interest_revenue
            + lf.processing_fee_revenue), 0) * 100,
        2
    ) AS profit_margin_percentage

FROM loans l
JOIN loan_financials lf
    ON l.loan_id = lf.loan_id

GROUP BY l.sector
ORDER BY profit_margin_percentage DESC;

-- Query 5: Lender Performance Analysis
SELECT
    le.lender_id,
    le.lender_name,

    COUNT(l.loan_id) AS total_loans,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue), 2) AS total_revenue,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue
        - lf.funding_cost
        - lf.operating_cost), 2) AS net_profit

FROM lenders le

JOIN loans l
    ON le.lender_id = l.lender_id

JOIN loan_financials lf
    ON l.loan_id = lf.loan_id

GROUP BY le.lender_id, le.lender_name
ORDER BY net_profit DESC;

-- Query 6: Field Partner Performance Analysis
SELECT
    fp.partner_id,
    fp.partner_name,

    COUNT(l.loan_id) AS total_loans,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue), 2) AS total_revenue,

    ROUND(SUM(lf.interest_revenue
        + lf.processing_fee_revenue
        - lf.funding_cost
        - lf.operating_cost), 2) AS net_profit

FROM field_partners fp

JOIN loans l
    ON fp.partner_id = l.partner_id

JOIN loan_financials lf
    ON l.loan_id = lf.loan_id

GROUP BY fp.partner_id, fp.partner_name
ORDER BY net_profit DESC;

-- Query 7: Loan Repayment Status Analysis
SELECT
    repayment_status,

    COUNT(*) AS total_repayments,

    ROUND(SUM(amount_paid), 2) AS total_amount_paid,

    ROUND(AVG(amount_paid), 2) AS average_amount_paid

FROM repayments

GROUP BY repayment_status
ORDER BY total_repayments DESC;

-- Query 8: Late Repayment Percentage by Sector
SELECT
    l.sector,

    COUNT(*) AS total_repayments,

    SUM(
        CASE
            WHEN r.repayment_status = 'Late'
            THEN 1 ELSE 0
        END
    ) AS late_repayments,

    ROUND(
        SUM(
            CASE
                WHEN r.repayment_status = 'Late'
                THEN 1 ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS late_percentage

FROM loans l

JOIN repayments r
    ON l.loan_id = r.loan_id

GROUP BY l.sector
ORDER BY late_percentage DESC;

-- Query 9: Borrower Repayment Performance
SELECT
    borrower_id,

    COUNT(*) AS total_repayments,

    SUM(
        CASE WHEN repayment_status = 'Paid'
        THEN 1 ELSE 0 END
    ) AS paid_repayments,

    SUM(
        CASE WHEN repayment_status = 'Late'
        THEN 1 ELSE 0 END
    ) AS late_repayments,

    SUM(
        CASE WHEN repayment_status = 'Unpaid'
        THEN 1 ELSE 0 END
    ) AS unpaid_repayments

FROM repayments

GROUP BY borrower_id
ORDER BY late_repayments DESC
LIMIT 10;

-- Query 10: Field Partner Repayment Performance
SELECT
    fp.partner_id,
    fp.partner_name,

    COUNT(r.repayment_id) AS total_repayments,

    SUM(
        CASE WHEN r.repayment_status = 'Paid'
        THEN 1 ELSE 0 END
    ) AS paid_repayments,

    SUM(
        CASE WHEN r.repayment_status = 'Late'
        THEN 1 ELSE 0 END
    ) AS late_repayments,

    SUM(
        CASE WHEN r.repayment_status = 'Unpaid'
        THEN 1 ELSE 0 END
    ) AS unpaid_repayments

FROM field_partners fp

JOIN loans l
    ON fp.partner_id = l.partner_id

JOIN repayments r
    ON l.loan_id = r.loan_id

GROUP BY fp.partner_id, fp.partner_name
ORDER BY late_repayments DESC;