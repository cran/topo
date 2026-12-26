## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  fig.width = 8,
  fig.height = 6,
  out.width = "100%"
)

## ----setup, message=FALSE, warning=FALSE--------------------------------------
library(topo)

## ----distances----------------------------------------------------------------
# Locate the synthetic FASTA alignment bundled with the package
fasta_path <- system.file("extdata", "test.fasta", package = "topo")

# Calculate Jaccard distance based purely on gap topology
gap_matrix <- topodist(fasta_path, metric = "gaps")

## ----clustering---------------------------------------------------------------
# Set a seed for reproducible tie handling, then extract cluster mappings
set.seed(12345)
clusters <- topoclust(
  fasta_path,
  metric = "gaps",
  deepSplit = 2,
  minClusterSize = 2
)

# View the first few sequence assignments
head(clusters)

## ----plot, fig.align='center', fig.width=10, fig.height=6---------------------
# Set a seed for reproducible bootstrap support values
set.seed(12345)

p <- topoplot(
  fasta_path = fasta_path,
  metric = "gaps",
  bootstrap = 100,
  boot_threshold = 70,
  highlight_regions = list(1:100, 150:180),
  highlight_colors = c("#cd5cd8", "#42b9f5")
)

p

