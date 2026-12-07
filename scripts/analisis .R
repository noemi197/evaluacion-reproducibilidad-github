
# PASO 1: IMPORTAR LOS DATOS

datos <- read.csv("datos/practica 15 noemi -practica.csv")






# PASO 7: ANALISIS ESTADISTICO

# Seleccionar los datos completos
datos_validos <- datos[complete.cases(datos[, c("horas", "puntaje")]), ]

# Cantidad de estudiantes analizados
nrow(datos_validos)

# Media de horas de practica
mean(datos_validos$horas)

# Desviacion estandar de horas
sd(datos_validos$horas)

# Media de los puntajes
mean(datos_validos$puntaje)

# Desviacion estandar de los puntajes
sd(datos_validos$puntaje)

# Correlacion de Pearson
cor.test(datos_validos$horas, datos_validos$puntaje,
         method = "pearson")




# Grafico de dispersion
plot(datos_validos$horas,
     datos_validos$puntaje,
     main = "Horas de practica y puntajes de los estudiantes",
     xlab = "Horas de practica de R",
     ylab = "Puntaje en Estadistica",
     pch = 19)

# Agregar linea de tendencia
abline(lm(puntaje ~ horas, data = datos_validos))



# PASO 8: GUARDAR LOS RESULTADOS

# Crear carpeta de resultados si no existe
if (!dir.exists("resultados")) {
  dir.create("resultados", recursive = TRUE)
}


# Crear resumen estadistico
resumen <- data.frame(
  variable = c("Horas de practica", "Puntaje"),
  media = c(mean(datos_validos$horas),
            mean(datos_validos$puntaje)),
  desviacion_estandar = c(sd(datos_validos$horas),
                          sd(datos_validos$puntaje))
)

# Guardar resumen
write.csv(resumen, "resultados/resumen.csv",
          row.names = FALSE)

# Guardar grafico de dispersion
png("resultados/dispersion.png",
    width = 800, height = 600)

plot(datos_validos$horas, datos_validos$puntaje,
     main = "Horas de practica y puntajes",
     xlab = "Horas de practica de R",
     ylab = "Puntaje en Estadistica",
     pch = 19)

abline(lm(puntaje ~ horas, data = datos_validos))
dev.off()

# Guardar resultados de correlacion
prueba <- cor.test(datos_validos$horas,
                   datos_validos$puntaje,
                   method = "pearson")

capture.output(prueba,
               file = "resultados/correlacion.txt")

# Guardar informacion de la sesion
writeLines(capture.output(sessionInfo()),
           "resultados/sesion.txt")

