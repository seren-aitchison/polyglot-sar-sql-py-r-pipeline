suppressPackageStartupMessages(library(ggplot2))

df <- utils::read.csv("results/py_sar_ad_table.csv", stringsAsFactors = FALSE)
series_list <- unique(df$chem_series)

oof_pred <- numeric(nrow(df))
for (ser in series_list) {
tr <- df[df$chem_series != ser, , drop = FALSE]
te_idx <- which(df$chem_series == ser)
fit <- stats::lm(pic50 ~ clogp + mw_norm, data = tr)
oof_pred[te_idx] <- as.numeric(stats::predict(fit, newdata = df[te_idx, , drop = FALSE]))
}

df$group_cv_pred <- round(oof_pred, 4)
df$abs_err <- round(abs(df$pic50 - df$group_cv_pred), 4)
rmse <- sqrt(mean((df$pic50 - df$group_cv_pred)^2))

utils::write.csv(df, "results/polyglot_sar_group_cv_results.csv", row.names = FALSE)
utils::write.csv(
data.frame(n_compounds = nrow(df), n_series = length(series_list), group_cv_rmse = round(rmse, 4)),
"results/polyglot_sar_metrics.csv",
row.names = FALSE
)

p <- ggplot(df, aes(x = pic50, y = group_cv_pred, color = outside_ad_90)) +
geom_point(size = 2.4, alpha = 0.85) +
geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "grey50") +
labs(
title = "Polyglot SQL -> Python AD -> R Group-CV Potency Model",
subtitle = sprintf("Leave-one-series-out RMSE: %.3f pIC50 units", rmse),
x = "Observed pIC50",
y = "Group-CV Predicted pIC50",
color = "Outside 90th-Pct AD"
) +
theme_minimal(base_size = 11)

ggsave("results/polyglot_sar_group_cv.png", plot = p, width = 7.8, height = 4.6, dpi = 300)
