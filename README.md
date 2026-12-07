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

  source("scripts/analisis.R")

5. El script importará automáticamente los datos, realizará el análisis estadístico y creará la carpeta `resultados/` si no existe.
6. Comprobar que se hayan generado los cuatro archivos de salida correspondientes.


## 7. Archivos de salida

El análisis genera los siguientes archivos:

- `resultados/resumen.csv`
- `resultados/dispersion.png`
- `resultados/correlacion.txt`
- `resultados/sesion.txt`

Estos archivos contienen el resumen estadístico, el gráfico de dispersión, los resultados de correlación y la información de la sesión de R.





## 12. Interpretación estadística de los resultados

El análisis se realizó con 10 observaciones completas (N = 10). Se obtuvo un coeficiente de correlación de Pearson de r = 0.9405645, lo que indica una relación lineal positiva muy fuerte entre las horas de estudio y el puntaje obtenido.

Esto significa que, en los datos analizados, a mayor cantidad de horas de estudio se observa una tendencia a obtener puntajes más altos. Sin embargo, esta correlación no demuestra que las horas de estudio sean la única causa de un mejor puntaje.

## 13. Respuestas individuales

**Autora: Noemi Antay**

### 1. ¿Qué información permite repetir el análisis con los mismos datos? ¿Y qué habría que hacer para estudiar la misma pregunta con datos nuevos?

Para repetir el análisis con los mismos datos se necesita el archivo CSV original, el código de R utilizado, las variables analizadas y las instrucciones para ejecutar el proyecto. También se debe conservar la estructura de carpetas y contar con las librerías necesarias.

Para estudiar la misma pregunta con datos nuevos, se tendría que recopilar información de nuevos participantes utilizando las mismas variables y criterios. Después, se actualizaría el archivo CSV, se verificaría la calidad de los datos y se ejecutaría nuevamente el script de análisis.

### 2. ¿Qué diferencia hay entre un commit y un Pull Request? ¿Y cómo ayuda la revisión a detectar un problema concreto de reproducibilidad?

Un commit es un registro de los cambios realizados en los archivos del proyecto, acompañado de un mensaje que describe la modificación. Un Pull Request es una solicitud para integrar los cambios de una rama a otra, permitiendo revisar las modificaciones antes de incorporarlas.

La revisión ayuda a detectar problemas de reproducibilidad porque permite comprobar si el código funciona, si las rutas de los archivos son correctas y si las instrucciones permiten ejecutar nuevamente el análisis. En este proyecto, se incorporó la importación automática del archivo CSV para evitar que el objeto `datos` no estuviera disponible al ejecutar el script.

## 14. Entrega del proyecto

**Repositorio de GitHub:**  
https://github.com/noemi197/evaluacion-reproducibilidad-github

**Pull Requests integrados:**

- PR 1 – Mejora de la validación y control de calidad de los datos: https://github.com/noemi197/evaluacion-reproducibilidad-github/pull/1
- PR 2 – Actualización de la documentación del proyecto: https://github.com/noemi197/evaluacion-reproducibilidad-github/pull/2

**Archivos y estructura del proyecto:**

- Archivo del proyecto de RStudio (`.Rproj`).
- scripts/analisis.R.
- Datos originales: `datos/practica 15 noemi -practica.csv`.
- Archivo de documentación: `README.md`.
- Archivo de exclusiones de Git: `.gitignore`.

**Datos de verificación de los integrantes:**

- Autora: Noemi Antay.
- Trabajo realizado: individual.
- Observación: no se contó con un segundo integrante para realizar una revisión externa. Se efectuó una autorrevisión técnica y se dejó constancia de ello en GitHub.

**Verificación de reproducibilidad:**
- Número de observaciones completas (N): 10.
- Correlación de Pearson (r): 0.9405645.
- Commit ejecutado durante la prueba de reproducibilidad: `6b13eaa1f21418707814abd47752bebe04530b9b`.
- Commit final integrado en la rama `main`: `952ff3b65360844ca3464d390277ede186071ef2`.
- Resultado: el script se ejecutó correctamente y generó los cuatro archivos de resultados.


