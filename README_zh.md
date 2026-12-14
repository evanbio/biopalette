# biopalette

![biopalette logo](reference/figures/logo.png)

### *面向生物医学可视化的图像驱动配色方案*

[![CRAN
status](https://www.r-pkg.org/badges/version/biopalette)](https://CRAN.R-project.org/package=biopalette)
[![R-CMD-check](https://github.com/evanbio/biopalette/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/evanbio/biopalette/actions/workflows/R-CMD-check.yaml)
[![Lifecycle](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)

[📚 文档](https://evanbio.github.io/biopalette/) • [💬
问题反馈](https://github.com/evanbio/biopalette/issues) • [🎨
Tessera](https://folio.evanzhou.org/tessera) • [🧪 Palette
Lab](https://folio.evanzhou.org/apps/palette-lab)

------------------------------------------------------------------------

**语言版本:**
[English](https://github.com/evanbio/biopalette/blob/main/README.md) \|
简体中文

------------------------------------------------------------------------

> \[!NOTE\] 🎉 **biopalette 已上架 CRAN。**
> `install.packages("biopalette")` 安装的是 当前发布版 0.2.2。

## 项目简介

**biopalette** 是一个 R
包，提供图像启发的配色方案，专为生物医学可视化设计。

每一套配色都源自一张真实的图像——电影剧照、科研图表或艺术作品——并转化为可复现的色彩系统。来源始终有据可查：颜色从哪里来、代表什么、适合用在哪里。

``` r

library(biopalette)

get_palette("walter_white2", n = 4)
preview_palette("bcell_atlas2")

# ggplot2 离散与连续尺度
scale_color_biopalette("walter_white2")
scale_fill_biopalette_gradient("mitonuclear_blue")
```

------------------------------------------------------------------------

## 安装

``` r

# 当前 CRAN 发布版
install.packages("biopalette")

# 开发版
remotes::install_github("evanbio/biopalette")
```

**系统要求：** R ≥ 4.1.0

------------------------------------------------------------------------

## 色板

![三种色板预览，定性 walter_white2、渐进 mitonuclear_blue、发散
bcell_atlas2](reference/figures/palette-examples.png)

**[在 Tessera 浏览全部色板](https://folio.evanzhou.org/tessera)**

在 R
中，[`list_palettes()`](https://evanbio.github.io/biopalette/reference/list_palettes.md)
可查看当前安装版本的色板，[`palette_gallery()`](https://evanbio.github.io/biopalette/reference/palette_gallery.md)
可直接预览颜色。

------------------------------------------------------------------------

## 从色板到图形

**biopalette** 提供在 R 中获取和应用图像启发配色的接口。
**[Tessera](https://folio.evanzhou.org/tessera)**
记录色板的来源图像、示例数据和可复现的 R 作图配方；**[Palette
Lab](https://folio.evanzhou.org/apps/palette-lab)** 固定数据和图形结构，
在多种图形场景中比较色板的实际表现。下面的总览和图形均来自 Palette Lab
的真实渲染；Tessera 链接提供对应的图形配方和数据背景。

![Palette Lab
图形场景总览](reference/figures/showcase/showcase-lab-overview.webp)

同一套色板用于点、线、填充区域、热图单元格、集合交集、生存曲线或全基因组信号时，表现可能完全不同。下面这些图形来自
Tessera 配方，也对应 Palette Lab 中的色板比较场景。

[TABLE]

------------------------------------------------------------------------

## 函数列表

**🎨 配色获取**（4 个）

- [`get_palette()`](https://evanbio.github.io/biopalette/reference/get_palette.md)
  — 按名称、类型和数量获取颜色
- [`palette_info()`](https://evanbio.github.io/biopalette/reference/palette_info.md)
  — 获取单个配色的元数据
- [`list_palettes()`](https://evanbio.github.io/biopalette/reference/list_palettes.md)
  — 以数据框形式列出所有配色
- [`palette_gallery()`](https://evanbio.github.io/biopalette/reference/palette_gallery.md)
  — 分页浏览全部配色预览

**🔧 配色管理**（3 个）

- [`create_palette()`](https://evanbio.github.io/biopalette/reference/create_palette.md)
  — 将新配色写入 JSON
- [`remove_palette()`](https://evanbio.github.io/biopalette/reference/remove_palette.md)
  — 按名称删除配色
- [`preview_palette()`](https://evanbio.github.io/biopalette/reference/preview_palette.md)
  — 渲染色块预览图

**📊 ggplot2 尺度**（6 个）

- [`scale_color_biopalette()`](https://evanbio.github.io/biopalette/reference/scale_color_biopalette.md)
  /
  [`scale_colour_biopalette()`](https://evanbio.github.io/biopalette/reference/scale_color_biopalette.md)
  — 离散颜色尺度
- [`scale_fill_biopalette()`](https://evanbio.github.io/biopalette/reference/scale_color_biopalette.md)
  — 离散填充尺度
- [`scale_color_biopalette_gradient()`](https://evanbio.github.io/biopalette/reference/scale_color_biopalette_gradient.md)
  /
  [`scale_colour_biopalette_gradient()`](https://evanbio.github.io/biopalette/reference/scale_color_biopalette_gradient.md)
  — 连续颜色渐变
- [`scale_fill_biopalette_gradient()`](https://evanbio.github.io/biopalette/reference/scale_color_biopalette_gradient.md)
  — 连续填充渐变

**🔵 颜色工具**（2 个）

- [`hex2rgb()`](https://evanbio.github.io/biopalette/reference/hex2rgb.md)
  — HEX 转 RGB
- [`rgb2hex()`](https://evanbio.github.io/biopalette/reference/rgb2hex.md)
  — RGB 转 HEX

------------------------------------------------------------------------

## 参与贡献

欢迎推荐色板、提交新色板，也欢迎报告问题或改进代码和文档。想推荐颜色可以先开一个
issue， 想直接提交色板可以按指南生成 JSON 和预览，再提交 PR。
[贡献指南](https://github.com/evanbio/biopalette/blob/main/CONTRIBUTING.md)

## 开源协议

MIT License © 2025–2026 [Yibin Zhou](mailto:evanzhou.bio@gmail.com)

**用 ❤️ 制作 by [Yibin Zhou](https://github.com/evanbio)**
