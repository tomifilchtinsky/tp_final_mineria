# A. Gráfico de "Efecto Estante": Clicks según posición en pantalla
ggplot(df_limpio, aes(x = location, fill = location)) +
  geom_bar() +
  labs(title = "Efecto Estante: ¿Dónde miran más los usuarios?",
       subtitle = "Posiciones 1-3 son superiores, 4-6 son inferiores",
       x = "Ubicación de la foto en pantalla", y = "Cantidad de Clicks") +
  theme_minimal() + guides(fill="none")

# B. Gráfico de "Preferencia Visual": Frente vs Perfil
ggplot(df_limpio, aes(x = model.photography, fill = model.photography)) +
  geom_bar() +
  scale_x_discrete(labels = c("1" = "De Frente (En Face)", "2" = "De Perfil (Profile)")) +
  labs(title = "Impacto del Tipo de Fotografía en el Click",
       x = "Ángulo de la Modelo", y = "Total de Interacciones") +
  theme_minimal() + scale_fill_brewer(palette = "Set2")

# C. Análisis de Sensibilidad al Precio (Price 2)
# ¿Quienes ven productos caros navegan más?
conversion_precio <- df_limpio %>%
  group_by(session.ID, price.2) %>%
  summarise(Clicks = n())

ggplot(conversion_precio, aes(x = price.2, y = Clicks, fill = price.2)) +
  geom_boxplot() +
  scale_x_discrete(labels = c("1" = "Producto Caro (> Promedio)", "2" = "Producto Barato (< Promedio)")) +
  labs(title = "Navegación según Exclusividad del Producto",
       x = "Segmento de Precio", y = "Clicks por Sesión") +
  theme_minimal() + ylim(0, 40)
