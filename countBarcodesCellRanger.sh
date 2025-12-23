#!/usr/bin/env bash
cells=(b cd4_t cd8_t mkc mono nk pDC plasma )

samples=(PBMC1 PBMC2 PBMC3 PBMC4 PBMC5 PBMC6 PBMC8 PBMC9 PBMC10 PBMC12 PBMC13 PBMC14 PBMC15)

dirPrefix=/nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/cellranger_v2.0/
dirSuffix=/outs/filtered_peak_bc_matrix/barcodes.tsv

for sample in ${samples[@]}; do 

fileIn="${dirPrefix}${sample}${dirSuffix}"

sizeA=$(wc -l ${fileIn})
sizearray=($sizeA)
barCount=${sizearray[0]}
echo "${sample} ${barCount}"
done
