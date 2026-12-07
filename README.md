# evaluacion-reproducibilidad-github
Analisis estadistico reproducible con RStudio y GitHub utilizando datos simulados de 11 estudiantes.

# Evaluación de reproducibilidad científica con GitHub

## 1. Propósito del proyecto

El propósito de este proyecto es realizar un análisis estadístico reproducible utilizando RStudio y GitHub, para evaluar la relación entre las horas semanales de práctica de R y los puntajes obtenidos por 11 estudiantes en un examen de Estadística.

## 2. Procedencia de los datos

Los datos utilizados son simulados y fueron elaborados con fines académicos. Representan información ficticia de 11 estudiantes y no corresponden a registros de personas reales.

## 3. Estructura del proyecto

- `datos/`: contiene el archivo CSV con los datos de los estudiantes.
- `scripts/`: contiene los scripts de análisis y validación.
- `resultados/`: almacena los archivos generados por el análisis estadístico.
- `README.md`: contiene la descripción y las instrucciones del proyecto.

## 4. Manejo de datos faltantes

Se identificó un valor faltante en la variable puntaje, correspondiente al estudiante E11. Para los cálculos estadísticos que requieren datos completos, se utilizaron únicamente las observaciones válidas, evitando incluir valores faltantes en los resultados.

## 5. Requisitos

- Tener instalado R.
- Contar con RStudio.
- Tener disponibles las librerías utilizadas en el script de análisis.

## 6. Pasos para reproducir el análisis

1. Clonar o descargar el repositorio de GitHub.
2. Abrir el proyecto de RStudio desde su carpeta raíz.
3. Verificar que el archivo CSV se encuentre dentro de la carpeta `datos/`.
4. Ejecutar el script de análisis mediante la instrucción:

   `source("scripts/analisis R.R")`

5. El script importará automáticamente los datos, realizará el análisis estadístico y creará la carpeta `resultados/` si no existe.
6. Comprobar que se hayan generado los cuatro archivos de salida correspondientes.


## 7. Archivos de salida

El análisis genera los siguientes archivos:

- `resultados/resumen.csv`
- `resultados/dispersion.png`
- `resultados/correlacion.txt`
- `resultados/sesion.txt`

Estos archivos contienen el resumen estadístico, el gráfico de dispersión, los resultados de correlación y la información de la sesión de R.sss