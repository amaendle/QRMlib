\name{fit.st}
\alias{fit.st}
\title{
  Fit Student t Distribution
}
\description{
fits univariate Student's t distribution
}
\usage{
fit.st(data)
}
\arguments{
\item{data}{
vector of data
}
}
\value{
list containing parameter estimates, standard errors and details of fit
}
\details{
see page 75 of QRM
}
\seealso{
   \code{\link{fit.NH}},
   \code{\link{fit.mNH}},
   \code{\link{fit.mst}}
}
\examples{
data(DJ);
#DJ <- timeSeries::as.timeSeries(
#        zoo::as.zoo(DJ, order.by = attr(DJ, "positions")))
Ret.DJ <- mk.returns(DJ);
Ret.DJ <- timeSeries::as.timeSeries(
        zoo::as.zoo(Ret.DJ, order.by = attr(Ret.DJ, "positions")))
window1.start <- timeDate::timeDate("01/01/1993",format="\%m/\%d/\%Y");
window1.end <-  timeDate::timeDate("12/31/2000",format="\%m/\%d/\%Y");
sample1 <- (timeSeries::time(Ret.DJ) > window1.start
     & timeSeries::time(Ret.DJ) < window1.end);
#sample1 <- (seriesPositions(Ret.DJ) > window1.start
#     & seriesPositions(Ret.DJ) < window1.end);
DJ30daily <- Ret.DJ[sample1,];
DJ30daily <- 100*timeSeries::series(DJ30daily);
#DJ30daily <- 100*seriesData(DJ30daily);
rseries <- DJ30daily[,"MSFT"];
mod.t <- fit.st(rseries);
}
\keyword{methods}

