\name{edf}
\alias{edf}
\title{
  Empirical Distribution Function
}
\description{
calculates the empirical distribution function at each element of a vector of observations
}
\usage{
edf(v, adjust=FALSE)
}
\arguments{
\item{v}{
a vector
}
\item{adjust}{
should the denominator be adjusted to be (n+1)? The default is FALSE
}
}
\value{
vector of probabilities
}
\examples{
data(smi);
data(ftse100);
  ftse100 <- timeSeries::as.timeSeries(
    zoo::as.zoo(ftse100, order.by = attr(ftse100, "positions")))
TS1 <- window(ftse100, "1990-11-09", "2004-03-25");
TS1Augment <- timeSeries::alignDailySeries(TS1, method="before"); #gives 3490 observations
  smi <- timeSeries::as.timeSeries(
    zoo::as.zoo(smi, order.by = attr(smi, "positions")))
TS2Augment <- timeSeries::alignDailySeries(smi, method="before");
  colnames(TS1Augment@.Data) <- "ftse100"
  TS1Augment@units <- "ftse100"
  colnames(TS2Augment@.Data) <- "smi"
  TS2Augment@units <- "smi"
INDEXES.RAW <- timeSeries::merge(TS1Augment,TS2Augment);
rm(TS1, TS1Augment, TS2Augment);
INDEXES <- mk.returns(INDEXES.RAW);
PARTIALINDEXES <- window(INDEXES, "1994-01-01", "2003-12-31");
#Now create a data matrix from the just-created timeSeries
data <- timeSeries::series(PARTIALINDEXES); #data <- seriesData(PARTIALINDEXES);
#Keep only the data items which are non-zero for both smi and ftse100
data <- data[data[,1]!=0 & data[,2] !=0,];
# Construct pseudo copula data. The 2nd parameter is MARGIN=2
#when applying to columns and 1 applied to rows. Hence this says to
#apply the 'edf()' empirical distribtion function() to the columns
#of the data.
Udata <- apply(data,2,edf,adjust=1);
plot(Udata);
}
\keyword{utilities}
