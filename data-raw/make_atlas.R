library(ggseg.extra)
library(ggseg.formats)
library(dplyr)


volume_file <- here::here("data-raw", "shen_2mm_268_parcellation.nii.gz")
lut_file <- here::here("data-raw", "Shen268_LUT.txt")

if (!file.exists(volume_file)) {
  cli::cli_abort("Volume not found: {.path {volume_file}}")
}

vol <- RNifti::readNifti(volume_file)
xform <- RNifti::xform(vol)
arr <- as.array(vol)
label_ids <- sort(unique(as.integer(arr[arr > 0])))

cli::cli_h1("Creating Shen 268-parcel atlas")
cli::cli_alert_info("Found {length(label_ids)} non-zero labels in volume")

centroids <- do.call(
  rbind,
  lapply(label_ids, function(l) {
    coords <- which(arr == l, arr.ind = TRUE)
    mni <- xform %*% rbind(t(coords - 1), 1)
    colMeans(t(mni)[, 1:3, drop = FALSE])
  })
)

lut <- tibble(
  idx = label_ids,
  x = centroids[, 1],
  y = centroids[, 2],
  z = centroids[, 3]
) |>
  mutate(
    type = case_when(
      z < -25 & y < -30 ~ "cerebellar",
      abs(x) < 25 & z > -20 & z < 20 & y > -30 & y < 15 ~ "subcortical",
      TRUE ~ "cortical"
    ),
    hemi_prefix = case_when(
      x > 3 ~ "Right",
      x < -3 ~ "Left",
      TRUE ~ "Mid"
    ),
    label = if_else(
      type == "cortical",
      sprintf("Region_%03d", idx),
      sprintf("%s_Region_%03d", hemi_prefix, idx)
    )
  )

palette <- grDevices::hcl(
  h = seq(15, 375, length.out = nrow(lut) + 1)[seq_len(nrow(lut))],
  c = 90,
  l = 60
)
rgb_mat <- grDevices::col2rgb(palette)
lut$R <- as.integer(rgb_mat["red", ])
lut$G <- as.integer(rgb_mat["green", ])
lut$B <- as.integer(rgb_mat["blue", ])
lut$A <- 0L

cli::cli_alert_info(
  "Classified: {sum(lut$type == 'cortical')} cortical, \\
   {sum(lut$type == 'subcortical')} subcortical, \\
   {sum(lut$type == 'cerebellar')} cerebellar"
)

lut_out <- lut[, c("idx", "label", "R", "G", "B", "A", "type")]
readr::write_tsv(lut_out, lut_file)

options(ggseg.extra.snapshot_dim = 1600)

atlases <- create_wholebrain_from_volume(
  input_volume = volume_file,
  input_lut = lut_out,
  atlas_name = "shen268",
  output_dir = "data-raw/shen268",
  projection_opts = list(registration = "header"),
  context_opts = list(silhouette = "aseg"),
  skip_existing = TRUE,
  cleanup = FALSE,
  verbose = TRUE
)

# Functional clusters are small patches in any one slice, so they keep most
# of their outline (light Chaikin, no dilation) and a third slab, the one
# adding the most parcels axial_2 and coronal_2 miss, shows them continuing
# from slice to slice.
third_slab <- function(atlas, base = c("axial_2", "coronal_2")) {
  pg <- ggseg.formats::atlas_polygons(atlas)
  parcels <- ggseg.formats::atlas_labels(atlas)
  views <- ggseg.formats::atlas_views(atlas)
  drawn_in <- lapply(stats::setNames(views, views), function(v) {
    pg$label[vapply(pg$geometry, function(g) v %in% g$view, TRUE)]
  })
  missing <- setdiff(parcels, unlist(drawn_in[base]))
  extra <- setdiff(views, base)
  gain <- vapply(drawn_in[extra], function(x) length(intersect(x, missing)), 1L)
  if (max(gain) == 0L) {
    gain <- vapply(
      drawn_in[extra],
      function(x) length(intersect(x, parcels)),
      1L
    )
  }
  c(base, names(which.max(gain)))
}

.shen268_subcortical <- atlases$subcortical |>
  ggseg.formats::atlas_view_gather() |>
  atlas_simplify(keep = 0.4, pattern = ggseg.formats::context()) |>
  atlas_smooth(
    smoothness = 0.4,
    pattern = ggseg.formats::context(),
    method = "chaikin"
  ) |>
  atlas_simplify(keep = 0.6, exclude = ggseg.formats::context()) |>
  atlas_smooth(
    smoothness = 0.2,
    method = "chaikin",
    exclude = ggseg.formats::context()
  )
.shen268_subcortical <- ggseg.formats::atlas_view_keep(
  .shen268_subcortical,
  third_slab(.shen268_subcortical)
)
undrawn <- ggseg.formats::atlas_undrawn(.shen268_subcortical)
if (length(undrawn)) {
  cli::cli_abort(c(
    "The subcortical atlas does not draw every parcel.",
    "x" = "Undrawn: {.val {undrawn}}"
  ))
}

sub_lbl <- ggseg.formats::atlas_labels(.shen268_subcortical)
sub_hues <- seq(15, 375, length.out = length(sub_lbl) + 1)[seq_along(sub_lbl)]
set.seed(5)
.shen268_subcortical <- ggseg.formats::set_atlas_palette(
  .shen268_subcortical,
  setNames(sample(grDevices::hcl(h = sub_hues, c = 90, l = 65)), sub_lbl)
)

cerebellar_idx <- lut$idx[lut$type == "cerebellar"]
cerebellar_mni <- tempfile(fileext = ".nii.gz")
result_arr <- array(0L, dim = dim(arr))
for (id in cerebellar_idx) {
  result_arr[arr == id] <- id
}
cerebellar_vol <- RNifti::asNifti(result_arr, reference = vol)
if (RNifti::orientation(cerebellar_vol) != "RAS") {
  RNifti::orientation(cerebellar_vol) <- "RAS"
}
RNifti::writeNifti(cerebellar_vol, cerebellar_mni)

cli::cli_h2("Transforming cerebellar volume MNI -> SUIT")
xfm_file <- suit_deformation_field(template = "MNI152NLin6AsymC")
cerebellar_suit <- tempfile(fileext = ".nii.gz")
transform_mni_to_suit(
  input_volume = cerebellar_mni,
  deformation_field = xfm_file,
  output_file = cerebellar_suit,
  interpolation = "nearest"
)

suit_vol <- RNifti::readNifti(cerebellar_suit, internal = FALSE)
suit_arr <- as.array(suit_vol)
storage.mode(suit_arr) <- "integer"
suit_int <- RNifti::asNifti(suit_arr, reference = suit_vol)
RNifti::writeNifti(suit_int, cerebellar_suit)

cer_lut <- lut_out[
  lut_out$type == "cerebellar",
  c("idx", "label", "R", "G", "B", "A")
]

.shen268_cerebellar <- create_cerebellar_from_volume(
  input_volume = cerebellar_suit,
  input_lut = cer_lut,
  atlas_name = "shen268_cerebellar",
  output_dir = "data-raw/shen268/shen268",
  skip_existing = FALSE,
  cleanup = FALSE,
  verbose = TRUE
)

# Distinct hues for the 39 cerebellar parcels (same reason as the subcortical:
# the raw LUT is a near-flat green/magenta per-hemisphere gradient).
cer_lbl <- ggseg.formats::atlas_labels(.shen268_cerebellar)
cer_hues <- seq(15, 375, length.out = length(cer_lbl) + 1)[seq_along(cer_lbl)]
set.seed(3)
.shen268_cerebellar <- ggseg.formats::set_atlas_palette(
  .shen268_cerebellar,
  setNames(sample(grDevices::hcl(h = cer_hues, c = 90, l = 65)), cer_lbl)
)

.shen268_cortical <- atlases$cortical

print(.shen268_cortical)
print(.shen268_subcortical)
print(.shen268_cerebellar)

usethis::use_data(
  .shen268_cortical,
  .shen268_subcortical,
  .shen268_cerebellar,
  overwrite = TRUE,
  compress = "xz",
  internal = TRUE
)
