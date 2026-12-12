# Examen final resuelto: sistematización y métodos estadísticos

## Fuente y ejecución

Las cinco bases se reconstruyeron desde las tablas de datos del PDF `LEEME(1)-fusionado.pdf` y se analizaron en R. El proyecto contiene las tablas CSV, el script ejecutable, la salida completa, las figuras requeridas y la información de sesión. Los identificadores se excluyeron de los modelos. Se usó α = 0,05 y los intervalos se reportan al 95 %.

**Nota de consistencia:** los resultados escritos en `pasted_content.txt` para algunas partes de las preguntas 3 y 4 no coinciden con las filas de biopsias del PDF de datos. Las respuestas de este documento corresponden a los 240 registros tabulados en ese PDF y reproducidos en `datos/biopsias.csv`.

## 1. Comparación de métodos de glucosa

**1.a.** La correlación de Pearson fue **r = 0,9976, p < 0,001** (n = 40). La gráfica coloca el analizador en Y, la referencia en X, la recta ajustada y la línea identidad.

**1.b.** La regresión estimada fue **analizador = 0,151 + 1,033 × referencia**, con **R² = 0,9953**. Para una referencia de 120 mg/dL, la lectura esperada es **124,10 mg/dL**.

**1.c.** Corresponde una prueba t pareada porque los dos métodos se aplicaron a las mismas 40 muestras. La diferencia media analizador − referencia fue **4,783 mg/dL** (IC 95 %: **3,826 a 5,739**), **t(39) = 10,10, p < 0,001**.

**1.d.** No se deben intercambiar los métodos por la correlación solamente. Se observa sesgo promedio positivo de 4,783 mg/dL; se recomienda complementar con límites de acuerdo de Bland–Altman y revisar posible sesgo proporcional.

## 2. Lotes y protocolos de tinción

**2.a.** Las medias fueron A = **99,658**, B = **100,358** y C = **104,292 mg/dL**. ANOVA: H₀: μA = μB = μC; **F(2, 33) = 22,306, p < 0,001**.

**2.b.** Tukey: C − A = **4,633 mg/dL**, p ajustado < 0,001; C − B = **3,933 mg/dL**, p ajustado < 0,001. El lote C supera a A y B. B − A = **0,700 mg/dL**, p ajustado = **0,622**; no se detecta diferencia entre A y B.

**2.c.** El ANOVA de dos vías detectó interacción protocolo × horas: **F(2, 42) = 50,094, p < 0,001**.

**2.d.** B − A fue **+22,888 UA** a las 6 horas y **−17,262 UA** a las 24 horas. B tuvo mayor intensidad a las 6 h y A a las 24 h; no es el mismo protocolo el superior en ambos tiempos.

## 3. Compromiso ganglionar

**3.a.** Entre los 149 casos sin invasión, 19 presentaron compromiso ganglionar (**12,75 %**). Entre los 91 casos con invasión, fueron 41 (**45,05 %**). La frecuencia esperada mínima fue **22,75**. Chi-cuadrado de Pearson sin corrección: **χ²(1) = 31,40, p < 0,001**.

**3.b.** La OR cruda para invasión presente frente a ausente fue **5,61** (IC 95 %: **2,98 a 10,58**), p < 0,001.

**3.c.** Ajustando por edad y tamaño tumoral, la OR fue **4,12** (IC 95 %: **2,12 a 8,02**), p < 0,001. Es algo menor que la OR cruda, pero mantiene asociación positiva.

**3.d.** En 240 biopsias, el compromiso ganglionar fue más frecuente con invasión linfovascular presente que ausente (45,1 % frente a 12,8 %; OR cruda = 5,61; IC 95 %: 2,98–10,58). Tras ajustar por edad y tamaño tumoral, la asociación persistió (OR ajustada = 4,12; IC 95 %: 2,12–8,02; p < 0,001), sin implicar causalidad.

## 4. Grado histológico y marcadores

**4.a.** Spearman: **ρ = 0,546, p < 0,001**, asociación positiva moderada entre grado e intensidad IHQ.

**4.b.** Kendall tau-b: **τ-b = 0,483, p < 0,001**. Tau-b es apropiado porque ambas variables son ordinales discretas y presentan empates; el estadístico ajusta por empates en ambas variables.

**4.c.** En el modelo ordinal con Ki-67 y edad, por cada 10 puntos porcentuales adicionales de Ki-67, la OR fue **2,121** (IC 95 %: **1,670 a 2,692**), p < 0,001.

**4.d.** Manteniendo fija la edad, cada aumento de 10 puntos de Ki-67 multiplica por aproximadamente 2,12 los momios de estar en una categoría histológica superior. Los cortes acumulados son grado ≤1 frente a >1 y grado ≤2 frente a >2; el modelo supone una OR común en ambos.

## 5. Recuento mitótico por superficie

**5.a.** Sin invasión: 872 mitosis en 418,4 mm², tasa cruda **2,084 mitosis/mm²**. Con invasión: 868 mitosis en 273,2 mm², tasa **3,177 mitosis/mm²**.

**5.b.** Se ajustó una regresión de Poisson con `offset(log(area_mm2))`. El offset fija el coeficiente del logaritmo del área en 1, de modo que los coeficientes modelan tasas por mm² y no conteos sin ajuste por superficie.

**5.c.** La IRR ajustada de invasión fue **1,286** (IC 95 %: **1,164 a 1,421**), p < 0,001. Para un mismo Ki-67, la tasa esperada es **28,63 % mayor** con invasión presente.

**5.d.** Dispersión de Pearson = **1,056**. No indica sobredispersión importante. Si la hubiera, una alternativa sería regresión binomial negativa o cuasi-Poisson.

## 6. Sobrevida global

**6.a.** Hubo **88 fallecimientos** y **152 censuras**. La curva de Kaplan–Meier se estratificó por invasión, con marcas de censura y ejes rotulados.

**6.b.** A 24 meses, la sobrevida estimada fue **0,767** (IC 95 %: 0,700–0,841) sin invasión y **0,659** (IC 95 %: 0,564–0,770) con invasión. Log-rank: **χ²(1) = 5,86, p = 0,016**.

**6.c.** En Cox ajustado por edad y tamaño tumoral, la HR de invasión fue **1,112** (IC 95 %: **0,706 a 1,752**), p = **0,648**. A covariables constantes, el modelo no detecta diferencia estadísticamente significativa en el riesgo instantáneo.

**6.d.** La prueba global de Schoenfeld fue **χ²(3) = 3,269, p = 0,352**; no se detecta evidencia de violación del supuesto de riesgos proporcionales. Log-rank compara curvas sin ajuste, mientras que Cox estima la asociación condicionada por edad y tamaño tumoral; por eso pueden diferir.

## 7. Perfil bioquímico por sede

**7.a.** En el modelo ALT ~ sede, la diferencia B − A fue **10,27 U/L** (IC 95 %: **5,90 a 14,65**), p < 0,001.

**7.b.** Al ajustar por edad, la diferencia B − A fue **6,10 U/L** (IC 95 %: **0,35 a 11,84**), p = **0,038**. El coeficiente se redujo al controlar la edad.

**7.c.** En la MANOVA de ALT y AST, después de introducir edad, el efecto multivariado de sede presentó **traza de Pillai = 0,184; F aproximada(2, 146) = 16,4; p < 0,001**.

**7.d.** El modelo 7.b tiene solo ALT como respuesta y estima la diferencia de medias ajustada por edad. El modelo 7.c evalúa conjuntamente el vector ALT–AST. El perfil conjunto difiere entre sedes tras considerar la edad, sin atribuir el efecto a una enzima en particular.

## 8. PCA y k-medias

**8.a.** Se estandarizaron ALT, AST, GGT, TG y HDL para colocarlas en escalas comparables antes de usar distancias y componentes. Es aprendizaje no supervisado porque no se utiliza una variable de resultado o etiqueta para formar los grupos.

**8.b.** CP1 explicó **57,3 %**, CP2 **33,5 %** y juntas **90,8 %** de la varianza.

**8.c.** Con `set.seed(2026)`, k = 3, `nstart = 50` e `iter.max = 100`, los tamaños fueron **54, 50 y 46**. El gráfico CP1–CP2 distingue los tres grupos.

**8.d.** Medias por grupo en escala original:

| Grupo | ALT | AST | GGT | TG | HDL |
|---|---:|---:|---:|---:|---:|
| 1 (n=54) | 24,041 | 21,939 | 20,837 | 94,998 | 61,274 |
| 2 (n=50) | 33,410 | 30,552 | 38,962 | 223,054 | 36,418 |
| 3 (n=46) | 54,867 | 49,020 | 70,733 | 133,576 | 50,313 |

El grupo 2 tiene la media de TG más alta y HDL más bajo (223,054 y 36,418 mg/dL). La clasificación es exploratoria y depende de las variables, la estandarización y el número de grupos elegidos; no es diagnóstico ni garantiza grupos reproducibles en otra muestra.

## 9. Imputación múltiple de IMC

**9.a.** Faltaban **30 de 150 valores de IMC (20 %)**. En casos completos, n = **120**; la pendiente fue **2,489 U/L por kg/m²** (IC 95 %: **1,823 a 3,155**).

**9.b.** Se imputó solo IMC mediante PMM, con ALT, edad y sede como predictores, m = 20, maxit = 10 y seed = 2026.

**9.c.** La estimación combinada según Rubin fue **2,583 U/L por kg/m²**, EE = **0,302**, IC 95 %: **1,987 a 3,180**, p < 0,001.

**9.d.** La pendiente imputada supera levemente la de casos completos: 2,583 frente a 2,489 U/L por unidad de IMC. MAR supone que la probabilidad de faltar en IMC depende de variables observadas incluidas en el modelo, no del IMC faltante tras condicionarlas. Las veinte imputaciones representan la incertidumbre entre valores imputados; se combinan con las reglas de Rubin para incorporar variación dentro y entre imputaciones.

## 10. Proyecto reproducible y revisión

**10.a.** `analisis.R` se ejecutó en R desde el directorio del proyecto. Las cuatro figuras se guardaron como PNG, la salida estadística en `resultados/salida_analisis.txt` y la sesión en `resultados/sesion.txt`.

**10.b.** `README.md` documenta objetivo, origen sintético, paquetes, ejecución y productos. `.gitignore` excluye archivos locales de RStudio y conserva `Examen.Rproj`.

**10.c.** Se creó la rama `analisis-estadistico` y se registraron cambios en Git. El historial se conserva en `historial.txt`.

**10.d.** Se rechazó convertir las censuras a fallecimientos. La variable `evento = 0` identifica censura y `evento = 1` fallecimiento; recodificar 0 como 1 inflaría falsamente la cantidad de eventos. `REVISION.md` contiene la decisión y su verificación con `table(b$evento)` y un control de valores válidos.