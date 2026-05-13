
library(Seurat)

WT <- Read10X_h5("GSM3477499_WT_ScRNAseq_filtered_gene_bc_matrices.h5")
KO <- Read10X_h5("GSM3477500_Hnf4alphagammaDKO_ScRNAseq_filtered_gene_bc_matrices.h5")

gKO <- c("Hnf4a", "Hnf4g")

WT <- scTenifoldKnk:::scQC(WT, mtThreshold = 1)
KO <- scTenifoldKnk:::scQC(KO, mtThreshold = 1)

WT <- WT[Matrix::rowMeans(WT != 0) > 0.05, ]
WT <- WT[!grepl('^Rp[[:digit:]]+|^Rpl|^Rps|^Mt-', rownames(WT), ignore.case = TRUE), ]

KO <- KO[rownames(WT), ]

saveRDS(WT, file = "WT.Rds")
saveRDS(KO, file = "KO.Rds")

