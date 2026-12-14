<div align="center">

<img src="man/figures/logo.png" width="180" alt="biopalette logo" />

# biopalette

### *面向生物医学可视化的图像驱动配色方案*

[![CRAN status](https://www.r-pkg.org/badges/version/biopalette)](https://CRAN.R-project.org/package=biopalette)
[![R-CMD-check](https://github.com/evanbio/biopalette/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/evanbio/biopalette/actions/workflows/R-CMD-check.yaml)
[![Lifecycle](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)

[📚 文档](https://evanbio.github.io/biopalette/) •
[💬 问题反馈](https://github.com/evanbio/biopalette/issues) •
[🎨 Tessera](https://folio.evanzhou.org/tessera) •
[🧪 Palette Lab](https://folio.evanzhou.org/apps/palette-lab)

---

**语言版本:** [English](https://github.com/evanbio/biopalette/blob/main/README.md) | 简体中文

</div>

---

> [!NOTE]
> 🎉 **biopalette 已上架 CRAN。** `install.packages("biopalette")` 安装的是
> 当前发布版 0.2.2。

## 项目简介

**biopalette** 是一个 R 包，提供图像启发的配色方案，专为生物医学可视化设计。

每一套配色都源自一张真实的图像——电影剧照、科研图表或艺术作品——并转化为可复现的色彩系统。来源始终有据可查：颜色从哪里来、代表什么、适合用在哪里。

```r
library(biopalette)

get_palette("walter_white2", n = 4)
preview_palette("bcell_atlas2")

# ggplot2 离散与连续尺度
scale_color_biopalette("walter_white2")
scale_fill_biopalette_gradient("mitonuclear_blue")
```

---

## 安装

```r
# 当前 CRAN 发布版
install.packages("biopalette")

# 开发版
remotes::install_github("evanbio/biopalette")
```

**系统要求：** R ≥ 4.1.0

---

## 色板

<img src="man/figures/palette-examples.png" width="680"
     alt="三种色板预览，定性 walter_white2、渐进 mitonuclear_blue、发散 bcell_atlas2" />

**[在 Tessera 浏览全部色板](https://folio.evanzhou.org/tessera)**

在 R 中，`list_palettes()` 可查看当前安装版本的色板，`palette_gallery()` 可直接预览颜色。

---

## 从色板到图形

**biopalette** 提供在 R 中获取和应用图像启发配色的接口。
**[Tessera](https://folio.evanzhou.org/tessera)** 记录色板的来源图像、示例数据和可复现的
R 作图配方；**[Palette Lab](https://folio.evanzhou.org/apps/palette-lab)** 固定数据和图形结构，
在多种图形场景中比较色板的实际表现。下面的总览和图形均来自 Palette Lab 的真实渲染；Tessera 链接提供对应的图形配方和数据背景。

<p align="center">
  <img src="man/figures/showcase/showcase-lab-overview.webp"
       alt="Palette Lab 图形场景总览"
       width="100%" />
</p>

同一套色板用于点、线、填充区域、热图单元格、集合交集、生存曲线或全基因组信号时，表现可能完全不同。下面这些图形来自 Tessera 配方，也对应 Palette Lab 中的色板比较场景。

<table>
<tr>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/grouped_scatter">
    <img src="man/figures/showcase/showcase-scatter.webp" alt="使用 babel 的分组散点图" width="100%" />
  </a><br />
  <sub><b>分组散点图</b> · <code>babel</code></sub>
</td>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/multi_line">
    <img src="man/figures/showcase/showcase-line.webp" alt="使用 walter_white2 的多组折线图" width="100%" />
  </a><br />
  <sub><b>多组折线图</b> · <code>walter_white2</code></sub>
</td>
</tr>
<tr>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/correlation_heatmap">
    <img src="man/figures/showcase/showcase-heatmap.webp" alt="使用 walter_white 的相关性热图" width="100%" />
  </a><br />
  <sub><b>相关性热图</b> · <code>walter_white</code></sub>
</td>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/bar">
    <img src="man/figures/showcase/showcase-stacked.webp" alt="使用 lactate_steps 的按发色划分眼色构成图" width="100%" />
  </a><br />
  <sub><b>按发色划分的眼色构成</b> · <code>lactate_steps</code></sub>
</td>
</tr>
<tr>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/survival_curve">
    <img src="man/figures/showcase/showcase-survival.webp" alt="使用 heat_light 的 Kaplan–Meier 生存曲线" width="100%" />
  </a><br />
  <sub><b>Kaplan–Meier 生存曲线</b> · <code>heat_light</code></sub>
</td>
<td width="50%" align="center">
  <a href="https://folio.evanzhou.org/tessera/figures/manhattan">
    <img src="man/figures/showcase/showcase-manhattan.webp" alt="使用 cancer_mosaic 的 Manhattan 图" width="100%" />
  </a><br />
  <sub><b>Manhattan 图</b> · <code>cancer_mosaic</code></sub>
</td>
</tr>
</table>

---

## 函数列表

<details>
<summary><b>🎨 配色获取</b>（4 个）</summary>

- `get_palette()` — 按名称、类型和数量获取颜色
- `palette_info()` — 获取单个配色的元数据
- `list_palettes()` — 以数据框形式列出所有配色
- `palette_gallery()` — 分页浏览全部配色预览

</details>

<details>
<summary><b>🔧 配色管理</b>（3 个）</summary>

- `create_palette()` — 将新配色写入 JSON
- `remove_palette()` — 按名称删除配色
- `preview_palette()` — 渲染色块预览图

</details>

<details>
<summary><b>📊 ggplot2 尺度</b>（6 个）</summary>

- `scale_color_biopalette()` / `scale_colour_biopalette()` — 离散颜色尺度
- `scale_fill_biopalette()` — 离散填充尺度
- `scale_color_biopalette_gradient()` / `scale_colour_biopalette_gradient()` — 连续颜色渐变
- `scale_fill_biopalette_gradient()` — 连续填充渐变

</details>

<details>
<summary><b>🔵 颜色工具</b>（2 个）</summary>

- `hex2rgb()` — HEX 转 RGB
- `rgb2hex()` — RGB 转 HEX

</details>

---

## 参与贡献

欢迎推荐色板、提交新色板，也欢迎报告问题或改进代码和文档。想推荐颜色可以先开一个 issue，
想直接提交色板可以按指南生成 JSON 和预览，再提交 PR。
[贡献指南](https://github.com/evanbio/biopalette/blob/main/CONTRIBUTING.md)

## 开源协议

MIT License © 2025–2026 [Yibin Zhou](mailto:evanzhou.bio@gmail.com)

<div align="center">

**用 ❤️ 制作 by [Yibin Zhou](https://github.com/evanbio)**

</div>
