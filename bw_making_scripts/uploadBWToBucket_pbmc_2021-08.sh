#!/usr/bin/env bash

fileInPrefix=/nfs/lab/jnewsome/pbmc/bw/pbmc1_15.
fileInSuffix=.scale_1e6.bw

fileOutPrefix=s3://gaulton-lab-ucsc/Jackie/pbmc2021-08_cpm_broad/pbmc1_15.
fileOutSuffix=.scale_1e6.bw


# cells=(act_cd4_t   adaptive_NK   cDC   _cluster2   _cluster3   _cluster9   _clusters2,3   _clusters2,3,9   cyto_cd8_t   cyto_nk   mem_b   mem_cd8_t   mkc   naive_b   naive_cd4_t   naive_cd8_t   ncMono   pDC   plasma   tReg  )

cells=(iMono cMono )
c
for cell in ${cells[@]}; do 

fileIn="${fileInPrefix}${cell}${fileInSuffix}"
fileOut="${fileOutPrefix}${cell}${fileOutSuffix}"

aws s3 cp ${fileIn} ${fileOut}


done

fileInPrefix=/nfs/lab/jnewsome/pbmc/bw_rpkm/pbmc1_15.
fileInSuffix=.scale_1e9.bw

fileOutPrefix=s3://gaulton-lab-ucsc/Jackie/pbmc2021-08_rpkm/pbmc1_15.
fileOutSuffix=.scale_1e9.bw

for cell in ${cells[@]}; do 

fileIn="${fileInPrefix}${cell}${fileInSuffix}"
fileOut="${fileOutPrefix}${cell}${fileOutSuffix}"

aws s3 cp ${fileIn} ${fileOut}


done
