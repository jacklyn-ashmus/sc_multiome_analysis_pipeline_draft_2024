#!/usr/bin/env bash

fileInPrefix=/nfs/lab/jnewsome/pbmc/bw_broad/pbmc1_15.
fileInSuffix=.scale_1e6.bw

fileOutPrefix=s3://gaulton-lab-ucsc/Jackie/pbmc2021-08_cpm_broad/pbmc1_15.
fileOutSuffix=.scale_1e6.bw


cells=(b cd4_t cd8_t mkc mono nk pDC plasma )

for cell in ${cells[@]}; do 

fileIn="${fileInPrefix}${cell}${fileInSuffix}"
fileOut="${fileOutPrefix}${cell}${fileOutSuffix}"

aws s3 cp ${fileIn} ${fileOut}


done

# fileInPrefix=/nfs/lab/jnewsome/pbmc/bw_rpkm/pbmc1_15.
# fileInSuffix=.scale_1e9.bw

# fileOutPrefix=s3://gaulton-lab-ucsc/Jackie/pbmc2021-08_rpkm/pbmc1_15.
# fileOutSuffix=.scale_1e9.bw

# for cell in ${cells[@]}; do 

# fileIn="${fileInPrefix}${cell}${fileInSuffix}"
# fileOut="${fileOutPrefix}${cell}${fileOutSuffix}"

# aws s3 cp ${fileIn} ${fileOut}


# done




aws s3 cp /nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/combined_files/pbmc1to15/peak_call/broad_pop/narrowPeak/b_peaks.narrowPeak s3://gaulton-lab-ucsc/Jackie/pbmc2021-11_narrowPeakBeds_pbmc1_15/b_peaks.narrowPeak
aws s3 cp /nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/combined_files/pbmc1to15/peak_call/broad_pop/narrowPeak/b_peaks.narrowPeak s3://gaulton-lab-ucsc/Jackie/pbmc2021-11_narrowPeakBeds_pbmc1_15/b_peaks.narrowPeak



cd4_t_peaks.narrowPeak


aws s3 cp  /nfs/lab/projects/pbmc_snATAC/analysis/peak_calls/merged_bed_files/complete_merged_sorted_peaks.bed s3://gaulton-lab-ucsc/Jackie/pbmc1_12_pld.merged.bare.bed
aws s3 cp  pbmc.sorted.merged.bare.bed =https://s3-us-west-2.amazonaws.com/gaulton-lab-ucsc/Jackie/pbmc1_15.merged.bare.bed

/nfs/lab/jnewsome/pbmc/cicero_v3



aws 




track name="PBMC1_15_mergedPeaks" https://s3-us-west-2.amazonaws.com/gaulton-lab-ucsc/Jackie/pbmc1_15.merged.bare.bed 




track type=bed name="PBMC1_15_mergedPeaks" bigDataUrl=https://s3-us-west-2.amazonaws.com/gaulton-lab-ucsc/Jackie/pbmc1_15.merged.bare.bed 
track type=bed name="PBMC1_12_old_mergedPeaks" bigDataUrl=https://s3-us-west-2.amazonaws.com/gaulton-lab-ucsc/Jackie/pbmc1_12_pld.merged.bare.bed
