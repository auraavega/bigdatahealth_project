d <- read.csv("data/raw/ehr_sepsis_sample.csv")
d <- na.omit(d)
d <- d[d$age >= 18, ]
d$a <- 0
d$a[d$temperature_c > 38] <- d$a[d$temperature_c > 38] + 1
d$a[d$heart_rate > 100] <- d$a[d$heart_rate > 100] + 1
d$a[d$systolic_bp < 90] <- d$a[d$systolic_bp < 90] + 1
d$a[d$respiratory_rate > 22] <- d$a[d$respiratory_rate > 22] + 1
d$a[d$wbc > 12] <- d$a[d$wbc > 12] + 1
d$a[d$lactate > 2] <- d$a[d$lactate > 2] + 1
d$b <- ifelse(d$a >= 4, "high", "not_high")
d$c <- ifelse(d$temperature_c > 38 & d$heart_rate > 100, 1, 0)
d$e <- ifelse(d$systolic_bp < 90 & d$lactate > 2, 1, 0)
d$f <- ifelse(d$wbc > 12 & d$suspected_infection == "yes", 1, 0)
d$g <- d$c + d$e + d$f
d$h <- ifelse(d$g >= 2, "warning", "normal")
d <- d[, c("patient_id", "age", "sex", "temperature_c", "heart_rate",
           "systolic_bp", "respiratory_rate", "wbc", "lactate",
           "suspected_infection", "sepsis_label", "a", "b", "h")]
names(d)[12] <- "score"
names(d)[13] <- "risk"
names(d)[14] <- "status"
write.csv(d, "data/processed/ehr_sepsis_clean.csv", row.names = FALSE)