paquetes <- c("MASS", "survival", "mice")
faltan <- paquetes[!vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)]
if (length(faltan)) {
  install.packages(faltan, repos = "https://cloud.r-project.org")
}
no_disponibles <- paquetes[!vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)]
if (length(no_disponibles)) stop("No se pudieron instalar: ", paste(no_disponibles, collapse = ", "))
cat("Paquetes disponibles:\n")
for (p in paquetes) cat(p, as.character(packageVersion(p)), "\n")
