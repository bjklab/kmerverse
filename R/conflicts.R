#' Functions that mask one another
#'
#' Lists the exports of attached kmerverse packages that share a name with an
#' export of another attached package, whether another kmerverse package or
#' any other (such as `stats` or `dplyr`). The package that comes first on the
#' search path, usually the one attached last, is the one R uses; call the
#' other with `pkg::fun()`. `library(kmerverse)` prints this list when it
#' attaches the packages. Objects that are identical in both packages are left
#' out.
#'
#' @param only Character vector of package names. If given, only conflicts in
#'   which at least one of these packages takes part are listed.
#'
#' @return A `kmerverse_conflicts` object: a named list, one element per
#'   conflicting name, giving the packages that export it in search-path order
#'   (the first one wins). It prints as a summary.
#' @export
#' @examples
#' \dontrun{
#' library(kmerverse)
#' kmerverse_conflicts()
#' }
kmerverse_conflicts <- function(only = NULL) {
  envs <- grep("^package:", search(), value = TRUE)
  envs <- stats::setNames(envs, sub("^package:", "", envs))
  objs <- invert(lapply(envs, ls_env))

  conflicts <- Filter(function(pkgs) length(pkgs) > 1, objs)
  # Only conflicts that involve a kmerverse package.
  conflicts <- Filter(function(pkgs) any(pkgs %in% core), conflicts)
  if (!is.null(only)) {
    conflicts <- Filter(function(pkgs) any(pkgs %in% only), conflicts)
  }

  conflicts <- Map(confirm_conflict, conflicts, names(conflicts))
  conflicts <- Filter(Negate(is.null), conflicts)

  structure(conflicts[order(names(conflicts))], class = "kmerverse_conflicts")
}

#' @export
format.kmerverse_conflicts <- function(x, ...) {
  if (length(x) == 0) {
    return(character())
  }
  header <- cli::rule(
    left = cli::style_bold("Conflicts"),
    right = "kmerverse_conflicts()"
  )
  winner <- vapply(x, `[[`, character(1), 1)
  losers <- vapply(
    x,
    function(pkgs) {
      paste0(cli::col_blue(pkgs[-1]), "::", collapse = ", ")
    },
    character(1)
  )
  fun <- paste0(names(x), "()")
  bullets <- paste0(
    cli::col_red(cli::symbol$cross), " ",
    cli::col_blue(winner), "::", cli::col_green(fun),
    " masks ", losers, cli::col_green(fun)
  )
  paste(c(header, bullets), collapse = "\n")
}

#' @export
print.kmerverse_conflicts <- function(x, ...) {
  if (length(x) == 0) {
    cli::cat_line("No conflicts among attached kmerverse packages.")
  } else {
    cli::cat_line(format(x, ...))
  }
  invisible(x)
}

# Drop packages whose object is identical to the winner's (e.g. a function
# re-exported from the same namespace), and drop non-functions masked by
# functions (and vice versa) since R looks them up separately when called.
confirm_conflict <- function(pkgs, name) {
  objs <- lapply(pkgs, function(pkg) get(name, pos = paste0("package:", pkg)))
  is_fun <- vapply(objs, is.function, logical(1))
  if (!any(is_fun)) {
    return(NULL)
  }
  pkgs <- pkgs[is_fun]
  objs <- objs[is_fun]
  keep <- !vapply(objs, identical, logical(1), y = objs[[1]])
  keep[1] <- TRUE
  pkgs <- pkgs[keep]
  if (length(pkgs) < 2) {
    return(NULL)
  }
  pkgs
}

ls_env <- function(env) {
  x <- ls(pos = env)
  if (identical(env, "package:base")) {
    x <- setdiff(x, ".Last.value")
  }
  x
}

invert <- function(x) {
  if (length(x) == 0) {
    return(list())
  }
  stacked <- utils::stack(x)
  tapply(as.character(stacked$ind), stacked$values, list)
}
