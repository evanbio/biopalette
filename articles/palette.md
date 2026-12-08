# Palettes included in biopalette

biopalette is a curated collection of image-inspired color palettes for
biomedical visualization. Every included palette has a documented
source, an intentional color order, a defined type, and notes about
where it works well.

This article is a guide to the collection. Complete source
records—including the original image, color table, reference labels, use
cases, and limitations— are available in the
[`palettes/`](https://github.com/evanbio/biopalette/tree/main/palettes)
directory on GitHub.

``` r

library(biopalette)
```

## Browse all palettes

Use
[`list_palettes()`](https://evanbio.github.io/biopalette/reference/list_palettes.md)
for a compact inventory:

``` r

list_palettes()[c("name", "type", "n_color")]
#>                    name        type n_color
#> 1          bcell_atlas2   diverging       5
#> 2             clone_age   diverging       5
#> 3          clone_memory   diverging       5
#> 4         ppi_transient   diverging       5
#> 5          walter_white   diverging       5
#> 6         walter_white3   diverging       5
#> 7              gene_red qualitative       2
#> 8            heat_light qualitative       2
#> 9       ppi_nonspecific qualitative       2
#> 10                fargo qualitative       3
#> 11           three_body qualitative       3
#> 12        lipid_budding qualitative       4
#> 13         ppi_obligate qualitative       4
#> 14          kinetochore qualitative       5
#> 15        lactate_steps qualitative       5
#> 16        walter_white2 qualitative       5
#> 17           tam_pastel qualitative       6
#> 18          bcell_atlas qualitative       7
#> 19     cytokine_sensors qualitative       7
#> 20       immune_circuit qualitative       8
#> 21        cancer_mosaic qualitative      15
#> 22       bcell_clusters qualitative      20
#> 23                babel qualitative      21
#> 24   lipid_budding_blue  sequential       5
#> 25 lipid_budding_indigo  sequential       5
#> 26 lipid_budding_orange  sequential       5
#> 27   lipid_budding_rose  sequential       5
#> 28     mitonuclear_blue  sequential       6
#> 29   mitonuclear_orange  sequential       6
#> 30 immune_circuit_green  sequential       7
#> 31   immune_circuit_red  sequential       7
```

Use
[`palette_gallery()`](https://evanbio.github.io/biopalette/reference/palette_gallery.md)
when choosing visually in an interactive R session:

``` r

palette_gallery()
```

The current collection contains 31 palettes: 17 qualitative, 8
sequential, and 6 diverging. The complete collection is summarized
below. “Source record” opens the full English curation record in this
repository; “Tessera” opens the corresponding visual page in the
companion Tessera collection.

| Palette | Type | Colors | Source | Details |
|----|----|---:|----|----|
| `gene_red` | Qualitative | 2 | *Better Call Saul* — Gene Takavic’s red coat | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/gene_red) · [Tessera](https://folio.evanzhou.org/tessera/palettes/gene_red) |
| `walter_white` | Diverging | 5 | *Breaking Bad* — desert to sky | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/walter_white) · [Tessera](https://folio.evanzhou.org/tessera/palettes/walter_white) |
| `walter_white2` | Qualitative | 5 | *Breaking Bad* — muted earth tones | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/walter_white2) · [Tessera](https://folio.evanzhou.org/tessera/palettes/walter_white2) |
| `walter_white3` | Diverging | 5 | *Breaking Bad* — warm counterpart | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/walter_white3) · [Tessera](https://folio.evanzhou.org/tessera/palettes/walter_white3) |
| `babel` | Qualitative | 21 | Pan-cancer myeloid atlas (Cell, 2021) — 22 cell types, 21 voices | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/babel) · [Tessera](https://folio.evanzhou.org/tessera/palettes/babel) |
| `bcell_atlas` | Qualitative | 7 | Pan-cancer B-cell atlas (Cell, 2024) — graphical abstract | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/bcell_atlas) · [Tessera](https://folio.evanzhou.org/tessera/palettes/bcell_atlas) |
| `bcell_atlas2` | Diverging | 5 | Pan-cancer B-cell atlas (Cell, 2024) — IgA to IgG shift | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/bcell_atlas2) · [Tessera](https://folio.evanzhou.org/tessera/palettes/bcell_atlas2) |
| `bcell_clusters` | Qualitative | 20 | Pan-cancer B-cell atlas (Cell, 2024) — Figure 1B cluster legend | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/bcell_clusters) · [Tessera](https://folio.evanzhou.org/tessera/palettes/bcell_clusters) |
| `three_body` | Qualitative | 3 | Pan-cancer myeloid atlas (Cell, 2021) — three DC trajectories | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/three_body) · [Tessera](https://folio.evanzhou.org/tessera/palettes/three_body) |
| `mitonuclear_blue` | Sequential | 6 | Mito-nuclear communication in aging (TIBS, 2022) — young blue | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/mitonuclear_blue) · [Tessera](https://folio.evanzhou.org/tessera/palettes/mitonuclear_blue) |
| `mitonuclear_orange` | Sequential | 6 | Mito-nuclear communication in aging (TIBS, 2022) — aged orange | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/mitonuclear_orange) · [Tessera](https://folio.evanzhou.org/tessera/palettes/mitonuclear_orange) |
| `heat_light` | Qualitative | 2 | Bond ampholysis (Nature, 2024) — heat and light turn radicals into an ion pair | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/heat_light) · [Tessera](https://folio.evanzhou.org/tessera/palettes/heat_light) |
| `tam_pastel` | Qualitative | 6 | Pan-cancer myeloid atlas (Cell, 2021) — soft TAM states | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/tam_pastel) · [Tessera](https://folio.evanzhou.org/tessera/palettes/tam_pastel) |
| `cancer_mosaic` | Qualitative | 15 | Pan-cancer myeloid atlas (Cell, 2021) — cancer-type mosaic | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/cancer_mosaic) · [Tessera](https://folio.evanzhou.org/tessera/palettes/cancer_mosaic) |
| `lactate_steps` | Qualitative | 5 | Lactate metabolism and immunotherapy (JECCR, 2024) — five study stages | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/lactate_steps) · [Tessera](https://folio.evanzhou.org/tessera/palettes/lactate_steps) |
| `fargo` | Qualitative | 3 | *Fargo* — navy, motel-sign teal, and suitcase wine | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/fargo) · [Tessera](https://folio.evanzhou.org/tessera/palettes/fargo) |
| `immune_circuit` | Qualitative | 8 | Chondrosarcoma immune-circuit graphical abstract — paired red, blue, green, and purple | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/immune_circuit) · [Tessera](https://folio.evanzhou.org/tessera/palettes/immune_circuit) |
| `immune_circuit_red` | Sequential | 7 | Chondrosarcoma immune-circuit graphical abstract — tumor coral | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/immune_circuit_red) · [Tessera](https://folio.evanzhou.org/tessera/palettes/immune_circuit_red) |
| `immune_circuit_green` | Sequential | 7 | Chondrosarcoma immune-circuit graphical abstract — T-cell mint | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/immune_circuit_green) · [Tessera](https://folio.evanzhou.org/tessera/palettes/immune_circuit_green) |
| `lipid_budding` | Qualitative | 4 | Hepatic ER lipid-droplet budding — DGAT2, DGAT1, Seipin, and FIT2 | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/lipid_budding) · [Tessera](https://folio.evanzhou.org/tessera/palettes/lipid_budding) |
| `lipid_budding_blue` | Sequential | 5 | Hepatic ER lipid-droplet budding — DGAT2 blue | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/lipid_budding_blue) · [Tessera](https://folio.evanzhou.org/tessera/palettes/lipid_budding_blue) |
| `lipid_budding_rose` | Sequential | 5 | Hepatic ER lipid-droplet budding — DGAT1 rose | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/lipid_budding_rose) · [Tessera](https://folio.evanzhou.org/tessera/palettes/lipid_budding_rose) |
| `lipid_budding_orange` | Sequential | 5 | Hepatic ER lipid-droplet budding — Seipin orange | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/lipid_budding_orange) · [Tessera](https://folio.evanzhou.org/tessera/palettes/lipid_budding_orange) |
| `lipid_budding_indigo` | Sequential | 5 | Hepatic ER lipid-droplet budding — FIT2 indigo | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/lipid_budding_indigo) · [Tessera](https://folio.evanzhou.org/tessera/palettes/lipid_budding_indigo) |
| `cytokine_sensors` | Qualitative | 7 | Neuronal cytokine sensing in the CNS (Trends Immunology, 2026) | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/cytokine_sensors) · [Tessera](https://folio.evanzhou.org/tessera/palettes/cytokine_sensors) |
| `clone_age` | Diverging | 5 | Clonal hematopoiesis — mutant-clone yellow to HSC purple | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/clone_age) · [Tessera](https://folio.evanzhou.org/tessera/palettes/clone_age) |
| `clone_memory` | Diverging | 5 | Epigenetic HSC memory — activated purple to pre-existing cyan | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/clone_memory) · [Tessera](https://folio.evanzhou.org/tessera/palettes/clone_memory) |
| `ppi_obligate` | Qualitative | 4 | Obligate protein interactions — blue-violet, purple, green, and yellow | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/ppi_obligate) · [Tessera](https://folio.evanzhou.org/tessera/palettes/ppi_obligate) |
| `ppi_nonspecific` | Qualitative | 2 | Non-specific protein interactions — purple and green | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/ppi_nonspecific) · [Tessera](https://folio.evanzhou.org/tessera/palettes/ppi_nonspecific) |
| `ppi_transient` | Diverging | 5 | Transient protein interactions — red through neutral to blue | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/ppi_transient) · [Tessera](https://folio.evanzhou.org/tessera/palettes/ppi_transient) |
| `kinetochore` | Qualitative | 5 | David S. Goodsell’s *Kinetochore* watercolor (2024) | [Source record](https://github.com/evanbio/biopalette/tree/main/palettes/kinetochore) · [Tessera](https://folio.evanzhou.org/tessera/palettes/kinetochore) |

## Qualitative palettes

Qualitative palettes distinguish unordered categories. The first `n`
colors are returned when a smaller set is requested, because every
stored color is a curated category color rather than a stop on a
continuous ramp.

``` r

pages <- palette_gallery(type = "qualitative", verbose = FALSE)
pages[["qualitative_page1"]]
```

![](palette_files/figure-html/qualitative-gallery-1.png)

Choose the palette size to match the real number of groups:

- `gene_red`, `heat_light`, and `ppi_nonspecific` offer different
  two-group contrasts;
- `three_body` and `fargo` provide contrasting three-group styles;
- `lipid_budding` and `ppi_obligate` provide four-color sets;
- `walter_white2`, `lactate_steps`, `kinetochore`, `tam_pastel`,
  `bcell_atlas`, and `cytokine_sensors` cover five-to-seven groups, with
  different visual roles;
- `immune_circuit` keeps four dark/light pairs together for related
  states;
- `cancer_mosaic`, `bcell_clusters`, and `babel` support large
  categorical displays.

Large qualitative palettes require help from position, direct labels,
shape, faceting, or annotation. Twenty-one categories cannot be made
effortless by color alone.

``` r

get_palette("babel", n = 5)
#> [1] "#1688A7" "#7673AE" "#B3DE69" "#D195F6" "#7E285E"
```

## Sequential palettes

The eight sequential palettes represent one-direction change and run
from a light end to a darker visual anchor:

- `mitonuclear_blue` and `mitonuclear_orange` offer cool and warm
  sequences;
- `immune_circuit_red` and `immune_circuit_green` offer coral and mint
  sequences;
- `lipid_budding_blue`, `lipid_budding_rose`, `lipid_budding_orange`,
  and `lipid_budding_indigo` offer four coordinated five-stop sequences.

``` r

pages <- palette_gallery(type = "sequential", verbose = FALSE)
pages[["sequential_page1"]]
```

![](palette_files/figure-html/sequential-gallery-1.png)

For sequential palettes, `n` samples the complete ramp in Lab color
space. It does not take only the first `n` pale stops:

``` r

get_palette("mitonuclear_blue", n = 3)
#> [1] "#EEF4FB" "#A7C2E3" "#155289"
get_palette("mitonuclear_orange", n = 8)
#> [1] "#F8E7E3" "#EAD7D5" "#EEC9B5" "#F4BA8C" "#E89E6B" "#C28968" "#A1745E"
#> [8] "#925A44"
```

Use the light-to-dark direction for increasing values unless the
scientific meaning requires the reverse. On white backgrounds,
boundaries or grid lines help the lightest colors remain visible.

## Diverging palettes

The six diverging palettes represent two directions around a pale
center:

- `walter_white` contrasts blue and olive; `walter_white3` contrasts
  rose and green;
- `bcell_atlas2` contrasts coral and teal;
- `clone_age` contrasts yellow-orange and purple;
- `clone_memory` contrasts purple and cyan;
- `ppi_transient` contrasts red and blue.

``` r

pages <- palette_gallery(type = "diverging", verbose = FALSE)
pages[["diverging_page1"]]
```

![](palette_files/figure-html/diverging-gallery-1.png)

Use a diverging palette only when the center has a meaningful
interpretation, such as zero fold change, a clinical threshold, or a
reference estimate. `walter_white` is the safer general-purpose option.
The rose-to-green ends of `walter_white3` can be difficult for common
red-green color-vision deficiencies.

``` r

get_palette("walter_white", n = 7)
#> [1] "#1991A9" "#80B3BB" "#BAD1CF" "#E7E9E4" "#BEC7A6" "#889669" "#495A2E"
```

## Source labels and new mappings

Some source records associate colors with cell types, cancer types,
workflow stages, or objects in a screen image. Those labels document
where the colors came from; they do not force the same labels in a new
dataset.

When remapping a palette:

1.  preserve a stable mapping throughout the project;
2.  explain the mapping in the figure legend;
3.  do not imply that biological meaning transfers with a HEX value;
4.  retain non-color cues when categories are numerous or close in
    appearance.

## Use the selected palette

Once selected, the palette name is the complete handoff to plotting
code:

``` r

# Unordered categories
scale_color_biopalette("three_body")
scale_fill_biopalette("tam_pastel")

# Ordered continuous values
scale_fill_biopalette_gradient("mitonuclear_blue")

# Signed values around zero
scale_color_biopalette_gradient("walter_white", midpoint = 0)
```

Use `reverse = TRUE` when the direction should be flipped. Palette names
in the bundled collection are unique, so `type` normally does not need
to be specified.

## Explore further

- Browse the complete [GitHub source
  records](https://github.com/evanbio/biopalette/tree/main/palettes) for
  original images, extraction notes, reference labels, and limitations.
- Open [Tessera palettes](https://folio.evanzhou.org/tessera) for a
  visual, reader-oriented view of the same named palettes.
- Use [Palette Lab](https://folio.evanzhou.org/apps/palette-lab) to
  switch the palettes across a consistent set of graphical displays.
- Read
  [`vignette("tessera", package = "biopalette")`](https://evanbio.github.io/biopalette/articles/tessera.md)
  to continue from palette discovery to data, R recipes, and complete
  figures.

## Propose a palette

New palettes enter the public collection through review. A proposal
should include the source image, source attribution, palette JSON,
preview, intended type, use cases, and known limitations—not only an
attractive vector of HEX values.

See the [contribution
guide](https://github.com/evanbio/biopalette/blob/main/CONTRIBUTING.md)
before opening a pull request.
