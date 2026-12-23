USE fintech_revenue;

SELECT
    l.sector,
    COUNT(*) AS total_repayments,

    SUM(
        CASE
            WHEN r.repayment_status = 'Late' THEN 1
            ELSE 0
        END
    ) AS late_repayments,

    ROUND(
        SUM(
            CASE
                WHEN r.repayment_status = 'Late' THEN 1
                ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS late_percentage

FROM loans l
JOIN repayments r
    ON l.loan_id = r.loan_id

WHERE l.sector IN ('Retail', 'Clothing')

GROUP BY l.sector;