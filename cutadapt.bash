#!/bin/bash
#
#SBATCH --job-name=cutadapt_mt477
#SBATCH --cpus-per-task=16
#SBATCH --mem=4G
#SBATCH --time=23:59:00
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

#module load
source /home/m/mt477/miniconda3/bin/activate cutadaptenv

#Directory
Input_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/
Output_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/

#Removing adapters from fastq.gz files
for file in ./*_1.fastq.gz

do

base=$(basename $file "_1.fastq.gz")

cutadapt -m 10 \
	 -q 15,10 \
	 -j 16 \
	 -A AGATCGGAAGAGCACACGTCTGAACTCCAGTCA  \
	 -a AGATCGGAAGAGCGTCGTGTAGGGAAAGAGTGT  \
	 -o ${base}_1.trimmed.fastq.gz -p ${base}_2.trimmed.fastq.gz \
	    ${base}_1.fastq.gz ${base}_2.fastq.gz

done

conda deactivate
