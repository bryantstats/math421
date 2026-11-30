#' Summarize a numeric vector
#'
#' Returns the count, mean, standard deviation, minimum and maximum of a
#' numeric vector. Missing values are removed before computing.
#'
#' @param x A numeric vector.
#' @param digits Number of decimal places to round to. Default is 2.
#'
#' @return A named numeric vector with elements `n`, `mean`, `sd`,
#'   `min` and `max`.
#' @export
#'
#' @examples
#' summarize_numeric(c(1, 2, 3, NA, 10))
#' summarize_numeric(mtcars$mpg, digits = 1)
summarize_numeric <- function(x, digits = 2) {
  if (!is.numeric(x)) {
    stop("`x` must be a numeric vector.", call. = FALSE)
  }
  x <- x[!is.na(x)]
  out <- c(
    n    = length(x),
    mean = mean(x),
    sd   = stats::sd(x),
    min  = min(x),
    max  = max(x)
  )
  round(out, digits)
}
