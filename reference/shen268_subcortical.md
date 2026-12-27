# Shen 268 Subcortical Parcellation

Subcortical regions from the Shen 268-node functional parcellation (Shen
et al., 2013). Contains 2D polygon geometry and 3D meshes.

## Usage

``` r
shen268_subcortical()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (subcortical).

## Why the subcortical regions look unusual

Shen 268 is a *functional* parcellation derived from resting-state fMRI
connectivity, not an anatomical one. Parcel boundaries follow
connectivity gradients rather than named anatomical structures, so the
subcortical parcels do not correspond one-to-one with structures like
thalamus, caudate, or putamen, and the left/right counts are not
symmetric. Of the 268 parcels, 15 fall in subcortical territory by a
centroid criterion (`|x| < 25 mm`, `-20 < z < 20 mm`, `-30 < y < 15 mm`
in MNI).

The greyscale anatomical context behind the regions is the pipeline's
`aseg` silhouette, used purely as a visual backdrop.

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
[`shen268_cortical()`](https://ggsegverse.github.io/ggsegShen/reference/shen268_cortical.md)

## Examples

``` r
shen268_subcortical()
#> 
#> ── shen268_subcortical ggseg atlas ─────────────────────────────────────────────
#> Type: subcortical
#> Regions: 15
#> Hemispheres: right, left
#> Views: axial_2, coronal_1, coronal_2
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (meshes)
#> ────────────────────────────────────────────────────────────────────────────────
#>     hemi     region            label    display network
#> 1  right region 099 Right_Region_099 Region_099       4
#> 2  right region 121 Right_Region_121 Region_121       4
#> 3  right region 125 Right_Region_125 Region_125       4
#> 4  right region 126 Right_Region_126 Region_126       4
#> 5  right region 127 Right_Region_127 Region_127       4
#> 6  right region 128 Right_Region_128 Region_128       4
#> 7  right region 132 Right_Region_132 Region_132       4
#> 8   left region 231  Left_Region_231 Region_231       4
#> 9   left region 258  Left_Region_258 Region_258       4
#> 10  left region 259  Left_Region_259 Region_259       4
#> ... with 5 more rows
```
