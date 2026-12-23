use fintech_revenue;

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