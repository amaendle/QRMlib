#' QRMlib
#'
#' @keywords internal
#' @importFrom methods is
#' @importFrom timeSeries as.timeSeries is.timeSeries applySeries returns
#' @importFrom timeDate timeDate timeSequence difftimeDate
#' @importFrom timeDate timeFirstDayInMonth timeLastDayInMonth
#' @importFrom timeDate timeFirstDayInQuarter timeLastDayInQuarter
"_PACKAGE"

#This is zzz.R.
#This code should be executed immediately if a library(QRMlib) call is executed.
.First.lib <- function(libname, pkgname)
{
  library.dynam("QRMlib", pkgname, libname, file.ext = .Platform$dynlib.ext);
}
#The .Last.lib function has been altered from function(lib,pkg) to function(libpath)in R-2.10
.Last.lib <- function(libpath)
{
  #consequently the 2nd (pkg) parameter has been eliminated from library.dynam.unload():
  library.dynam.unload("QRMlib",libpath,file.ext = .Platform$dynlib.ext);
}

#' @exportPattern "^[^\\.]"
NULL

#' @importFrom graphics abline axis axis.POSIXct box close.screen contour grid lines mtext par persp screen split.screen title
#' @importFrom methods as getClass new representation setClass
#' @importFrom stats cor cor.test dexp dgamma dnorm dt integrate ks.test mahalanobis na.omit nlminb optim pchisq pexp pgamma plot.stepfun pnorm ppoints pt qbeta qchisq qexp qnorm qt rbinom rchisq rgamma rnorm runif spline stepfun uniroot var
