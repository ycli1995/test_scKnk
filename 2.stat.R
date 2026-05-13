
library(dplyr)
library(eulerr)

res <- readRDS("results.Rds")
time <- data.frame(
  name = names(res),
  run_time = sapply(res, function(r) paste(round(r$run_time, digits = 3), units(r$run_time)))
)
write.table(time, "time.xls", sep = "\t", col.names = TRUE, row.names = FALSE, quote = FALSE)

DR_genes <- lapply(res, function(r) r$diffRegulation %>% filter(p.adj < 0.05) %>% pull("gene"))

colors <- RColorBrewer::brewer.pal(3, "Set2")

pdf("venn.pdf", height = 3, width = 5)
print(plot(venn(DR_genes), quantities = TRUE, legend = list(side = "right"), fills = colors))
dev.off()

inter_genes <- Reduce(intersect, DR_genes)

for (i in names(res)) {
  out <- res[[i]]$diffRegulation %>% filter(gene %in% inter_genes)
  outfile <- paste0(i, "_DR.xls")
  write.table(out, outfile, sep = "\t", col.names = TRUE, row.names = FALSE, quote = FALSE)
}

