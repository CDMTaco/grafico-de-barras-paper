# ================================================
# Gráfico de barras - Expresión de saxiphilin
# Autor: Álvaro Gómez
# Descripción: Genera un gráfico de barras en escala de grises
# mostrando la expresión del gen saxiphilin en diferentes tiempos
# post exposición a saxitoxina (medido en TPM).
# ================================================

# --------------------------------
# Cargar librerías necesarias
# --------------------------------
library(dplyr)
library(ggplot2)
library(tidyr)

# --------------------------------
# Leer archivo CSV con datos TPM
# --------------------------------
df <- read.csv("data/tpm_filtered.csv", 
               sep = ",", check.names = TRUE)

# --------------------------------
# Filtrar el gen saxiphilin por su ID
# --------------------------------
saxi <- filter(df, Gene_id == "MCH030139.1")

# --------------------------------
# Convertir datos a formato largo y reordenar niveles de tiempo
# --------------------------------
saxi_long <- saxi %>%
  pivot_longer(cols = starts_with("TPM_"), 
               names_to = "Tiempo", 
               values_to = "TPM") %>%
  mutate(
    Tiempo = factor(sub("TPM_", "", Tiempo), 
                    levels = c("0HRS", "4HRS", "8HRS", "16HRS", "24HRS", "48HRS")),
    Tiempo = recode(Tiempo, "0HRS" = "CTR")
  ) %>%
  mutate(Tiempo = factor(Tiempo, levels = c("CTR", "4HRS", "8HRS", "16HRS", "24HRS", "48HRS")))

# --------------------------------
# Calcular límites y cortes del eje Y automáticamente
# --------------------------------
max_tpm <- ceiling(max(saxi_long$TPM) / 100) * 100
y_breaks <- seq(0, max_tpm + 100, by = 100)
y_limit <- c(0, max_tpm + 50)

# --------------------------------
# Crear gráfico de barras en escala de grises
# --------------------------------
p <- ggplot(saxi_long, aes(x = Tiempo, y = TPM, fill = TPM)) +
  geom_col(width = 0.5, alpha = 0.9, color = "black") +
  scale_fill_gradient(low = "gray90", high = "black") +  # Relleno según valor TPM
  geom_text(aes(label = round(TPM, 1)), vjust = -0.5, size = 3, color = "black") +
  scale_y_continuous(
    breaks = y_breaks,
    limits = y_limit,
    expand = c(0, 0)
  ) +
  theme_classic(base_size = 14) +
  labs(
    title = "Expresión del gen Saxiphilin en Mytilus chilensis",
    x = "Horas post-exposición a saxitoxina",
    y = "Transcritos por millón (TPM)",
    fill = "TPM"
  ) +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold"),
    axis.title.x = element_text(hjust = 0.5, face = "bold"),
    axis.title.y = element_text(hjust = 0.5, face = "bold"),
    axis.text = element_text(color = "black"),
    legend.position = "right"
  )

# --------------------------------
# Exportar gráfico como TIFF (alta calidad, fondo blanco)
# --------------------------------
ggsave(
  filename = "output/Figura_expresion_saxiphilin.tiff",
  plot = p,
  width = 8, height = 6, units = "in", dpi = 600, bg = "white"
)

# --------------------------------
# Exportar gráfico como PNG (fondo transparente)
# --------------------------------
ggsave(
  filename = "output/Figura_expresion_saxiphilin.png",
  plot = p,
  width = 8,
  height = 6,
  units = "in",
  dpi = 600,
  bg = "transparent"  # Cambiar a "white" si se necesita fondo blanco
)