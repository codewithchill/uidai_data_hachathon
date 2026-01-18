# Upload all demographic data
demo1 <- read.csv("data/demographic/0_500000.csv")
demo2 <- read.csv("data/demographic/500000_1000000.csv")
demo3 <- read.csv("data/demographic/1000000_1500000.csv")
demo4 <- read.csv("data/demographic/1500000_2000000.csv")
demo5 <- read.csv("data/demographic/2000000_2071700.csv")

# Combine all these data and save in a file
demographic <- rbind(demo1, demo2, demo3, demo4, demo5)
save(demographic, file = "data/demographic/demographic.RData")

# Remove unnecessary variables from environment if not needed
rm(demo1, demo2, demo3, demo4, demo5)
