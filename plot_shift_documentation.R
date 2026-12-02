# Read the report and keep the individual shifts.
report <- read.csv("outputs/documentation_report.csv")
shifts <- report[report$shift != "All shifts", ]
shifts <- shifts[rev(seq_len(nrow(shifts))), ]

# Convert counts to percentages within each shift.
counts <- rbind(
  Complete = shifts$complete_logs,
  Incomplete = shifts$incomplete_logs,
  Missing = shifts$missing_logs,
  `Needs review` = shifts$needs_review
)
stopifnot(all(colSums(counts) == shifts$expected_logs))
percent <- sweep(counts, 2, shifts$expected_logs, "/") * 100

# Save the chart. Show only statuses that occur in the data.
used <- rowSums(counts) > 0
colors <- c("#176B87", "#E4A84B", "#C75B57", "#777777")

png("outputs/shift_documentation.png", width = 1200, height = 570, res = 150)
par(mar = c(4.5, 7, 6, 2))

bars <- barplot(
  percent[used, , drop = FALSE],
  names.arg = shifts$shift,
  horiz = TRUE, las = 1, axes = FALSE,
  xlim = c(0, 100), col = colors[used], border = NA,
  xlab = "Percent of expected logs"
)
axis(1, at = seq(0, 100, 20), labels = paste0(seq(0, 100, 20), "%"))
text(percent["Complete", ] / 2, bars,
     sprintf("%.2f%%", percent["Complete", ]), col = "white")
title("Shift Documentation Completion", line = 3.5)
legend("top", inset = c(0, -0.17), xpd = NA, horiz = TRUE, bty = "n",
       legend = rownames(counts)[used], fill = colors[used], border = NA)

dev.off()
