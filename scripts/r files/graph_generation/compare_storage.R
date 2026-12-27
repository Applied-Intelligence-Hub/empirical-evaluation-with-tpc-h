library(dplyr)
library(tidyr)
library(ggplot2)
#Comparison between Norm and Denorm Storage Components (at SF10)
## load dataSize data set
dataSize$Type <- factor(
  c("Table Size", "Primary Key Index", "Query Index", "Index Total Size", "Total Data"),
  levels = c("Table Size", "Primary Key Index", "Query Index", "Index Total Size", "Total Data")
)

DataSize_ratio <- dataSize %>%
  mutate(
    ratio = denorm_data / norm_data,
    y_top = pmax(norm_data, denorm_data, na.rm = TRUE)
  )

df_plot_dodged <- DataSize_ratio %>%
  select(Type, norm_data, denorm_data, ratio) %>%
  pivot_longer(
    cols = c(norm_data, denorm_data),
    names_to = "Memory_Type",
    values_to = "Size"
  ) %>%
  mutate(
    Memory_Type = recode(
      Memory_Type,
      "norm_data" = "Normalized",
      "denorm_data" = "Denormalized"
    ),
    Memory_Type = factor(Memory_Type, levels = c("Normalized", "Denormalized"))
  )

dodge_pos <- position_dodge(width = 0.75)
y_max_all <- max(df_plot_dodged$Size, na.rm = TRUE)

df_ratio_top <- DataSize_ratio %>%
  mutate(label_ratio = ifelse(is.finite(ratio), sprintf("%.2fx", ratio), "Inf"))

ggp <- ggplot() +
  geom_col(
    data = df_plot_dodged,
    aes(x = Type, y = Size, fill = Memory_Type),
    position = dodge_pos,
    width = 0.68,
    colour = "#333333"
  ) +
  geom_text(
    data = df_ratio_top,
    aes(x = Type, y = y_top, label = label_ratio),
    vjust = -0.5,
    size = 4.0,
    fontface = "bold",
    color = "#111111"
  ) +
  scale_fill_manual(
    name = NULL,
    values = c("Normalized" = "cyan", "Denormalized" = "deepskyblue4"),
    labels = c("Normalized" = "Normalized", "Denormalized" = "Denormalized")
  ) +
  scale_y_continuous(
    name = "Storage Size (GB)",
    limits = c(0, y_max_all * 1.15),
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
    x = "Storage Component"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_blank(),
    axis.text = element_text(size = 12, color = "black"),
    axis.text.x = element_text(angle = 15, hjust = 1),
    axis.title = element_text(size = 13),
    legend.position = "top",
    legend.title = element_blank(),
    legend.text = element_text(size = 12),
    panel.grid.minor = element_blank()
  )

print(ggp)

