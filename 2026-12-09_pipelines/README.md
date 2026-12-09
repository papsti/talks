# 2026-12-09_pipelines

Slides for my talk in the Computational Science and Engineering seminar at McMaster University on 9 Dec 2026.

`2026-12-09_pipelines.qmd` generates a set of HTML slides using RevealJS via Quarto. The slides contain executed [`{targets}`](https://books.ropensci.org/targets/) code to define pipelines demonstrated during the talk. If you want to execute the code yourself:

1. Fork/download a copy of this repository
1. Open an R console at the top level of this project folder
1. Install [`{renv}`](https://pkgs.rstudio.com/renv/)
1. Run `renv::restore()` to install all required R packages at versions verified to work for this project.
1. Render the document using Quarto, or step through code chunks interactively.