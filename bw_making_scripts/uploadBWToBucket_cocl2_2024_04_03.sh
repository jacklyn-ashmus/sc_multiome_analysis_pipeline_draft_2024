#!/usr/bin/env bash

fileInPrefix=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/bw/bw/
fileInSuffix=.bw

fileOutPrefix=s3://gaulton-lab-ucsc/Jackie/cocl2_bw_union_peaks/
fileOutSuffix=.scale_1e6.bw


cells=(CoCl2__alpha CoCl2__alpha_1 CoCl2__alpha_2 CoCl2__alpha_3 CoCl2__alpha_4 CoCl2__stellate CoCl2__beta CoCl2__beta_1 CoCl2__beta_2 CoCl2__ductal CoCl2__delta CoCl2__acinar CoCl2__immune CoCl2__gamma CoCl2__endothelial CoCl2__schwann CoCl2__activated_stellate CoCl2__unk_stellate CoCl2__quiescent_stellate CoCl2__monocyte CoCl2__mast Unt__alpha Unt__alpha_1 Unt__alpha_2 Unt__alpha_3 Unt__alpha_4 Unt__stellate Unt__beta Unt__beta_1 Unt__beta_2 Unt__ductal Unt__delta Unt__acinar Unt__immune Unt__gamma Unt__endothelial Unt__schwann Unt__activated_stellate Unt__unk_stellate Unt__quiescent_stellate Unt__monocyte Unt__mast alpha alpha_1 alpha_2 alpha_3 alpha_4 stellate beta beta_1 beta_2 ductal delta acinar immune gamma endothelial schwann activated_stellate unk_stellate quiescent_stellate monocyte mast)


for cell in ${cells[@]}; do 

fileIn="${fileInPrefix}${cell}${fileInSuffix}"
fileOut="${fileOutPrefix}${cell}${fileOutSuffix}"

aws s3 cp ${fileIn} ${fileOut}


done

exit 0