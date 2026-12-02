-- Count expected and completed logs by month.
SELECT
    strftime('%Y-%m', day) AS report_month,
    COUNT(*) AS expected_logs,
    SUM(CASE WHEN log_status = 'Complete' THEN 1 ELSE 0 END) AS complete_logs,
    ROUND(
        100.0 * SUM(CASE WHEN log_status = 'Complete' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS completion_pct
FROM documentation_checks
GROUP BY strftime('%Y-%m', day)
ORDER BY report_month;
