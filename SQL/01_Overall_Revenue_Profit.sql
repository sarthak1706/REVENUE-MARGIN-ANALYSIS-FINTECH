USE fintech_revenue;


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