set.seed(1)

# Simulated data

n <- 100
p <- 10
X <- matrix(rnorm(n*p), n, p)
beta_true <- c(3, -2, rep(0, 8))
y <- X %*% beta_true + rnorm(n)

# Fit Lasso using CDA (R + Rcpp implementation)

fit <- lasso_cda(X, y, lambda = 0.5)

fit$beta       # estimated coefficients
fit$intercept  # estimated intercept

