
# PASO 6: VALIDACION DE LOS DATOS

library(readr)

# Importar los datos
datos <- read_csv("datos/practica 15 noemi -practica.csv")

# Cantidad de estudiantes
nrow(datos)

# Cantidad de columnas
ncol(datos)

# Nombres de las variables
names(datos)

# Revisar los datos
head(datos)

# Identificar datos faltantes
colSums(is.na(datos))

# Verificar identificadores repetidos
anyDuplicated(datos$ID)

# Comprobar horas de practica mayores que cero
sum(datos$horas <= 0, na.rm = TRUE)

# Comprobar puntajes entre 0 y 20
sum(datos$puntaje < 0 | datos$puntaje > 20, na.rm = TRUE)
