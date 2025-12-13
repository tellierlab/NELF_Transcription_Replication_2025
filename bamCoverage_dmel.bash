#!/bin/bash
#
#SBATCH --job-name=deeptools_mt477
#SBATCH --cpus-per-task=16
#SBATCH --mem=8G
#SBATCH --time=23:59:59
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

#module load
#module load samtools
#module load bedtools2
source /home/m/mt477/miniconda3/bin/activate deeptoolsenv

#Directory
#Input_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/
#Output_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/

#Removing adapters from fastq.gz files
#for i in $(ls *.dedup.bam)

#do
#name=${i%.dedup.bam}
#bamCoverage -b HCT116_DMSO_4h_R1.ss.bam -o HCT116_DMSO_4h_R1.dmel.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor 1.000
#bamCoverage -b HCT116_DMSO_4h_R1.ss.bam -o HCT116_DMSO_4h_R1.dmel.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor 1.000 
bamCoverage -b HCT116_FA_4h_R1.hs.f3.bam -o HCT116_FA_4h_R1.dmel2.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor 1.051
bamCoverage -b HCT116_FA_4h_R1.hs.f3.bam -o HCT116_FA_4h_R1.dmel2.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor 1.051

#bamCoverage -b HCT116_DMSO_4h_R2.ss.bam -o HCT116_DMSO_4h_R2.dmel.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor 1.000
#bamCoverage -b HCT116_DMSO_4h_R2.ss.bam -o HCT116_DMSO_4h_R2.dmel.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor 1.000
bamCoverage -b HCT116_FA_4h_R2.hs.f3.bam -o HCT116_FA_4h_R2.dmel2.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor 0.716
bamCoverage -b HCT116_FA_4h_R2.hs.f3.bam -o HCT116_FA_4h_R2.dmel2.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor 0.716

#bamCoverage -b HCT116_DMSO_24h.ss.bam -o HCT116_DMSO_24h.dmel.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor 1.000
#bamCoverage -b HCT116_DMSO_24h.ss.bam -o HCT116_DMSO_24h.dmel.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor 1.000
bamCoverage -b HCT116_FA_24h.hs.f3.bam -o HCT116_FA_24h.dmel2.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor 0.999
bamCoverage -b HCT116_FA_24h.hs.f3.bam -o HCT116_FA_24h.dmel2.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor 0.999

#bamCoverage -b IP_Osi_R2.bl_ss.bam   -o DRIP_Osi_R2.Pdmel.bw   -bs 10 -p max -e --scaleFactor 1.035
#samtools index Input_Ctrl_R2.dedup_bl.bam
conda deactivate
#done

