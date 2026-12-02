par(cex=1.4)
curve(
	exp(x), from=-4, to=4
	, xlab="linear predictor", ylab="Expected count"
)
curve(
	exp(x), from=-4, to=4
	, xlab="linear predictor", ylab="Expected count"
	, log="y"
)
