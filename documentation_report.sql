WITH RECURSIVE calendar(day) AS (
    SELECT '2025-01-01'
    UNION ALL
    SELECT date(day, '+1 day') FROM calendar WHERE day < '2025-06-30'
  ),
  shifts(shift) AS (
    VALUES ('Morning'), ('Afternoon'), ('Night')
  ),
  expected AS (
    SELECT c.client_id, d.day, s.shift
    FROM clients AS c
    JOIN calendar AS d
      ON d.day >= c.admission_date
     AND d.day <= COALESCE(NULLIF(TRIM(c.discharge_date), ''), '2025-06-30')
    CROSS JOIN shifts AS s
  ),
  checked AS (
    SELECT e.client_id, e.day, e.shift,
      CASE
        WHEN COUNT(l.client_id) = 0 THEN 'Missing'
        WHEN COUNT(l.client_id) = 1 AND MAX(l.documentation_status) = 'Complete'
          THEN 'Complete'
        WHEN COUNT(l.client_id) = 1 AND MAX(l.documentation_status) = 'Incomplete'
          THEN 'Incomplete'
        ELSE 'Needs review'
      END AS log_status
    FROM expected AS e
    LEFT JOIN clean_daily_logs AS l
      ON e.client_id = l.client_id AND e.day = l.log_date AND e.shift = l.shift
    GROUP BY e.client_id, e.day, e.shift
  )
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
    SELECT 'All shifts' AS shift, log_status FROM checked
    UNION ALL
    SELECT shift, log_status FROM checked
)
GROUP BY shift
ORDER BY CASE shift
    WHEN 'All shifts' THEN 0
    WHEN 'Morning' THEN 1
    WHEN 'Afternoon' THEN 2
    WHEN 'Night' THEN 3
END;