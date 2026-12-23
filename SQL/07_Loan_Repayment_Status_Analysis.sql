

USE fintech_revenue;

SELECT
    repayment_status,
    COUNT(*) AS total_repayments,
    ROUND(SUM(amount_paid), 2) AS total_amount_paid,
    ROUND(AVG(amount_paid), 2) AS average_amount_paid

FROM repayments

GROUP BY repayment_status
ORDER BY total_repayments DESC;