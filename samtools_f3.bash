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
for i in $(ls *.bam)

do
name=${i%.bam}
samtools view -b -@ 4 -f 3 -o $name.f3.bam $name.bam
samtools index $name.f3.bam
done

