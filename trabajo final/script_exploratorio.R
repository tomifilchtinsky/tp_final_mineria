#  Cargar librerías necesarias
library(ggplot2)
library(dplyr)

# 1. Cargar el dataset
# Nota: Usamos read.csv2 porque el archivo usa ";" como separador
df <- read.csv2("e-shop clothing 2008.csv", stringsAsFactors = TRUE)

# 2. Inspección básica de la estructura
print("--- Estructura del Dataset ---")
str(df)

print("--- Resumen Estadístico ---")
summary(df)

# 3 Verificación de valores faltantes (NAs)
print("--- Valores faltantes por columna ---")
colSums(is.na(df))

# 4. Gráfico 1: Distribución por Categoría Principal (Corregido)
ggplot(df, aes(x = as.factor(page.1..main.category.))) +
  geom_bar(fill = "steelblue", color = "black", alpha = 0.8) +
  scale_x_discrete(labels = c("1" = "Pantalones", "2" = "Faldas", "3" = "Blusas", "4" = "Liquidación (Sale)")) +
  labs(title = "Distribución de Clicks por Categoría Principal",
       x = "Categoría de Producto",
       y = "Cantidad de Clicks (Frecuencia)") +
  theme_minimal()

# 5. Gráfico 2: Histograma de Precios
ggplot(df, aes(x = price)) +
  geom_histogram(binwidth = 5, fill = "forestgreen", color = "white") +
  labs(title = "Distribución de Precios en las Interacciones",
       x = "Precio (USD)",
       y = "Frecuencia de Clicks") +
  theme_minimal()

# 6. Gráfico 3: Top de Países con Mayor Navegación
paises_top <- df %>% 
  group_by(country) %>% 
  summarise(Clicks = n()) %>% 
  arrange(desc(Clicks)) %>% 
  head(10)

ggplot(paises_top, aes(x = reorder(as.factor(country), -Clicks), y = Clicks)) +
  geom_col(fill = "darkorange", alpha = 0.8) +
  labs(title = "Top 10 Países con Mayor Actividad en la E-shop",
       x = "Código de País (IP)",
       y = "Total de Clicks") +
  theme_minimal()

