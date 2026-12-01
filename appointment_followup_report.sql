-- Review follow-ups due from January through June 2025
WITH due_followups AS (
    SELECT date(followup_due_date) AS due_date,
           date(followup_completed_date) AS completed_date
    FROM clean_appointments
    WHERE followup_required = 'Yes'
      AND date(followup_due_date) BETWEEN '2025-01-01' AND '2025-06-30'
)
SELECT
    COUNT(*) AS followups_due,
    COUNT(CASE WHEN completed_date <= due_date THEN 1 END)
        AS completed_on_time,
    COUNT(CASE WHEN completed_date > due_date
                AND completed_date <= '2025-06-30' THEN 1 END)
        AS completed_late,
    COUNT(CASE WHEN completed_date IS NULL
                 OR completed_date > '2025-06-30' THEN 1 END)
        AS open_on_june_30
FROM due_followups;