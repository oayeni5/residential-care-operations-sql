run_reports <- function() {
  # Find the database in the project folder.
  db_file <- list.files(
    pattern = "^residential_care\\.sqlite$",
    recursive = TRUE, full.names = TRUE
  )
  if (length(db_file) != 1L) {
    stop("Expected one residential_care.sqlite file in the project folder.")
  }
  
  care_db <- DBI::dbConnect(RSQLite::SQLite(), db_file,
                            flags = RSQLite::SQLITE_RO)
  on.exit(DBI::dbDisconnect(care_db))
  
  # Create the shared view for the documentation reports.
  checks_sql <- paste(
    readLines("documentation_checks.sql", warn = FALSE),
    collapse = "\n"
  )
  DBI::dbExecute(care_db, checks_sql)
  
  # Run each SQL file and save its report.
  reports <- c("documentation_report", "incident_report",
               "appointment_followup_report",
               "monthly_documentation_report")
  dir.create("outputs", showWarnings = FALSE)
  
  for (report in reports) {
    sql <- paste(readLines(paste0(report, ".sql"), warn = FALSE),
                 collapse = "\n")
    result <- DBI::dbGetQuery(care_db, sql)
    write.csv(result, file.path("outputs", paste0(report, ".csv")),
              row.names = FALSE)
    print(result)
  }
  
  # Make the charts after saving the reports.
  plots <- c("plot_shift_documentation.R",
             "plot_monthly_documentation.R",
             "plot_appointment_followups.R")
  
  for (plot_script in plots) {
    message("Running ", plot_script)
    source(plot_script, local = new.env())
  }
}

run_reports()
