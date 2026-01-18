# Upload all necessary enrollment files
enrol1 <- read.csv("data/enrolment/0_500000.csv")
enrol2 <- read.csv("data/enrolment/500000_1000000.csv")
enrol3 <- read.csv("data/enrolment/1000000_1006029.csv")

# Combine all the data and save it into a file for future reference.
enrolment <- rbind(enrol1, enrol2, enrol3)
save(enrolment, file = "data/enrolment/enrolment.RData")

# Remove unnecessary variables from the environment.
rm(enrol1, enrol2, enrol3)
