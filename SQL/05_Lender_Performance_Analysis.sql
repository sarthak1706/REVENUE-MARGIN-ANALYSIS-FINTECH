

USE fintech_revenue;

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