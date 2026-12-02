.onAttach <- function(libname, pkgname) {
  needed <- core[!is_attached(core)]
  if (length(needed) == 0) {
    return(invisible())
  }

  suppressPackageStartupMessages(lapply(needed, same_library))

  if (!isTRUE(getOption("kmerverse.quiet"))) {
    packageStartupMessage(kmerverse_attach_message(needed))
    conflicts <- kmerverse_conflicts()
    if (length(conflicts) > 0) {
      packageStartupMessage(format(conflicts))
    }
  }

  invisible()
}

is_attached <- function(x) {
  paste0("package:", x) %in% search()
}

# Attach `pkg` from the library its namespace was loaded from, if it is
# already loaded, so a development copy is not swapped for an installed one.
same_library <- function(pkg) {
  loc <- if (pkg %in% loadedNamespaces()) dirname(getNamespaceInfo(pkg, "path"))
  do.call(
    "library",
    list(pkg, lib.loc = loc, character.only = TRUE, warn.conflicts = FALSE)
  )
}

kmerverse_attach_message <- function(pkgs) {
  versions <- vapply(pkgs, package_version_h, character(1))
  header <- cli::rule(
    left = cli::style_bold("Attaching kmerverse packages"),
    right = paste0("kmerverse ", package_version_h("kmerverse"))
  )
  lines <- paste0(
    cli::col_green(cli::symbol$tick), " ",
    cli::col_blue(format(pkgs)), " ",
    cli::ansi_align(versions, max(cli::ansi_nchar(versions)))
  )
  paste(c(header, lines), collapse = "\n")
}

package_version_h <- function(pkg) {
  as.character(utils::packageVersion(pkg))
}
