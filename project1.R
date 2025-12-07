## Course Project 1 – Exploratory Data Analysis
## Bütün qrafiklər: plot1.png, plot2.png, plot3.png, plot4.png

## 1. Datani oxumaq ----
# Fayl eyni qovluqdadırsa, adını birbaşa yaza bilərik
data_full <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

## 2. Yalnız 1 və 2 fevral 2007-ni seçmək ----
data_sub <- subset(
  data_full,
  Date %in% c("1/2/2007", "2/2/2007")
)

## 3. Tarix və saatı birləşdirib DateTime sütunu yaratmaq ----
data_sub$DateTime <- strptime(
  paste(data_sub$Date, data_sub$Time),
  format = "%d/%m/%Y %H:%M:%S"
)

## 4. Plot 1 – Histogram (Global_active_power) ----
png("plot1.png", width = 480, height = 480)
hist(
  data_sub$Global_active_power,
  col = "red",
  main = "Global Active Power",
  xlab = "Global Active Power (kilowatts)"
)
dev.off()

## 5. Plot 2 – Zaman qrafiki (Global_active_power) ----
png("plot2.png", width = 480, height = 480)
plot(
  data_sub$DateTime,
  data_sub$Global_active_power,
  type = "l",
  xlab = "",
  ylab = "Global Active Power (kilowatts)"
)
dev.off()

## 6. Plot 3 – Sub_metering 1, 2, 3 eyni qrafikdə ----
png("plot3.png", width = 480, height = 480)
plot(
  data_sub$DateTime,
  data_sub$Sub_metering_1,
  type = "l",
  xlab = "",
  ylab = "Energy sub metering"
)
lines(data_sub$DateTime, data_sub$Sub_metering_2, col = "red")
lines(data_sub$DateTime, data_sub$Sub_metering_3, col = "blue")
legend(
  "topright",
  legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
  col    = c("black", "red", "blue"),
  lty    = 1,
  bty    = "n"
)
dev.off()

## 7. Plot 4 – 2x2 panel qrafikləri ----
png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))

# (1,1) – Global_active_power
plot(
  data_sub$DateTime,
  data_sub$Global_active_power,
  type = "l",
  xlab = "",
  ylab = "Global Active Power"
)

# (1,2) – Voltage
plot(
  data_sub$DateTime,
  data_sub$Voltage,
  type = "l",
  xlab = "datetime",
  ylab = "Voltage"
)

# (2,1) – Sub_meterings
plot(
  data_sub$DateTime,
  data_sub$Sub_metering_1,
  type = "l",
  xlab = "",
  ylab = "Energy sub metering"
)
lines(data_sub$DateTime, data_sub$Sub_metering_2, col = "red")
lines(data_sub$DateTime, data_sub$Sub_metering_3, col = "blue")
legend(
  "topright",
  legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
  col    = c("black", "red", "blue"),
  lty    = 1,
  bty    = "n",
  cex    = 0.8
)

# (2,2) – Global_reactive_power
plot(
  data_sub$DateTime,
  data_sub$Global_reactive_power,
  type = "l",
  xlab = "datetime",
  ylab = "Global Reactive Power"
)

dev.off()
