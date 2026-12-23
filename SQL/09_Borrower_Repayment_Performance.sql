
USE fintech_revenue;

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