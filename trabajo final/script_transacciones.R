# 1. Intentamos instalar la versión binaria (ya compilada) que no da errores
install.packages("arules", type = "win.binary")
install.packages("arulesViz", type = "win.binary")

# 2. Si te pregunta "¿Do you want to install from sources...?", escribí: No
# (Presioná la tecla 'n' y Enter)

# 3. Probamos cargarla de nuevo
library(arules)


lista_transacciones <- split(df$page.2..clothing.model., df$session.ID)

# Transformamos la lista en un objeto de transacciones
trans <- as(lista_transacciones, "transactions")

# Miramos el resultado
print("--- Resumen del objeto transaccional ---")
summary(trans)

# Inspeccionamos las primeras 5 canastas para ver si quedó bien
inspect(trans[1:5])