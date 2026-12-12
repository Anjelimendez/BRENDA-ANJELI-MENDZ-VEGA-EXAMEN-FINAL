# Examen de laboratorio clínico: análisis reproducible

## Objetivo
Resolver los análisis estadísticos de las preguntas 1–9 y conservar evidencia reproducible para la revisión del proyecto.

## Datos
La carpeta `datos/` contiene las cinco bases sintéticas incluidas en el material PDF: `glucosa.csv` (40 registros), `lotes.csv` (36), `tincion.csv` (48), `biopsias.csv` (240) y `perfiles.csv` (150). Los identificadores se conservan en los CSV, pero no se incluyen como predictores en los modelos.

## Requisitos
R y los paquetes `MASS`, `survival` y `mice`. El script `preparar.R` comprueba su disponibilidad e instala los que falten desde CRAN.

## Ejecución
1. Abra `Examen.Rproj` en RStudio.
2. Ejecute `preparar.R`.
3. Reinicie la sesión de R y ejecute `source("analisis.R", encoding = "UTF-8")` desde el directorio del proyecto.

## Productos
La ejecución guarda en `resultados/` las figuras `Examen_Andrea_Anjeli_Mendez_grafica_1a_glucosa.png`, `Examen_Andrea_Anjeli_Mendez_grafica_2d_tincion.png`, `Examen_Andrea_Anjeli_Mendez_grafica_6a_kaplan_meier.png` y `Examen_Andrea_Anjeli_Mendez_grafica_8c_pca_kmeans.png`, la salida completa `salida_analisis.txt` y la información de sesión `sesion.txt`.

El informe de respuestas e interpretación está en `RESPUESTAS.md`.

Los datos son simulados con fines académicos. No se incorporó información clínica real.
