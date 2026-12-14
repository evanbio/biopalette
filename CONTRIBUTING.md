# Contributing to biopalette

Thanks for your interest in contributing!

## Suggest a palette

Choose **Palette suggestion** when you [open an
issue](https://github.com/evanbio/biopalette/issues/new/choose). Share a
proposed name, the HEX colors in order, and a plot or comparison they
would suit. An example plot, an inspiration link, or any limitations you
have noticed are welcome. The issue is enough to start the discussion.

## Submit a palette pull request

1.  Fork the repository, clone your fork, and create a branch from
    `main`. Run the R commands below from the repository root. See
    [Development setup](#development-setup) if this is your first
    checkout.

2.  Choose a unique `snake_case` name and the palette type that
    describes the data. Use `qualitative` for unordered groups,
    `sequential` for ordered values from low to high, or `diverging` for
    values around a meaningful midpoint. Put colors in the order you
    want them to appear. For a qualitative palette,
    `get_palette(name, n = ...)` takes the first `n` colors.

3.  Generate the palette JSON and preview. Replace the example name,
    type, and colors with your own.

    ``` r

    source("palettes/_src/create.R")
    create_palette_contribution(
      name = "example_cohort",
      type = "qualitative",
      colors = c("#315A72", "#D98D38", "#527F60")
    )
    ```

    With these inputs, the script writes
    `inst/extdata/palettes/qualitative/example_cohort.json` and
    `palettes/example_cohort/preview.png`. If you revise the colors
    before submitting, edit the JSON in your branch, remove its preview,
    and run `source("palettes/_src/preview.R")` to regenerate it.

4.  Open the generated PNG and check the HEX colors and their order
    in R. Run the existing tests before submitting.

    ``` r

    get_palette("example_cohort", palettes_dir = "inst/extdata/palettes")
    devtools::test()
    ```

5.  Open a PR against `main` with the JSON and preview. Describe a
    concrete use for the palette and include an example plot if you have
    one. If there is a related issue, link it. The maintainers can help
    complete the curation page using the [palette
    template](https://evanbio.github.io/biopalette/palettes/_TEMPLATE.md)
    during review. Review covers how well the colors work for the
    intended data and plot.

## Bug reports

Open an [issue](https://github.com/evanbio/biopalette/issues) with a
minimal reproducible example, what you expected, and what happened.
Include your R and package versions.

``` r

reprex::reprex()
sessionInfo()
packageVersion("biopalette")
```

## Feature requests

Open an issue describing what you want to do and where the current
package gets in the way. Include an example if you have one.

## Code and documentation pull requests

1.  Fork the repository and create a branch from `main`.
2.  Make your changes, update affected documentation, and add tests for
    changed behavior where appropriate. If you edit roxygen2 comments,
    run `devtools::document()` and include the generated changes.
3.  Run `devtools::check()` and resolve any errors or warnings from your
    changes.
4.  Open a PR against `main` and summarize what changed and how you
    checked it.

## Development setup

Use R 4.1 or later and run these commands from the repository root.
Install `devtools` with `install.packages("devtools")` if needed.

``` r

devtools::install_deps(dependencies = TRUE)
devtools::load_all()
```

## Questions

Open an issue or email <evanzhou.bio@gmail.com>.
