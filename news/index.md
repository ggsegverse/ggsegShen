# Changelog

## ggsegShen 2.1.2

- The package describes itself as part of the ggsegverse

## ggsegShen 2.1.1

- `region` drops the tokens that name no structure – a hemisphere left
  inside the name, and generic filler like `region`, `parcel` and
  `7networks`. Where the hemisphere was in the name, `region` now groups
  the two sides instead of splitting them
- Auto-derived `display` names are readable: separators become spaces
  and the result is title-cased. Acronyms and designations keep the
  source’s own casing, and a curated `display` is untouched
- `label` is unchanged, so anything keyed on it – as it should be – is
  unaffected

## ggsegShen 2.1.0

- All three atlases are rebuilt from CANlab’s 1 mm MNI152NLin6Asym warp
  of the Shen parcellation instead of the Colin27-space 2 mm volume,
  which sat misaligned ventrally against MNI templates
- The atlas core carries a `network` column with CANlab’s
  node-to-network assignment (1-8)

## ggsegShen 2.0.0

- All three atlases are rebuilt with the current ggseg.extra pipeline as
  S7 `ggseg_atlas` objects; `$` access no longer works, use the
  ggseg.formats accessors. `region` follows the label/region/display
  contract and `display` keeps the source spelling. Requires
  ggseg.formats \>= 0.0.4.9073
- The subcortical backdrop is the `aseg` cortical ribbon from the
  pipeline (`context_opts = list(silhouette = "aseg")`); the hand-rolled
  aparc+aseg merge is gone
- Subcortical parcels keep most of their voxel outline (light Chaikin
  polish, no dilation) and are shown in three slabs

## ggsegShen 1.0.3

- The subcortical atlas now uses bounding-box-framed slabs (3 coronal +
  4 axial) and structure dilation, so the 15 parcels read as filled
  shapes inside the grey brain across 7 views instead of a few sparse
  slivers over 3 views.
- Both the subcortical and cerebellar atlases now use evenly-spaced,
  distinct hues, so individual parcels are distinguishable (the raw Shen
  LUT was a near-flat green/magenta per-hemisphere gradient). The
  subcortical rebuild requires FreeSurfer 7.4.1.
- Replaced the brittle subcortical/cerebellar `vdiffr` snapshots with
  structural assertions.

## ggsegShen 1.0.2

- Atlas 2D geometry migrated to the sf-optional `brain_polygons` format
  (`ggseg.formats` 0.0.3). The atlases now render without `sf` and its
  GDAL/GEOS/PROJ system libraries, enabling wasm and air-gapped
  installs. Plots are unchanged.

## ggsegShen 1.0.0

- Initial release with `shen268_cortical` and `shen268_subcortical`
  atlases as unified `ggseg_atlas` objects for the ggseg 2.0 ecosystem.
