library(dplyr)
library(ggplot2)

# Aseguramos carga de datos
df <- read.csv2("e-shop clothing 2008.csv", stringsAsFactors = TRUE)

# 1. Preparación de datos agrupados por Sesión
data_sesiones <- df %>%
  group_by(session.ID) %>%
  summarise(
    clicks = max(order),
    cantidad_productos = n_distinct(page.2..clothing.model.),
    pais = first(country), # El país es el mismo para toda la sesión
    # Para categorías, tomamos la que más veces visitó en esa sesión (Moda)
    categoria_principal = names(which.max(table(page.1..main.category.)))
  )

# --- Gráfico 1: Clicks por sesión ---
ggplot(data_sesiones, aes(x = clicks)) +
  geom_histogram(binwidth = 2, fill = "#3498db", color = "white") +
  xlim(0, 50) + # Limitamos para ver mejor el grueso (la cola es muy larga)
  labs(title = "Distribución de Clicks por Sesión", x = "Total de Clicks", y = "Frecuencia") +
  theme_minimal()

# --- Gráfico 2: Sesiones por País ---
ggplot(data_sesiones, aes(x = as.factor(pais))) +
  geom_bar(fill = "#e67e22") +
  labs(title = "Cantidad de Sesiones por País (Código IP)", x = "Código de País", y = "Total de Sesiones") +
  theme_minimal()

# --- Gráfico 3: Productos vistos por Sesión ---
ggplot(data_sesiones, aes(x = cantidad_productos)) +
  geom_bar(fill = "#2ecc71") +
  xlim(0, 20) +
  labs(title = "Variedad de Productos vistos por Sesión", x = "Cantidad de Modelos Distintos", y = "Frecuencia") +
  theme_minimal()

# --- Gráfico 4: Categoría de producto dominante por Sesión ---
# 1:pantalones, 2:faldas, 3:blusas, 4:sale
ggplot(data_sesiones, aes(x = as.factor(categoria_principal))) +
  geom_bar(fill = "#9b59b6") +
  scale_x_discrete(labels = c("1" = "Pantalones", "2" = "Faldas", "3" = "Blusas", "4" = "Sale")) +
  labs(title = "Categoría Predominante por Sesión", x = "Categoría", y = "Cantidad de Sesiones") +
  theme_minimal()