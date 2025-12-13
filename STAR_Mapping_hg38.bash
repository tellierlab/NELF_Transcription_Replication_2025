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

#Mapping reads to the human genome after removing rRNA reads.

mkdir ./mapped_hs

for f1 in *_1.fastq;
do
base=$(basename $f1 "_1.fastq")
outdir=./mapped_hs/${base}
mkdir $outdir

echo "Mapping $f to hg38. Output: $outdir";
echo ".......... start time: $(date)";
STAR    \
--readFilesIn ${base}_1.fastq ${base}_2.fastq  \
--runThreadN 8    \
--genomeDir  /data/nelf_tm/CurrentWork/Genomes/Human/hg38_Indexes   \
--genomeLoad NoSharedMemory \
--outFileNamePrefix  $outdir/ \
--outFilterType BySJout \
--outFilterMultimapNmax 20 \
--alignSJoverhangMin 8 \
--alignSJDBoverhangMin 1 \
--outFilterMismatchNmax 999 \
--outFilterMismatchNoverReadLmax 0.04 \
--alignIntronMin 20 \
--alignIntronMax 1000000 \
--alignMatesGapMax 1000000 \
--quantMode GeneCounts \
--limitBAMsortRAM  20000000000    \
--outSAMtype BAM SortedByCoordinate

# remove temporary files that STAR 'forgets' to remove on the cluster
rm -f -r $outdir/_STAR*

done

# remove temporary files that STAR 'forgets' to remove on the cluster
rm -f -r ./_STAR*
echo ".......... done";
echo ""
