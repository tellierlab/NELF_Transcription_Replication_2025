#!/bin/bash
#
#SBATCH --job-name=samtools-f3_mt477
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=23:59:59
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

#module load
module load samtools
#source /home/m/mt477/miniconda3/bin/activate cutadaptenv

#Directory
#Input_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/
#Output_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/

#Removing adapters from fastq.gz files
for i in $(ls *.f3.bam)

do
name=${i%.f3.bam}
samtools view -b -@ 4 $name.f3.bam chr1 chr2 chr3 chr4 chr5 chr6 chr7 chr8 chr9 chr10 chr11 chr12 chr13 chr14 chr15 chr16 chr17 chr18 chr19 chr20 chr21 chr22 chrX chrY chrM > $name.hs.f3.bam
samtools view -b -@ 4 $name.f3.bam 3R 3L 2R X 2L 4 Y > $name.dmel.f3.bam
samtools index $name.hs.f3.bam
samtools index $name.dmel.f3.bam
done

