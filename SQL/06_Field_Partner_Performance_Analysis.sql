

USE fintech_revenue;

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