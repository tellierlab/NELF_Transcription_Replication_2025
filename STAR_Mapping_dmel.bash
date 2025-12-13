#!/bin/bash
#
#SBATCH --job-name=STARmapping_mt477
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=23:59:00
#SBATCH --export=NONE
#SBATCH --output=parallel-%j.out
#SBATCH --error=parallel-%j.err


#module load
module load star/2.7.10b

#Directory
Input_Directory=/scratch/nelf_tm/mt477/Genomes/Human

#Generating STAR index for mapping

mkdir ./mapped_dmel

for f1 in *_1.trimmed.fastq.gz;
do
base=$(basename $f1 "_1.trimmed.fastq.gz")
outdir=./mapped_dmel/${base}
mkdir $outdir

echo "Mapping $f to dmel. Output: $outdir";
echo ".......... start time: $(date)";
STAR    \
--readFilesIn ${base}_1.trimmed.fastq.gz ${base}_2.trimmed.fastq.gz  \
--runThreadN 8    \
--genomeDir /data/nelf_tm/CurrentWork/Genomes/Merged_Hs_dmel/hg38_dmel_Indexes/   \
--genomeLoad NoSharedMemory \
--outFileNamePrefix  $outdir/    \
--readFilesCommand gunzip -c -k    \
--outFilterMultimapNmax 1 \
--outFilterScoreMin 10 \
--limitBAMsortRAM  20000000000    \
--outSAMtype BAM SortedByCoordinate

# remove temporary files that STAR 'forgets' to remove on the cluster
rm -f -r $outdir/_STAR*

done

#echo "Unloading genome from memory...";
# REMOVE genome from shared memory
#STAR    \
#--genomeDir  /scratch/nelf_tm/mt477/Genomes/Human/hg38_Indexes  \
#--genomeLoad Remove \
#--outSAMtype None
# remove temporary files that STAR 'forgets' to remove on the cluster
rm -f -r ./_STAR*
echo ".......... done";
echo ""

