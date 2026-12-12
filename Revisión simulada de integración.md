# Revisión simulada de integración

**Rama de origen:** `analisis-estadistico`  
**Rama de destino:** `main`  
**Decisión:** cambios aceptados; propuesta de recodificación de `evento` rechazada.

## Comentarios de revisión

Se completó el análisis reproducible de las preguntas 1–9, con cuatro figuras, salida estadística y documentación. Se conservaron los CSV fuente y se excluyeron los identificadores de los modelos.

## Propuesta sobre `evento`

Un colega propone recodificar como 1 todos los valores 0 de `evento`. Se rechaza: 1 representa fallecimiento y 0 representa censura a la derecha. Cambiar 0 por 1 trataría a cada paciente censurado como fallecido en la fecha de su último contacto, aumentaría artificialmente los eventos y alteraría la curva de Kaplan–Meier, el log-rank y los coeficientes del modelo de Cox.

## Comprobación reproducible

```r
b <- read.csv("datos/biopsias.csv")
stopifnot(all(b$evento %in% c(0, 1)))
table(b$evento)
# Control adicional: mantener los datos fuente sin modificarlos.
stopifnot(identical(b$evento, read.csv("datos/biopsias.csv")$evento))
```

No se reemplazan las censuras. La variable `evento` se entrega con su codificación original.