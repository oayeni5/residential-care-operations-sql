# Residential Care Operations Analysis in SQL

This project uses synthetic residential care data to show how an
administrator can track shift documentation, incidents, and appointment
follow-ups. The reports cover January through June 2025 and run in RStudio
using SQL and SQLite.

## Results

### Shift documentation

Across all shifts, 1,167 of 1,338 expected logs were complete (87.22%).
Afternoon had the most missing logs (33) and the lowest completion rate
(84.98%).

![Stacked bar chart showing complete, incomplete, and missing logs by shift](outputs/shift_documentation.png)

[View the detailed shift report](outputs/documentation_report.csv)

### Monthly documentation completion

The completion rate was 91.85% in January and 84.44% in June. Each month's
rate uses all expected logs for that month, including shifts with missing logs.

![Line chart showing monthly documentation completion from January to June 2025](outputs/monthly_documentation.png)

[View the monthly documentation report](outputs/monthly_documentation_report.csv)

### Incident rate

| Measure | Result |
|---|---:|
| Recorded incidents | 31 |
| Resident-days | 446 |
| Incidents per 100 resident-days | 6.95 |

One resident-day represents one resident in care for one day.

[View the incident rate report](outputs/incident_report.csv)

### Appointment follow-ups

Of nine appointment follow-ups due, six were completed on time, one was
completed late, and two were still open on June 30.

![Bar chart showing appointment follow-ups completed on time, completed late, and still open](outputs/appointment_followups.png)

[View the appointment follow-up report](outputs/appointment_followup_report.csv)

## How I built the reports

- Created a calendar of days each resident was in care, including
  admission and discharge days.
- Matched expected shifts to log records so missing logs could be counted
  separately from incomplete logs.
- Used one shared SQLite view for the shift and monthly documentation
  reports so both use the same rules.
- Counted incidents that matched a resident-day in the reporting period.
- Classified required follow-ups by due date and completion date.
- Used R to create three charts from the SQL reports.

## Run the project

Open the project folder in RStudio. Install the packages if needed.

```r
install.packages(c("DBI", "RSQLite"))
```

Run this command from the project folder.

```r
source("run_reports.R")
```

The script opens the included synthetic SQLite database in read-only mode
and saves four CSV reports and three PNG charts in `outputs`.

All records and results are synthetic and were created for this portfolio.