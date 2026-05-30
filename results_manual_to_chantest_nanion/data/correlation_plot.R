library(readr)
library(corrplot)
filepath <- "manual_training.csv"
data1 <- read_csv(filepath, show_col_types = FALSE)
data1 <- data1[1:11]
data1 <- na.omit(data1)

filepath <- "manual_testing.csv"
data2 <- read_csv(filepath, show_col_types = FALSE)
data2 <- data2[1:11]
data2 <- na.omit(data2)

data<-rbind(data1,data2)

cormat <- cor(data)
corrplot(cormat,
         addCoef.col = "white",
         method = "color",
         type = "lower",
         addgrid.col = "black",
         number.cex = 1,
         number.digits = 1,
         bg = "blue",
         tl.col = "black", )
         