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
  
  # Run each SQL file and save its report.
  reports <- c("documentation_report", "incident_report",
               "appointment_followup_report")
  dir.create("outputs", showWarnings = FALSE)
  
  for (report in reports) {
    sql <- paste(readLines(paste0(report, ".sql"), warn = FALSE),
                 collapse = "\n")
    result <- DBI::dbGetQuery(care_db, sql)
    write.csv(result, file.path("outputs", paste0(report, ".csv")),
              row.names = FALSE)
    print(result)
  }
}

run_reports()
