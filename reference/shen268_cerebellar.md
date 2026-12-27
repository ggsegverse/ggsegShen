# Shen 268 Cerebellar Parcellation

Cerebellar regions from the Shen 268-node functional parcellation (Shen
et al., 2013). Contains 2D polygon geometry and 3D meshes.

## Usage

``` r
shen268_cerebellar()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (subcortical).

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
[`shen268_cortical()`](https://ggsegverse.github.io/ggsegShen/reference/shen268_cortical.md),
[`shen268_subcortical()`](https://ggsegverse.github.io/ggsegShen/reference/shen268_subcortical.md)

## Examples

``` r
shen268_cerebellar()
#> 
#> ── shen268_cerebellar ggseg atlas ──────────────────────────────────────────────
#> Type: cerebellar
#> Regions: 40
#> Hemispheres: right, left
#> Views: flatmap
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>     hemi     region            label    display network
#> 1  right region 100 right_Region_100 Region_100       7
#> 2  right region 102 right_Region_102 Region_102       7
#> 3  right region 103 right_Region_103 Region_103       4
#> 4  right region 104 right_Region_104 Region_104       4
#> 5  right region 105 right_Region_105 Region_105       4
#> 6  right region 107 right_Region_107 Region_107       4
#> 7  right region 108 right_Region_108 Region_108       4
#> 8  right region 109 right_Region_109 Region_109       5
#> 9  right region 111 right_Region_111 Region_111       2
#> 10 right region 112 right_Region_112 Region_112       2
#> ... with 30 more rows
```
