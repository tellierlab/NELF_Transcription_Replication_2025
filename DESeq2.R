library("DESeq2")
library("apeglm")

setwd("C:/Users/mt477/Dropbox/Sylvain_7SK_Neurons/Oriana/RNAseq_Organoids/")

directory <- "C:/Users/mt477/Dropbox/Sylvain_7SK_Neurons/Oriana/RNAseq_Organoids/"
sampleFiles <- c("KO2_D5_R1.txt","KO2_D5_R2.txt","KO2_D5_R3.txt","KO2_D8_R1.txt","KO2_D8_R2.txt","KO2_D8_R3.txt")
sampleCondition <- c("WT","WT","WT","KO","KO","KO")
Name <- c("KO2_D5_R1","KO2_D5_R2","KO2_D5_R3","KO2_D8_R1","KO2_D8_R2","KO2_D8_R3")
sampleTable <- data.frame(sampleName=Name, fileName=sampleFiles, condition=sampleCondition)
ddsHTSeq <- DESeqDataSetFromHTSeqCount(sampleTable=sampleTable, directory=directory, design=~condition)
colData(ddsHTSeq)$condition <- factor(colData(ddsHTSeq)$condition,levels=c("WT","KO"))
dds <- DESeq(ddsHTSeq)
res <- results(dds)
res <- lfcShrink(dds, coef="condition_KO_vs_WT", type="apeglm")
write.csv(as.data.frame(res),file="KO2_D8_vs_D5_AllGenes.csv")

write.csv(as.data.frame(counts(dds, normalized=TRUE)),file="KO_vs_WT_5Reps_AllGenes_NormCounts.csv")

plotMA(res, ylim=c(-2,2))

