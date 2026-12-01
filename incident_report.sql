WITH RECURSIVE calendar(day) AS (
    SELECT '2025-01-01'
    UNION ALL
    SELECT date(day, '+1 day') FROM calendar WHERE day < '2025-06-30'
  ),
  resident_days AS (
    SELECT c.client_id, d.day
    FROM clients AS c
    JOIN calendar AS d
      ON d.day >= c.admission_date
     AND d.day <= COALESCE(NULLIF(TRIM(c.discharge_date), ''), '2025-06-30')
  ),
  totals AS (
    SELECT
      (SELECT COUNT(*) FROM resident_days) AS resident_days,
      (SELECT COUNT(*)
       FROM clean_incidents AS i
       WHERE EXISTS (
         SELECT 1
         FROM resident_days AS r
         WHERE r.client_id = i.client_id AND r.day = date(i.incident_date)
       )) AS incidents
  )
  SELECT incidents, resident_days,
         ROUND(100.0 * incidents / NULLIF(resident_days, 0), 2)
           AS incidents_per_100_resident_days
  FROM totals