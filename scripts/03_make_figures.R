# ============================================================================
# SCRIPT: 03_make_figures.R
# PURPOSE: Create publication-ready visualizations of the analysis results
#          using ggplot2.
#
# INPUTS:
#   data/processed/analysis_dataset.csv - Cleaned survey data
#
# OUTPUTS:
#   outputs/figures/cpue_by_habitat.png - Boxplot with jitter and means
#
# FIGURE DESIGN:
#   This figure compares CPUE (catch per unit effort) across three habitat
#   types using multiple layers:
#   - Boxplot: Quartiles and median (data spread)
#   - Jittered points: Individual survey observations (raw data transparency)
#   - Mean markers (diamonds): Habitat-level average (central tendency)
#   - Custom colors: Distinct palette for habitat types
#
#   Multi-layer visualization reveals both distribution and individual data,
#   following data visualization best practices (no cherry-picking).
#
# PHILOSOPHY:
#   ggplot2 grammar of graphics separates data, aesthetics, and geometric
#   layers, making figures reproducible, modular, and easily modified.
#   Using ggsave() ensures consistent PNG output (dimensions, DPI) for
#   publications.
# ============================================================================

source("scripts/00_setup.R")
source("R/utils.R")

library(ggplot2)
library(readr)

processed_data_path <- repo_path("data", "processed", "analysis_dataset.csv")
figure_path <- repo_path("outputs", "figures", "cpue_by_habitat.png")

create_dir(dirname(figure_path))

analysis_data <- readr::read_csv(
  processed_data_path,
  show_col_types = FALSE
)

# Initialize ggplot with data and aesthetic mappings.
# Aesthetics: x = habitat, y = cpue, color = habitat (differentiates visually)
cpue_plot <- ggplot2::ggplot(
  analysis_data,
  ggplot2::aes(x = habitat, y = cpue, color = habitat)
) +
  # Layer 1: Boxplot showing quartiles, median, IQR for each habitat.
  # outlier.shape = NA hides points that would be marked as outliers
  # (they're already shown via geom_jitter, below).
  # alpha = 0.25 makes boxes semi-transparent to show overlapping layers.
  ggplot2::geom_boxplot(
    outlier.shape = NA,
    width = 0.55,
    alpha = 0.25,
    linewidth = 0.5
  ) +
  # Layer 2: Jittered individual survey points (raw data).
  # jitter adds random noise to prevent overplotting.
  # alpha = 0.85 makes points semi-transparent to show density.
  ggplot2::geom_jitter(width = 0.08, size = 2.6, alpha = 0.85) +
  # Layer 3: Overlay mean value for each habitat as white diamond.
  # stat_summary computes mean for each x group and plots as specified geom.
  # Diamond shape distinguishes means from raw data points.
  ggplot2::stat_summary(
    fun = mean,
    geom = "point",
    shape = 23,  # 23 = filled diamond
    size = 3.6,
    fill = "white",
    color = "black"
  ) +
  # Layer 4: Custom color palette for habitat types.
  # Using distinct, accessible colors improves readability and
  # supports color-blind viewers (see colorblindness testing tools).
  ggplot2::scale_color_manual(
    values = c(
      "Seagrass" = "#7AAE9B",  # Muted teal
      "Kelp" = "#3F7C85",      # Medium teal
      "Reef" = "#1F4E5F"       # Dark teal
    )
  ) +
  # Layer 5: Informative labels for publication.
  # Title, subtitle, axis labels, and caption guide the reader.
  ggplot2::labs(
    title = "Catch per unit effort by habitat",
    subtitle = "Synthetic reef-fish survey example",
    x = "Habitat",
    y = "Catch per unit effort",
    caption = "Points are individual surveys; diamonds mark habitat means."
  ) +
  # Layer 6: Theme (background, gridlines, fonts).
  # theme_minimal removes unnecessary visual clutter.
  # base_size = 12 sets default font size for readability.
  ggplot2::theme_minimal(base_size = 12) +
  ggplot2::theme(
    legend.position = "none",
    panel.grid.minor = ggplot2::element_blank(),
    plot.title.position = "plot"
  )

ggplot2::ggsave(
  filename = figure_path,
  plot = cpue_plot,
  width = 7,
  height = 5,
  dpi = 300
)

announce_file(figure_path)
