library("DESeq2")
library("apeglm")

setwd("directory")

directory <- "directory"
sampleFiles <- c("DMSO_R1.txt","DMSO_R2.txt","DMSO_R3.txt","IAA_R1.txt","IAA_R2.txt","IAA_R3.txt")
sampleCondition <- c("DMSO","DMSO","DMSO","IAA","IAA","IAA")
Name <- c("DMSO_R1","DMSO_R2","DMSO_R3","IAA_R1","IAA_R2","IAA_R3")
sampleTable <- data.frame(sampleName=Name, fileName=sampleFiles, condition=sampleCondition)
ddsHTSeq <- DESeqDataSetFromHTSeqCount(sampleTable=sampleTable, directory=directory, design=~condition)
colData(ddsHTSeq)$condition <- factor(colData(ddsHTSeq)$condition,levels=c("DMSO","IAA"))
dds <- DESeq(ddsHTSeq)
res <- results(dds)
res <- lfcShrink(dds, coef="condition_IAA_vs_DMSO", type="apeglm")
write.csv(as.data.frame(res),file="IAA_vs_DMSO_AllGenes.csv")
