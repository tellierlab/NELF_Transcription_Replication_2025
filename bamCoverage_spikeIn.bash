#!/bin/bash
#
#SBATCH --job-name=deeptools_mt477
#SBATCH --cpus-per-task=16
#SBATCH --mem=8G
#SBATCH --time=23:59:59
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err

source /home/m/mt477/miniconda3/bin/activate deeptoolsenv

bamCoverage -b DMSO_R1.hs.f3.bam -o DMSO_R1.p.bw -bs 10 -p max --filterRNAstrand forward --scaleFactor X.XXX
bamCoverage -b DMSO_R1.hs.f3.bam -o DMSO_R1.m.bw -bs 10 -p max --filterRNAstrand reverse --scaleFactor X.XXX

conda deactivate

