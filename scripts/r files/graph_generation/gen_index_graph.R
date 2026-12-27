library(dplyr)
library(ggplot2)
library(tidyr)
# Index Graph Generation
## Load Index data set
print(Index)
names(Index)
str(Index)
Index_ratio <- Index %>%
  mutate(
    sf_factor = factor(SF),
    ratio = Denorm/Norm, 
    y_top = pmax(Norm, Denorm, na.rm = TRUE)
  )
GenIndex_long <- Index %>%
  mutate(sf_factor = factor(SF)) %>%
  pivot_longer(
    cols = c(Norm, Denorm),
    names_to = "Time",
    values_to = "Seconds"
  )

y_max_all <- max(Index_ratio$y_top, na.rm = TRUE)

ggp_index <- ggplot() +
  geom_col(
    data = GenIndex_long,
    aes(x = sf_factor, y = Seconds, fill = Time),
    position = position_dodge(width = 0.75),
    width = 0.65,
    colour = "#333333"
  ) +
  geom_text(
    data = Index_ratio,
    aes(x = sf_factor, y = y_top, label = sprintf("%.2f×", ratio)),
    vjust = -0.5,
    size = 4.2,
    fontface = "bold",
    color = "#111111"
  ) +
  scale_fill_manual(
    name = NULL,
    values = c("Norm" = "cyan", "Denorm" = "deepskyblue4"),
    labels = c("Norm" = "Normalized", "Denorm" = "Denormalized")
  ) +
  scale_y_continuous(
    name = "Time (Seconds)",
    limits = c(0, y_max_all * 1.15),
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
    title = "Index Generation Time by Scale Factor",
    x = "Scale Factor (SF)"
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
print(ggp_index)
