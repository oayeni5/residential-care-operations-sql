# Read the monthly report and make short month labels.
monthly <- read.csv("outputs/monthly_documentation_report.csv")
month_date <- as.Date(paste0(monthly$report_month, "-01"))
month_position <- seq_len(nrow(monthly))

# Save the line chart.
png("outputs/monthly_documentation.png", width = 1200, height = 600, res = 150)
par(mar = c(5.5, 5, 3.5, 2))

plot(
  month_position, monthly$completion_pct,
  type = "n", xaxt = "n", yaxt = "n", bty = "n",
  xlim = range(month_position) + c(-0.35, 0.35),
  ylim = c(80, 100),
  xlab = "Month in 2025",
  ylab = "Percent of expected logs completed",
  main = "Monthly Documentation Completion"
)

ticks <- seq(80, 100, by = 5)
abline(h = ticks, col = "gray90")
axis(1, at = month_position, labels = format(month_date, "%b"))
axis(2, at = ticks, labels = paste0(ticks, "%"), las = 1)

lines(month_position, monthly$completion_pct,
      type = "o", pch = 19, lwd = 2, col = "#176B87")
text(month_position, monthly$completion_pct,
     sprintf("%.2f%%", monthly$completion_pct), pos = 3)
mtext("Synthetic residential care data", side = 1, line = 4)

dev.off()
