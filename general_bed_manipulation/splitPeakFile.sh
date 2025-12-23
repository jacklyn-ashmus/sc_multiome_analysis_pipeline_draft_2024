#!/usr/bin/env bash


infile=/nfs/lab/projects/pbmc_snATAC/analysis_v2/peaks/pbmc.sorted.merged.bare.bed
outprefix=/nfs/lab/jnewsome/pbmc/split_lf_mtx/pbmc.sorted.merged.bare.chr
outsuffix=.bed

chroms=(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22)


for chr in ${chroms[@]}; do 
echo "$chr"
outfile="${outprefix}${chr}${outsuffix}"
grepThing="chr${chr}	"
zgrep ${grepThing} ${infile} > ${outfile}

done

