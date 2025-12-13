#!/bin/bash
#
#SBATCH --job-name=samtools-f3_mt477
#SBATCH --cpus-per-task=8
#SBATCH --mem=4G
#SBATCH --time=23:59:59
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

#module load
module load samtools

#Subsampling bam files to equalise the number of properly mapped reads 

samtools view -b -s 42.XXXX -@ 8 -o DMSO_R1.sub.bam DMSO_R1.f3.bam
samtools view -b -s 42.XXXX -@ 8 -o DMSO_R2.sub.bam DMSO_R2.f3.bam

samtools index DMSO_R1.sub.bam
samtools index DMSO_R2.sub.bam
