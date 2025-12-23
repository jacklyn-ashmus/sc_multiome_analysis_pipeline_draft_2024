#!/usr/bin/env bash
cells=(b cd4_t cd8_t mkc mono nk pDC plasma )

samples=(pbmc1_ pbmc2_ pbmc3_ pbmc4_ pbmc5_ pbmc6_ pbmc8_ pbmc9_ pbmc10_ pbmc12_ pbmc13_ pbmc14_ pbmc15_)

dirPrefix=/nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/cluster_analysis/broad_pops/label_barcodes/pbmc1-15.cluster_labels.BARCODES.broad.
dirSuffix=.2021-08-24.txt





for cell in ${cells[@]}; do 

for sample in ${samples[@]}; do 

fileIn="${dirPrefix}${cell}${dirSuffix}"

sizeA=$(grep ${sample} ${fileIn} | wc -l)

sizearray=($sizeA)
barCount=${sizearray[0]}
echo "${sample}     ${cell}     ${barCount}"





done
done