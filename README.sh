#!/bin/bash
# ===============================================
# 📊 Gráfico de barras - Expresión del gen Saxiphilin
# Autor: Álvaro Gómez
# -----------------------------------------------
# Este script en R genera un gráfico de barras que representa
# la expresión del gen saxiphilin en *Mytilus chilensis*
# en distintos tiempos post exposición a saxitoxina (medido en TPM).
# ===============================================

# ESTRUCTURA DEL REPOSITORIO:
# grafico-de-barras-paper/
# ├── grafico_barras_saxiphilin.R     # Script principal en R
# ├── data/
# │   └── tpm_filtered.csv            # Archivo con expresión TPM
# ├── output/
# │   ├── Figura_expresion_saxiphilin.png
# │   └── Grafico_expresion_saxiphilin.tiff
# └── README.sh                       # Este archivo

# -----------------------------------------------
# 📦 REQUISITOS (en R)
# -----------------------------------------------
# Paquetes requeridos:
#   - dplyr
#   - ggplot2
#   - tidyr
#
# Instalar con:
# Rscript -e 'install.packages(c("dplyr", "ggplot2", "tidyr"))'

# -----------------------------------------------
# ▶️ USO
# -----------------------------------------------
# 1. Asegúrate de tener el archivo "tpm_filtered.csv" en la carpeta ./data/
# 2. Ejecuta el script de R:
#    Rscript grafico_barras_saxiphilin.R
#
# 3. Las figuras generadas se guardarán en ./output/ en formato:
#    - PNG (fondo transparente, 600 dpi)
#    - TIFF (alta resolución para impresión)

# -----------------------------------------------
# 🔍 DETALLES TÉCNICOS
# -----------------------------------------------
# - La escala de colores es continua (gris claro a negro) según TPM.
# - El eje Y se ajusta automáticamente al rango máximo observado.
# - El gráfico es ideal para artículos científicos y presentaciones.

# -----------------------------------------------
# 👨‍🔬 AUTOR
# -----------------------------------------------
# Álvaro Gómez
# Bioingeniería · Universidad de Concepción
# Proyecto de tesis:
# “Análisis transcriptómico de saxiphilin frente a exposición a saxitoxina en Mytilus chilensis”
