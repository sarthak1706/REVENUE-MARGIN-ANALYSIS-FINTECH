

USE fintech_revenue;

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