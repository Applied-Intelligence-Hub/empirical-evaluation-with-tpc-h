#Storage
# load gentime data set
library(ggplot2)
library(tidyr)
library(dplyr)

Database_ratio <- Gentime %>%
  mutate(
    sf_factor = factor(SF),
    ratio = Database.Size.Denorm / Database.Size.Norm,
    y_top = pmax(Database.Size.Norm, Database.Size.Denorm, na.rm = TRUE)
  )

Database_long <- Gentime %>%
  mutate(sf_factor = factor(SF)) %>%
  pivot_longer(
    cols = c(Database.Size.Norm, Database.Size.Denorm),
    names_to = "Storage_Type",
    values_to = "Size"
  )

y_max_all <- max(Database_ratio$y_top, na.rm = TRUE)

ggp <- ggplot() +
  geom_col(
    data = Database_long,
    aes(x = sf_factor, y = Size, fill = Storage_Type),
    position = position_dodge(width = 0.75),
    width = 0.65,
    colour = "#333333"
  ) +
  geom_text(
    data = Database_ratio,
    aes(x = sf_factor, y = y_top, label = sprintf("%.2f×", ratio)),
    vjust = -0.5,
    size = 4.2,
    fontface = "bold",
    color = "#111111"
  ) +
  scale_fill_manual(
    name = NULL,
    values = c("Database.Size.Norm" = "cyan", "Database.Size.Denorm" = "deepskyblue4"),
    labels = c("Database.Size.Norm" = "Normalized", "Database.Size.Denorm" = "Denormalized")
  ) +
  scale_y_continuous(
    name = "Storage Size (GB)",
    limits = c(0, y_max_all * 1.15),
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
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

print(ggp)
