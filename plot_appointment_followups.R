# Read the follow-up counts.
followup <- read.csv("outputs/appointment_followup_report.csv")
counts <- c(
  "Open on June 30" = followup$open_on_june_30,
  "Completed late" = followup$completed_late,
  "Completed on time" = followup$completed_on_time
)

# Check that the three groups add up to the number due.
stopifnot(sum(counts) == followup$followups_due)

# Save the chart.
png("outputs/appointment_followups.png", width = 1200, height = 550, res = 150)
par(mar = c(5.5, 10, 4, 2))

bars <- barplot(
  counts, horiz = TRUE, las = 1, axes = FALSE,
  xlim = c(0, max(counts) + 1),
  col = c("#C75B57", "#E4A84B", "#176B87"), border = NA,
  main = "Appointment Follow-up Status",
  xlab = "Number of follow-ups"
)

axis(1, at = 0:max(counts))
text(counts, bars, labels = counts, pos = 4)
mtext("Synthetic residential care data", side = 1, line = 4)

dev.off()
