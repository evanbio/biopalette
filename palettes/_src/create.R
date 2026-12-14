# Source this file from the repository root, then call
# create_palette_contribution(name, type, colors). See CONTRIBUTING.md.

create_palette_contribution <- function(name, type, colors) {
  devtools::load_all(quiet = TRUE)

  result <- biopalette::create_palette(
    name = name,
    type = type,
    colors = colors,
    palettes_dir = "inst/extdata/palettes",
    overwrite = FALSE
  )

  source("palettes/_src/preview.R", local = TRUE)
  invisible(result)
}
