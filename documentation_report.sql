  SELECT
    shift,
    COUNT(*) AS expected_logs,
    SUM(CASE WHEN log_status = 'Complete' THEN 1 ELSE 0 END) AS complete_logs,
    SUM(CASE WHEN log_status = 'Incomplete' THEN 1 ELSE 0 END) AS incomplete_logs,
    SUM(CASE WHEN log_status = 'Missing' THEN 1 ELSE 0 END) AS missing_logs,
    SUM(CASE WHEN log_status = 'Needs review' THEN 1 ELSE 0 END) AS needs_review,
    ROUND(100.0 * SUM(CASE WHEN log_status = 'Complete' THEN 1 ELSE 0 END)
          / COUNT(*), 2) AS completion_pct
FROM (
    SELECT 'All shifts' AS shift, log_status FROM documentation_checks
    UNION ALL
    SELECT shift, log_status FROM documentation_checks
)
GROUP BY shift
ORDER BY CASE shift
    WHEN 'All shifts' THEN 0
    WHEN 'Morning' THEN 1
    WHEN 'Afternoon' THEN 2
    WHEN 'Night' THEN 3
END;