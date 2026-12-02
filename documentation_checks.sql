CREATE TEMP VIEW documentation_checks AS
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
SELECT client_id, day, shift, log_status FROM checked;