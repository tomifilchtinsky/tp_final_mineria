# 1. Cargar librerías
library(dplyr)
library(ggplot2)

# 2. Re-cargar el dataset por seguridad
df <- read.csv2("e-shop clothing 2008.csv", stringsAsFactors = TRUE)

# =========================================================================
# FASE 2 KDD: PREPROCESAMIENTO Y TRANSFORMACIÓN
# =========================================================================

# Convertimos las columnas que R cree que son números matemáticos a Factores (Categorías)
df_limpio <- df %>%
  mutate(
    month = as.factor(month),
    day = as.factor(day),
    country = as.factor(country),
    category = as.factor(page.1..main.category.), # Renombramos de paso
    colour = as.factor(colour),
    location = as.factor(location),
    model.photography = as.factor(model.photography),
    price.2 = as.factor(price.2),
    page = as.factor(page)
  ) %>%
  select(-year, -page.1..main.category.) # Eliminamos 'year' por ser constante (2008)

print("--- Estructura posterior a la transformación ---")
str(df_limpio)

# =========================================================================
# FASE 3 KDD: MINERÍA / ANÁLISIS DE SESIONES (Punto B del TP)
# =========================================================================

# Agrupamos los datos por cada sesión única de usuario para medir su comportamiento
sesiones <- df_limpio %>%
  group_by(session.ID) %>%
  summarise(
    Total_Clicks = max(order),                          # El orden más alto indica el total de clicks
    Productos_Vistos = n_distinct(page.2..clothing.model.), # Modelos de ropa distintos que miró
    Paginas_Navegadas = n_distinct(page),               # Cuántas páginas del sitio recorrió
    Gasto_Promedio_Visto = mean(price)                  # El precio promedio de lo que estuvo mirando
  )

print("--- Resumen Estadístico de las Sesiones de Usuario ---")
summary(sesiones)

# =========================================================================
# VISUALIZACIONES PARA EL INFORME
# =========================================================================

# Gráfico A: Distribución de clicks por sesión (Largo de la navegación)
# Filtramos sesiones de menos de 30 clicks para ver mejor el grueso del comportamiento
ggplot(sesiones %>% filter(Total_Clicks <= 30), aes(x = Total_Clicks)) +
  geom_histogram(binwidth = 1, fill = "purple", color = "white", alpha = 0.8) +
  labs(title = "Distribución del Total de Clicks por Sesión",
       subtitle = "Navegaciones cortas y medianas (hasta 30 clicks)",
       x = "Cantidad de Clicks en la Sesión",
       y = "Cantidad de Sesiones (Usuarios)") +
  theme_minimal()

# Gráfico B: Relación entre Productos Vistos y Páginas Navegadas
ggplot(sesiones, aes(x = as.factor(Paginas_Navegadas), y = Productos_Vistos)) +
  geom_boxplot(fill = "lightblue", outlier.color = "red", outlier.shape = 1) +
  labs(title = "Modelos de Ropa Vistos según la Profundidad de Páginas Navegadas",
       x = "Número de Páginas de la Web Recorridas (1 a 5)",
       y = "Variedad de Productos Vistos") +
  theme_minimal()