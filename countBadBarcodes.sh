#!/usr/bin/env bash

sampleNum=(1 2 3 4 5 6 8 9 10 12 13 14 15)

echo "######## BAD #######"
for samp in ${sampleNum[@]}; do 
    sampleName="pbmc${samp}_"
	count=$(fgrep  ${sampleName} /nfs/lab/jnewsome/pbmc/filteredCells/pbmc1_15_10x.badBarcodes.doublets.allRounds.dedupe | wc -l)
    echo "pbmc$samp      $count"
done


echo "####### TOTAL ######"
prefix=/nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/cellranger_v2.0/PBMC
suffix=/outs/filtered_peak_bc_matrix/barcodes.tsv

for samp in ${sampleNum[@]}; do 
    pbmcFile="${prefix}${samp}${suffix}"
	sizeA=$(wc -l ${pbmcFile})
    sizearray=($sizeA)
    actualCount=${sizearray[0]}
    echo "pbmc$samp      $actualCount"
done




echo "######## GOOD #######"
for samp in ${sampleNum[@]}; do 
    sampleName="pbmc${samp}_"
	count=$(fgrep  ${sampleName} /nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/cluster_analysis/pbmc1-15.clustering.FinalGood.Barcodes.txt | wc -l)
    echo "pbmc$samp      $count"
done



