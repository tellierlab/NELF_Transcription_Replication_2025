#!/bin/bash
#
#SBATCH --job-name=samtools-f3_mt477
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=23:59:00
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

#module load
module load samtools
module load bedtools2
#source /home/m/mt477/miniconda3/bin/activate cutadaptenv

#Directory
#Input_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/
#Output_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/

#Removing adapters from fastq.gz files
for i in $(ls *.dedup.bam)

do
name=${i%.dedup.bam}
bedtools intersect -a $name.dedup.bam -b hg38_blacklist.bed -v > $name.dedup_bl.bam
samtools index $name.dedup_bl.bam

done

