use finetech_revenue;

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