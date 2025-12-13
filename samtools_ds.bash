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
#source /home/m/mt477/miniconda3/bin/activate cutadaptenv

#Directory
#Input_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/
#Output_Directory=/scratch/nelf_tm/mt477/Agnese_DRIPseq/

#Removing adapters from fastq.gz files
#for i in $(ls *.f3.bam)

#do
#name=${i%.f3.bam}
samtools view -b -s 42.9610 -@ 8 -o HCT116_DMSO_4h_R1.ss.bam HCT116_DMSO_4h_R1.hs.f3.bam
samtools view -b -s 42.5176 -@ 8 -o HCT116_DMSO_4h_R2.ss.bam HCT116_DMSO_4h_R2.hs.f3.bam
samtools view -b -s 42.9632 -@ 8 -o HCT116_DMSO_24h.ss.bam HCT116_DMSO_24h.hs.f3.bam
#samtools view -b -s 42.0870 -@ 8 -o Input_dTAG_R1.24M.bam Input_dTAG_R1.dedup_bl.bam
#samtools view -b -s 42.9927 -@ 8 -o CDK9_NEG_R1.88M.bam CDK9_NEG_R1.dedup_bl.bam
#samtools view -b -s 42.7569 -@ 8 -o CDK9_dTAG_R1.88M.bam CDK9_dTAG_R1.dedup_bl.bam
#samtools view -b -s 42.9713 -@ 8 -o NELF_NEG_R1.24M.bam NELF_NEG_R1.dedup_bl.bam
#samtools view -b -s 42.8383 -@ 8 -o NELF_dTAG_R1.24M.bam NELF_dTAG_R1.dedup_bl.bam

#samtools fixmate -m $name.name.bam $name.fix.bam
#samtools sort -l 9 -@ 16 -o $name.sorted.bam $name.fix.bam
#samtools markdup -r $name.sorted.bam $name.dedup.bam 

samtools index HCT116_DMSO_4h_R1.ss.bam
samtools index HCT116_DMSO_4h_R2.ss.bam
samtools index HCT116_DMSO_24h.ss.bam
#samtools index Input_dTAG_R1.24M.bam
#samtools index CDK9_NEG_R1.88M.bam
#samtools index CDK9_dTAG_R1.88M.bam
#samtools index NELF_NEG_R1.24M.bam
#samtools index NELF_dTAG_R1.24M.bam
#rm $name.name.bam  $name.fix.bam $name.sorted.bam 

#done

