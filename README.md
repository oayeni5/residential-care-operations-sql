# Residential Care Operations Analysis in SQL

This project uses synthetic residential care data to show how an
administrator can track shift documentation, incidents, and appointment
follow-ups. The reports cover January through June 2025 and run in RStudio
using SQL and SQLite.

## Results

| Shift | Expected logs | Complete | Incomplete | Missing | Completion |
|---|---:|---:|---:|---:|---:|
| All shifts | 1,338 | 1,167 | 88 | 83 | 87.22% |
| Morning | 446 | 391 | 30 | 25 | 87.67% |
| Afternoon | 446 | 379 | 34 | 33 | 84.98% |
| Night | 446 | 397 | 24 | 25 | 89.01% |

Afternoon had the most missing logs and the lowest completion rate.
There were 31 incidents over 446 resident-days, or 6.95 per 100
resident-days. Of nine appointment follow-ups due, six were completed
on time, one was completed late, and two were still open on June 30.

## How I built the reports

- Created a calendar of days each resident was in care, including
  admission and discharge days.
- Matched expected shifts to the log records so a shift with no log
  could be counted separately from an incomplete log.
- Counted incidents that matched a resident-day in the reporting period.
- Classified required follow-ups by due date and completion date.

## Run the project

Open the project folder in RStudio. Install the packages if needed:

    install.packages(c("DBI", "RSQLite"))

Run:

    source("run_reports.R")

The script opens the included synthetic SQLite database in read-only
mode and recreates all three reports.

- [Shift documentation](outputs/documentation_report.csv)
- [Incident rate](outputs/incident_report.csv)
- [Appointment follow-ups](outputs/appointment_followup_report.csv)

All records and results are synthetic and were created for this portfolio.