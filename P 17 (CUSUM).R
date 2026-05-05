x <- c(9.45, 7.99, 9.29, 11.66, 12.16, 10.18, 8.04, 11.46, 9.2, 10.34,
       9.03, 11.47, 10.51, 9.4, 10.08, 9.37, 10.62, 10.31, 8.52, 10.84,
       10.90, 9.33, 12.29, 11.50, 10.6, 11.08, 10.38, 11.62, 11.31, 10.52)

mu_0 <- 10
mu_1 <- 11
sigma <- 1
delta <- 1

k <- delta * sigma / 2
h <- 5 * sigma

n <- length(x)

C_plus <- numeric(n)
C_minus <- numeric(n)

for (i in 1:n) {
  if (i == 1) {
    C_plus[i] <- max(0, (x[i] - mu_0 - k) / sigma)
    C_minus[i] <- max(0, (mu_0 - x[i] - k) / sigma)
  } else {
    C_plus[i] <- max(0, C_plus[i-1] + (x[i] - mu_0 - k) / sigma)
    C_minus[i] <- max(0, C_minus[i-1] + (mu_0 - x[i] - k) / sigma)
  }
}

plot(1:n, C_plus, type="o", col="blue", ylab="CUSUM", xlab="Observation", main="CUSUM Chart")
lines(1:n, C_minus, type="o", col="red")
abline(h=h, lty=2)