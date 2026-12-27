# Shen 268 Cortical Parcellation

Cortical regions from the Shen 268-node functional parcellation (Shen et
al., 2013). Contains 2D polygon geometry for
[`ggseg::geom_brain()`](https://ggsegverse.github.io/ggseg/reference/ggbrain.html)
and 3D vertex indices for
[`ggseg3d::ggseg3d()`](https://ggsegverse.github.io/ggseg3d/reference/ggseg3d.html).

## Usage

``` r
shen268_cortical()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (cortical).

## Source volume and networks

Built from CANlab's 1 mm MNI152NLin6Asym warp of the original Colin27
parcellation (ANTs MultiLabel, sigma 0.5), which removes the ventral
misalignment of the original against MNI152 templates. The atlas core
carries a `network` column with CANlab's node-to-network assignment
(integers 1-8).

## References

Shen X et al. (2013). Groupwise whole-brain parcellation from
resting-state fMRI data for network node identification.
[doi:10.1016/j.neuroimage.2013.05.081](https://doi.org/10.1016/j.neuroimage.2013.05.081)

## See also

Other ggseg_atlases:
[`shen268_cerebellar()`](https://ggsegverse.github.io/ggsegShen/reference/shen268_cerebellar.md),
[`shen268_subcortical()`](https://ggsegverse.github.io/ggsegShen/reference/shen268_subcortical.md)

## Examples

``` r
shen268_cortical()
#> 
#> ── shen268_cortical ggseg atlas ────────────────────────────────────────────────
#> Type: cortical
#> Regions: 200
#> Hemispheres: left, right
#> Views: inferior, lateral, medial, superior
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi     region         label    display network
#> 1  left region 134 lh_Region_134 Region_134       3
#> 2  left region 135 lh_Region_135 Region_135       4
#> 3  left region 136 lh_Region_136 Region_136       4
#> 4  left region 137 lh_Region_137 Region_137       1
#> 5  left region 138 lh_Region_138 Region_138       3
#> 6  left region 139 lh_Region_139 Region_139       2
#> 7  left region 140 lh_Region_140 Region_140       1
#> 8  left region 141 lh_Region_141 Region_141       3
#> 9  left region 142 lh_Region_142 Region_142       2
#> 10 left region 143 lh_Region_143 Region_143       2
#> ... with 191 more rows
```
