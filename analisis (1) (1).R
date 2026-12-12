# Examen final: Sistematización y métodos estadísticos
# Los identificadores se excluyen de todos los modelos.
options(stringsAsFactors = FALSE, digits = 5)
set.seed(2026)
paquetes <- c("MASS", "survival", "mice")
faltan <- paquetes[!vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)]
if (length(faltan)) stop("Instale/verifique paquetes con preparar.R: ", paste(faltan, collapse = ", "))
suppressPackageStartupMessages({library(survival); library(mice)})

leer <- function(nombre) read.csv(file.path("datos", nombre), na.strings = "NA")
g <- leer("glucosa.csv"); lotes <- leer("lotes.csv"); tinc <- leer("tincion.csv")
b <- leer("biopsias.csv"); p <- leer("perfiles.csv")
dir.create("resultados", showWarnings = FALSE)
# Guardar todas las salidas estadísticas en un archivo además de mostrarlas en consola.
sink(file.path("resultados", "salida_analisis.txt"), split = TRUE)
cat("EXAMEN RESUELTO - SALIDA DE R\nFecha de ejecución:", as.character(Sys.time()), "\n\n")

# 1. Comparación de métodos de glucosa
cat("\n===== PREGUNTA 1 =====\n")
m1 <- lm(analizador ~ referencia, data = g)
png("resultados/Examen_Andrea_Anjeli_Mendez_grafica_1a_glucosa.png", 1600, 1200, res = 200)
plot(g$referencia, g$analizador, xlab="Referencia (mg/dL)", ylab="Analizador (mg/dL)",
     main="Método nuevo frente al método de referencia", pch=19, col="#1f4e78")
abline(m1, col="#c0392b", lwd=2); abline(0,1,col="#2e7d32",lwd=2,lty=2)
legend("topleft", c("Muestras", "Recta ajustada", "Identidad y = x"), pch=c(19,NA,NA),
       lty=c(NA,1,2), col=c("#1f4e78","#c0392b","#2e7d32"), bty="n")
dev.off()
print(cor.test(g$referencia, g$analizador, method="pearson"))
print(summary(m1)); print(predict(m1, data.frame(referencia=120), interval="confidence"))
dif <- g$analizador-g$referencia
print(t.test(g$analizador,g$referencia,paired=TRUE)); print(c(media_diferencia=mean(dif),sd=sd(dif)))
cat("Interpretación: correlación no demuestra concordancia; evaluar sesgo y límites de acuerdo mediante Bland-Altman y, si procede, Deming/Passing-Bablok.\n")

# 2. Lotes y tinción
cat("\n===== PREGUNTA 2 =====\n")
lotes$lote <- factor(lotes$lote, levels=c("A","B","C"))
print(aggregate(glucosa~lote,lotes,function(x)c(n=length(x),media=mean(x),sd=sd(x))))
a2 <- aov(glucosa~lote,data=lotes); print(summary(a2)); print(TukeyHSD(a2))
tinc$protocolo <- factor(tinc$protocolo,levels=c("A","B")); tinc$horas_f <- factor(tinc$horas,levels=c(6,12,24))
a2t <- aov(intensidad~protocolo*horas_f,data=tinc); print(summary(a2t))
med <- aggregate(intensidad~protocolo+horas_f,tinc,mean); print(med)
png("resultados/Examen_Andrea_Anjeli_Mendez_grafica_2d_tincion.png",1600,1200,res=200)
with(med,{mat <- xtabs(intensidad~horas_f+protocolo); matplot(c(6,12,24),mat,type="b",pch=c(16,17),lty=1:2,lwd=2,
 xlab="Horas de fijación",ylab="Intensidad media (UA)",main="Medias por protocolo y tiempo",xaxt="n",col=c("#1f4e78","#c0392b")); axis(1,at=c(6,12,24)); legend("topright",c("A","B"),col=c("#1f4e78","#c0392b"),pch=c(16,17),lty=1:2,bty="n")})
dev.off()
for(h in c("6","24")){z<-subset(med,horas_f==h); cat("B-A a horas",h,"=",z$intensidad[z$protocolo=="B"]-z$intensidad[z$protocolo=="A"],"\n")}

# 3. Compromiso ganglionar
cat("\n===== PREGUNTA 3 =====\n")
tab <- table(invasion=b$invasion,ganglio=b$ganglio); print(tab); print(round(100*prop.table(tab,1),2))
chi <- chisq.test(tab,correct=FALSE); print(chi); print(c(min_expected=min(chi$expected)))
b$invasion_f <- factor(b$invasion,levels=c(0,1))
log_cruda <- glm(ganglio~invasion_f,data=b,family=binomial()); log_aj <- glm(ganglio~invasion_f+edad+tam_mm,data=b,family=binomial())
wald <- function(model,term){co<-coef(summary(model))[term,]; c(estimacion=exp(co[1]),IC95_inf=exp(co[1]-1.96*co[2]),IC95_sup=exp(co[1]+1.96*co[2]),p=co[4])}
print(wald(log_cruda,"invasion_f1")); print(summary(log_aj)); print(wald(log_aj,"invasion_f1"))

# 4. Grado e IHQ, regresión ordinal
cat("\n===== PREGUNTA 4 =====\n")
print(cor.test(b$grado,b$ihq,method="spearman",exact=FALSE)); print(cor.test(b$grado,b$ihq,method="kendall",exact=FALSE))
b$grado_ord<-ordered(b$grado,levels=1:3)
ord<-MASS::polr(grado_ord~I(ki67/10)+edad,data=b,Hess=TRUE); print(summary(ord))
co<-coef(summary(ord))["I(ki67/10)",]; print(c(OR=exp(co[1]),IC95_inf=exp(co[1]-1.96*co[2]),IC95_sup=exp(co[1]+1.96*co[2]),p=2*pnorm(-abs(co[1]/co[2]))))
cat("Cortes: grado <=1 frente a >1 y grado <=2 frente a >2; odds ratio común en ambos cortes bajo odds proporcionales.\n")

# 5. Mitosis por superficie
cat("\n===== PREGUNTA 5 =====\n")
print(do.call(rbind,lapply(split(b,b$invasion),function(x)data.frame(invasion=x$invasion[1],n=nrow(x),mitosis=sum(x$mitosis),area=sum(x$area_mm2),tasa=sum(x$mitosis)/sum(x$area_mm2)))))
pois<-glm(mitosis~invasion_f+ki67+offset(log(area_mm2)),data=b,family=poisson()); print(summary(pois)); print(wald(pois,"invasion_f1"))
cat("Cambio porcentual de tasa para invasión =",100*(exp(coef(pois)["invasion_f1"])-1),"%.\n")
cat("Dispersión Pearson/df =",sum(residuals(pois,type="pearson")^2)/pois$df.residual,"; ante sobredispersión importante considerar binomial negativa o cuasi-Poisson.\n")

# 6. Sobrevida global
cat("\n===== PREGUNTA 6 =====\n")
print(table(evento=b$evento)); print(table(invasion=b$invasion,evento=b$evento))
km<-survfit(Surv(meses,evento)~invasion_f,data=b)
png("resultados/Examen_Andrea_Anjeli_Mendez_grafica_6a_kaplan_meier.png",1600,1200,res=200)
plot(km,col=c("#1f4e78","#c0392b"),lwd=2,mark.time=TRUE,xlab="Meses desde el diagnóstico",ylab="Probabilidad de sobrevida",main="Kaplan-Meier por invasión linfovascular")
legend("bottomleft",c("Ausente","Presente"),col=c("#1f4e78","#c0392b"),lwd=2,bty="n"); dev.off()
print(summary(km,times=24)); lr<-survdiff(Surv(meses,evento)~invasion_f,data=b); print(lr)
cox<-coxph(Surv(meses,evento)~invasion_f+edad+tam_mm,data=b); print(summary(cox))
co<-coef(summary(cox))["invasion_f1",]; print(c(HR=exp(co["coef"]),IC95_inf=exp(co["coef"]-1.96*co["se(coef)"]),IC95_sup=exp(co["coef"]+1.96*co["se(coef)"]),p=co["Pr(>|z|)"]))
print(cox.zph(cox))

# 7. Regresión lineal y multivariada
cat("\n===== PREGUNTA 7 =====\n")
p$sede<-factor(p$sede,levels=c("A","B"))
lin7a<-lm(alt~sede,data=p); lin7b<-lm(alt~sede+edad,data=p)
print(summary(lin7a)); print(confint(lin7a)); print(summary(lin7b)); print(confint(lin7b))
man<-manova(cbind(alt,ast)~edad+sede,data=p); print(summary(man,test="Pillai"))

# 8. PCA y k-means
cat("\n===== PREGUNTA 8 =====\n")
vars<-p[,c("alt","ast","ggt","tg","hdl")]
if(anyNA(vars)) stop("Hay valores faltantes en marcadores; revisar tabla de perfiles")
z<-scale(vars); pca<-prcomp(z,center=FALSE,scale.=FALSE)
print(summary(pca)); set.seed(2026); km<-kmeans(z,centers=3,nstart=50,iter.max=100); print(km$size)
png("resultados/Examen_Andrea_Anjeli_Mendez_grafica_8c_pca_kmeans.png",1600,1200,res=200)
cols<-c("#1f4e78","#c0392b","#2e7d32"); plot(pca$x[,1],pca$x[,2],col=cols[km$cluster],pch=19,xlab="CP1",ylab="CP2",main="PCA de marcadores con k-means (k=3)"); legend("topright",paste("Grupo",1:3),col=cols,pch=19,bty="n"); dev.off()
med_cluster<-aggregate(vars,by=list(grupo=km$cluster),mean); print(med_cluster)

# 9. Imputación múltiple de IMC
cat("\n===== PREGUNTA 9 =====\n")
d9<-p[,c("imc","alt","edad","sede")]
cat("IMC faltantes n =",sum(is.na(d9$imc)),"; porcentaje =",100*mean(is.na(d9$imc)),"%\n")
cc<-lm(alt~imc+edad+sede,data=d9); print(nobs(cc)); print(coef(summary(cc))["imc",]); print(confint(cc)["imc",])
init<-mice(d9,maxit=0,printFlag=FALSE); meth<-init$method; meth[]<-""; meth["imc"]<-"pmm"
pred<-init$predictorMatrix; pred[,] <- 0; pred["imc",c("alt","edad","sede")]<-1
imp<-mice(d9,m=20,maxit=10,method=meth,predictorMatrix=pred,seed=2026,printFlag=FALSE)
mi<-with(imp,lm(alt~imc+edad+sede)); pooled<-pool(mi); print(summary(pooled,conf.int=TRUE))

# 10. Evidencia reproducible
writeLines(capture.output(sessionInfo()),"resultados/sesion.txt")
sink()
cat("Análisis terminado. Revise resultados/salida_analisis.txt, las figuras y resultados/sesion.txt.\n")
