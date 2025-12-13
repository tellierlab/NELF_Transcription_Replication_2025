#!/bin/bash
#
#SBATCH --job-name=samtools-f3_mt477
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=20:00:00
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

#module load
module load samtools

#Removing PCR duplicates from bam files
for i in $(ls *.f3.bam)

do
name=${i%.f3.bam}
samtools sort -n -l 9 -@ 16 -o $name.name.bam $name.f3.bam
samtools fixmate -m $name.name.bam $name.fix.bam
samtools sort -l 9 -@ 16 -o $name.sorted.bam $name.fix.bam
samtools markdup -r $name.sorted.bam $name.dedup.bam 
samtools index $name.dedup.bam
rm $name.name.bam  $name.fix.bam $name.sorted.bam 

done

