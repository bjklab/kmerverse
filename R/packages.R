#' The kmerverse packages
#'
#' The packages that `library(kmerverse)` attaches, in the order it attaches
#' them.
#'
#' @param include_self Include kmerverse itself?
#'
#' @return A character vector of package names.
#' @export
#' @examples
#' kmerverse_packages()
kmerverse_packages <- function(include_self = FALSE) {
  if (include_self) c(core, "kmerverse") else core
}

#' Check that the kmerverse packages are installed and up to date
#'
#' Compares the installed version of each kmerverse package with the minimum
#' version kmerverse requires and, if `check_github = TRUE`, with the version
#' on the package's GitHub `main` branch. Prints the command that reinstalls
#' any that are behind.
#'
#' @param check_github Also read each package's latest version from GitHub?
#'   Needs an internet connection.
#'
#' @return Invisibly, a data frame with one row per package: `package`,
#'   `installed`, `required` and (if `check_github`) `github` versions, and
#'   `behind`, `TRUE` if the installed version is missing or older than the
#'   required (or GitHub) version.
#' @export
#' @examples
#' \dontrun{
#' kmerverse_sitrep()
#' kmerverse_sitrep(check_github = TRUE)
#' }
kmerverse_sitrep <- function(check_github = FALSE) {
  pkgs <- kmerverse_packages()
  installed <- vapply(pkgs, installed_version, character(1))
  required <- required_versions()[pkgs]

  out <- data.frame(
    package = pkgs,
    installed = installed,
    required = unname(required),
    stringsAsFactors = FALSE,
    row.names = NULL
  )
  target <- out$required
  if (check_github) {
    out$github <- vapply(pkgs, github_version, character(1))
    target <- ifelse(is.na(out$github), out$required, out$github)
  }
  out$behind <- is.na(out$installed) |
    numeric_version(ifelse(is.na(out$installed), "0", out$installed)) <
      numeric_version(target)

  cli::cat_line(cli::rule(left = cli::style_bold("kmerverse packages")))
  for (i in seq_len(nrow(out))) {
    mark <- if (out$behind[i]) {
      cli::col_red(cli::symbol$cross)
    } else {
      cli::col_green(cli::symbol$tick)
    }
    have <- if (is.na(out$installed[i])) "not installed" else out$installed[i]
    want <- paste0(">= ", out$required[i])
    if (check_github) {
      want <- paste0(want, ", GitHub ", out$github[i])
    }
    cli::cat_line(
      mark, " ", cli::col_blue(format(out$package)[i]), " ",
      format(have, width = 13), " (", want, ")"
    )
  }

  if (any(out$behind)) {
    cli::cat_line()
    cli::cat_line("Update with:")
    repos <- paste0("\"bjklab/", out$package[out$behind], "\"")
    cli::cat_line(
      "  remotes::install_github(c(", paste(repos, collapse = ", "), "))"
    )
  } else {
    cli::cat_line()
    cli::cat_line("All kmerverse packages are up to date.")
  }

  invisible(out)
}

installed_version <- function(pkg) {
  tryCatch(
    as.character(utils::packageVersion(pkg)),
    error = function(e) NA_character_
  )
}

# Minimum versions from kmerverse's own Imports field.
required_versions <- function() {
  imports <- utils::packageDescription("kmerverse", fields = "Imports")
  imports <- trimws(strsplit(imports, ",")[[1]])
  pkg <- sub("\\s*\\(.*$", "", imports)
  ver <- ifelse(
    grepl(">=", imports),
    sub("^.*>=\\s*([^)]+)\\).*$", "\\1", imports),
    "0"
  )
  stats::setNames(trimws(ver), pkg)
}

github_version <- function(pkg) {
  url <- paste0(
    "https://raw.githubusercontent.com/bjklab/", pkg, "/main/DESCRIPTION"
  )
  tryCatch(
    {
      con <- url(url)
      on.exit(close(con))
      unname(read.dcf(con, fields = "Version")[1, 1])
    },
    error = function(e) NA_character_,
    warning = function(w) NA_character_
  )
}
