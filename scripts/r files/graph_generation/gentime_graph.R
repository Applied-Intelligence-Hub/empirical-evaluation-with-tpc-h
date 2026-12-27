#Generation Time
# load gentime data set
library(ggplot2)
library(tidyr)
library(dplyr)

Gentime_ratio <- Gentime %>%
  mutate(
    sf_factor = factor(SF),
    ratio = Gen.Time.Denorm / Gen.Time.Norm,
    y_top = pmax(Gen.Time.Norm, Gen.Time.Denorm, na.rm = TRUE)
  )

Gentime_long <- Gentime %>%
  mutate(sf_factor = factor(SF)) %>%
  pivot_longer(
    cols = c(Gen.Time.Norm, Gen.Time.Denorm),
    names_to = "Time",
    values_to = "Seconds"
  )

y_max_all <- max(Gentime_ratio$y_top, na.rm = TRUE)

ggp <- ggplot() +
  geom_col(
    data = Gentime_long,
    aes(x = sf_factor, y = Seconds, fill = Time),
    position = position_dodge(width = 0.75),
    width = 0.65,
    colour = "#333333"
  ) +
  geom_text(
    data = Gentime_ratio,
    aes(x = sf_factor, y = y_top, label = sprintf("%.2f×", ratio)),
    vjust = -0.5,
    size = 4.2,
    fontface = "bold",
    color = "#111111"
  ) +
  scale_fill_manual(
    name = NULL,
    values = c("Gen.Time.Norm" = "cyan", "Gen.Time.Denorm" = "deepskyblue4"),
    labels = c("Gen.Time.Norm" = "Normalized", "Gen.Time.Denorm" = "Denormalized")
  ) +
  scale_y_continuous(
    limits = c(0, y_max_all * 1.15), 
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
    x = "Scale Factor (SF)",
    y = "Time (Seconds)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_blank(), 
    axis.text = element_text(size = 12, color = "black"),
    axis.title = element_text(size = 13),
    legend.position = "top",
    legend.title = element_blank(),
    legend.text = element_text(size = 12),
    panel.grid.minor = element_blank()
  )

print(ggp)
