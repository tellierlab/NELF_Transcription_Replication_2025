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

#Removing reads mapping to ENCODE blacklisted regions
for i in $(ls *.dedup.bam)

do
name=${i%.dedup.bam}
bedtools intersect -a $name.dedup.bam -b hg38_blacklist.bed -v > $name.dedup_bl.bam
samtools index $name.dedup_bl.bam

done

