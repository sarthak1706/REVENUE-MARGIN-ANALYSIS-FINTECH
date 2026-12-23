

USE fintech_revenue;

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