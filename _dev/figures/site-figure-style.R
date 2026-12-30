# Figures for milanthies.github.io
#
# Makes ggplot2 figures that match the website: white background, greys for
# context, one colour for what matters (the colour of the paper's research
# theme), Fira Sans, no title inside the image, direct labels instead of a
# legend. Saves PNG files of 1200 x 900 pixels (4:3), the size the site expects.
#
# Needs the packages ggplot2 and ragg, and the font Fira Sans installed on
# your computer (free from Google Fonts). Without the font, R uses its
# default sans-serif font, which also works.
#
# Use:
#   source("_dev/figures/site-figure-style.R")
#   p <- ggplot(data, aes(year, value, group = country)) +
#     geom_line(colour = site_colours[["context"]]) +
#     geom_line(data = germany, colour = site_colours[["vet"]], linewidth = 1) +
#     theme_site()
#   save_site_figure(p, "assets/img/papers/2025-state-intervention.png")
#
# Then add the file to the paper in _data/publications.yml (see README.md).

library(ggplot2)

site_colours <- c(
  vet        = "#2b4fa2",  # Vocational Education and Training (blue)
  adult      = "#2f7d4f",  # Adult Education and Training (green)
  eu         = "#6a4c9c",  # EU Employment and Education Policy (violet)
  government = "#b83a2e",  # Policymaking in Government (red)
  ink        = "#000000",  # the strongest text, used sparingly
  graphite   = "#4d4d4d",  # labels, axes and axis text
  context    = "#b5b5b5",  # lines and points that give context
  rule       = "#d6d6d6"   # gridlines
)

theme_site <- function(base_size = 13, base_family = "Fira Sans") {
  theme_minimal(base_size = base_size, base_family = base_family) %+replace%
    theme(
      plot.background    = element_rect(fill = "white", colour = NA),
      panel.background   = element_rect(fill = "white", colour = NA),
      panel.grid.minor   = element_blank(),
      panel.grid.major.x = element_blank(),
      panel.grid.major.y = element_line(colour = site_colours[["rule"]], linewidth = 0.3),
      axis.line.x        = element_line(colour = site_colours[["graphite"]], linewidth = 0.3),
      axis.ticks.x       = element_line(colour = site_colours[["graphite"]], linewidth = 0.3),
      axis.ticks.length  = unit(3, "pt"),
      axis.text          = element_text(colour = site_colours[["graphite"]], size = rel(0.85)),
      axis.title         = element_text(colour = site_colours[["graphite"]], size = rel(0.85)),
      axis.title.y       = element_text(angle = 90, vjust = 1, margin = margin(r = 6)),
      axis.title.x       = element_text(vjust = 1, margin = margin(t = 6)),
      legend.position    = "none",
      plot.title         = element_blank(),
      plot.subtitle      = element_blank(),
      plot.caption       = element_blank(),
      plot.margin        = margin(10, 14, 8, 8)
    )
}

# A direct label at the end of a line, in the same colour as the line.
# Labels placed beyond the last year need room: add
#   coord_cartesian(clip = "off")
# and widen the right margin with  theme(plot.margin = margin(10, 60, 8, 8)).
site_label <- function(x, y, label, colour = site_colours[["graphite"]], size = 13, ...) {
  annotate("text", x = x, y = y, label = label, colour = colour, hjust = 0,
           family = "Fira Sans", size = size / .pt, ...)
}

save_site_figure <- function(plot, filename, width = 4, height = 3, dpi = 300) {
  ggsave(filename, plot, device = ragg::agg_png, width = width, height = height,
         units = "in", dpi = dpi, bg = "white")
}
