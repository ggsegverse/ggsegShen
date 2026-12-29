

<!-- README.md is generated from README.qmd. Please edit that file -->

# ggsegShen <img src="man/figures/logo.png" align="right" height="138.5" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/ggsegverse/ggsegShen/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ggsegverse/ggsegShen/actions/workflows/R-CMD-check.yaml)
[![r-universe](https://ggsegverse.r-universe.dev/badges/ggsegShen.png)](https://ggsegverse.r-universe.dev/ggsegShen)
<!-- badges: end -->

Shen 268 functional parcellation atlas for the ggsegverse.

Shen X, Tokoglu F, Papademetris X, & Constable RT (2013). Groupwise
whole-brain parcellation from resting-state fMRI data for network node
identification. *NeuroImage*, 82, 403-415.

## Installation

We recommend installing the ggseg-atlases through the ggseg
[r-universe](https://ggsegverse.r-universe.dev/#builds):

``` r
options(repos = c(
  ggsegverse = "https://ggsegverse.r-universe.dev",
  CRAN = "https://cloud.r-project.org"
))

install.packages("ggsegShen")
```

You can install this package from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("ggsegverse/ggsegShen")
```

## Cortical atlas

``` r
library(ggseg)
library(ggseg.formats)
library(ggsegShen)

plot(shen268_cortical())
```

<img src="man/figures/README-shen-cortical-1.png"
style="width:100.0%" />

## Subcortical atlas

``` r
plot(shen268_subcortical())
```

<img src="man/figures/README-shen-subcortical-1.png"
style="width:100.0%" />

Shen 268 is a *functional* parcellation derived from resting-state fMRI
connectivity, so the subcortical regions follow connectivity gradients
rather than named anatomical structures (thalamus, caudate, etc.) and
the left/right counts are not symmetric. Of the 268 parcels, 15 fall in
subcortical territory by a centroid criterion. The greyscale anatomy
behind the regions is the pipeline’s `aseg` silhouette, used as a visual
backdrop only — Shen on its own provides only parcel IDs without
anatomical context. See `?shen268_subcortical` for details.

## Cerebellar atlas

``` r
plot(shen268_cerebellar())
```

<img src="man/figures/README-shen-cerebellar-1.png"
style="width:100.0%" />

## Data source

The volume is CANlab’s 1 mm MNI152NLin6Asym warp of the original Colin27
parcellation, with its node-to-network table carried as the `network`
column of each atlas core:
<https://github.com/canlab/Neuroimaging_Pattern_Masks/tree/master/Atlases_and_parcellations/2013_Shen_Constable_NIMG_268_parcellation>

Shen X, Tokoglu F, Papademetris X, & Constable RT (2013). Groupwise
whole-brain parcellation from resting-state fMRI data for network node
identification. *NeuroImage*, 82, 403-415.
