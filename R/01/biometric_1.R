# Upload all biometric data
bio1 <- read.csv("data/biometric/0_500000.csv")
bio2 <- read.csv("data/biometric/500000_1000000.csv")
bio3 <- read.csv("data/biometric/1000000_1500000.csv")
bio4 <- read.csv("data/biometric/1500000_1861108.csv")

# Combine all these data and save in a file
biometric <- rbind(bio1, bio2, bio3, bio4)
save(biometric, file = "data/biometric/biometric.RData")

# Remove unnecesary data if not needed
rm(bio1, bio2, bio3, bio4)
