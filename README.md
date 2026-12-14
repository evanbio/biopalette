<div align="center">

<img src="man/figures/logo.png" width="180" alt="biopalette logo" />

# biopalette

### *Image-Inspired Color Palettes for Biomedical Visualization*

[![CRAN status](https://www.r-pkg.org/badges/version/biopalette)](https://CRAN.R-project.org/package=biopalette)
[![R-CMD-check](https://github.com/evanbio/biopalette/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/evanbio/biopalette/actions/workflows/R-CMD-check.yaml)
[![Lifecycle](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)

[📚 Documentation](https://evanbio.github.io/biopalette/) •
[💬 Issues](https://github.com/evanbio/biopalette/issues) •
[🎨 Tessera](https://folio.evanzhou.org/tessera) •
[🧪 Palette Lab](https://folio.evanzhou.org/apps/palette-lab)

---

**Languages:** English | [简体中文](https://github.com/evanbio/biopalette/blob/main/README_zh.md)

</div>

---

> [!NOTE]
> 🎉 **biopalette is on CRAN.** `install.packages("biopalette")` installs the
> current release, 0.2.2.

## Overview

**biopalette** is an R package providing image-inspired color palettes for biomedical visualization.

Every palette begins with a real image — a film still, a scientific figure, an artwork — and is translated into a reproducible color system. The source is always documented: where the colors came from, what they mean, and when to use them.

```r
library(biopalette)

get_palette("walter_white2", n = 4)
preview_palette("bcell_atlas2")

# Discrete and continuous ggplot2 scales
scale_color_biopalette("walter_white2")
scale_fill_biopalette_gradient("mitonuclear_blue")
```

---

## Installation

```r
# Current CRAN release
install.packages("biopalette")

# Development version
remotes::install_github("evanbio/biopalette")
```

**Requires:** R ≥ 4.1.0

---

## Palettes

<img src="man/figures/palette-examples.png" width="680"
     alt="Palette previews for walter_white2 (qualitative), mitonuclear_blue (sequential), and bcell_atlas2 (diverging)" />

**[Browse all palettes on Tessera](https://folio.evanzhou.org/tessera)**

In R, use `list_palettes()` to see what your installed version includes, or
`palette_gallery()` to preview its colors.

---

## From Palette to Figure

**biopalette** provides the R interface for retrieving and applying
image-inspired palettes. **[Tessera](https://folio.evanzhou.org/tessera)**
documents their source images, example data, and reproducible R figure
recipes. **[Palette Lab](https://folio.evanzhou.org/apps/palette-lab)** keeps
the data and graphical structure fixed while comparing palette behavior across
a range of graphical contexts. The overview and panels below are rendered from Palette
Lab; Tessera links provide the corresponding figure recipes and data context.

<p align="center">
  <img src="man/figures/showcase/showcase-lab-overview.webp"
       alt="Palette Lab overview showing representative graphical contexts"
       width="100%" />
</p>

The same palette can behave differently as points, lines, filled regions,
heatmap cells, set overlaps, survival curves, or genome-wide signals. These
examples show the kinds of figures available through the Tessera recipes and
the corresponding palette comparisons in Palette Lab.

<table>
<tr>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/grouped_scatter">
    <img src="man/figures/showcase/showcase-scatter.webp" alt="Grouped scatter plot using babel" width="100%" />
  </a><br />
  <sub><b>Grouped scatter</b> · <code>babel</code></sub>
</td>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/multi_line">
    <img src="man/figures/showcase/showcase-line.webp" alt="Grouped line chart using walter_white2" width="100%" />
  </a><br />
  <sub><b>Multi-line comparison</b> · <code>walter_white2</code></sub>
</td>
</tr>
<tr>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/correlation_heatmap">
    <img src="man/figures/showcase/showcase-heatmap.webp" alt="Correlation heatmap using walter_white" width="100%" />
  </a><br />
  <sub><b>Correlation heatmap</b> · <code>walter_white</code></sub>
</td>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/bar">
    <img src="man/figures/showcase/showcase-stacked.webp" alt="Eye color composition by hair color using lactate_steps" width="100%" />
  </a><br />
  <sub><b>Eye color composition by hair color</b> · <code>lactate_steps</code></sub>
</td>
</tr>
<tr>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/survival_curve">
    <img src="man/figures/showcase/showcase-survival.webp" alt="Kaplan-Meier survival curve using heat_light" width="100%" />
  </a><br />
  <sub><b>Kaplan–Meier survival curve</b> · <code>heat_light</code></sub>
</td>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/manhattan">
    <img src="man/figures/showcase/showcase-manhattan.webp" alt="Manhattan plot using cancer_mosaic" width="100%" />
  </a><br />
  <sub><b>Manhattan plot</b> · <code>cancer_mosaic</code></sub>
</td>
</tr>
</table>

---

## Function Reference

<details>
<summary><b>🎨 Palette Access</b> (4)</summary>

- `get_palette()` — retrieve colors by name, type, and size
- `palette_info()` — metadata for one named palette
- `list_palettes()` — data frame of all available palettes
- `palette_gallery()` — paged visual gallery of all palettes

</details>

<details>
<summary><b>🔧 Palette Management</b> (3)</summary>

- `create_palette()` — write a new palette to JSON
- `remove_palette()` — remove a palette by name
- `preview_palette()` — render color swatches to a plot

</details>

<details>
<summary><b>📊 ggplot2 Scales</b> (6)</summary>

- `scale_color_biopalette()` / `scale_colour_biopalette()` — discrete color scales
- `scale_fill_biopalette()` — discrete fill scales
- `scale_color_biopalette_gradient()` / `scale_colour_biopalette_gradient()` — continuous color gradients
- `scale_fill_biopalette_gradient()` — continuous fill gradients

</details>

<details>
<summary><b>🔵 Color Utilities</b> (2)</summary>

- `hex2rgb()` — convert HEX to RGB
- `rgb2hex()` — convert RGB to HEX

</details>

---

## Contributing

Suggest a palette, submit a new one, or help improve the package. The
contribution guide covers both palette proposals and code changes.
[Contribution guide](https://github.com/evanbio/biopalette/blob/main/CONTRIBUTING.md)

## License

MIT License © 2025–2026 [Yibin Zhou](mailto:evanzhou.bio@gmail.com)

<div align="center">

**Made with care by [Yibin Zhou](https://github.com/evanbio)**

</div>
