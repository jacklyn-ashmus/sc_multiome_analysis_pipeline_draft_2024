#!/usr/bin/env bash


tagalign=/nfs/lab/jnewsome/pbmc/splitTagalign2021/pbmc1-15.t.filt.rmdup.2021-08-08.sort.tagAlign
fileSizeFile=/nfs/lab/jnewsome/pbmc/pbmc1-15.t.tagAlign.filesize
GSIZE_FILE=/nfs/lab/jnewsome/references/hg19.chrom.sizes
bdgFile=/nfs/lab/jnewsome/pbmc/pbmc1-15.t.scale_1e6.bdg
sortbdgfile=/nfs/lab/jnewsome/pbmc/pbmc1-15.t.scale_1e6.sort.bdg
bw=/nfs/lab/jnewsome/pbmc/pbmc1-15.t.scale_1e6.bw
cell=t
dt=$(date '+%d/%m/%Y %H:%M:%S');
echo "working on    ${cell}       $dt"

# 2 . count reads
dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "${cell} wc -l       $dt"
# sizeA=$(wc -l ${tagalign})
# sizearray=($sizeA)
# size=${sizearray[0]}


# echo ${size} > ${fileSizeFile}
    
# SCALE_FACTOR=1e6/${size}
# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "${cell} total reads = ${size}      $dt"
# echo "${cell} scale factor = ${SCALE_FACTOR}      $dt"
# # 2.5 sort tagalign file
# echo "${cell} sorting tagalign"
# # sort -k1,1 -k2,2n ${tagalignFile} > ${sortedTagalignFile}


# # 3. make bdg file
# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "${cell} calling bedtools genomecov     $dt"
# bedtools genomecov -i ${tagalign} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${bdgFile}


# 4. sort bdg file
dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "$cell sorting bdg file    $dt"
# sort -k1,1 -k2,2n ${bdgFile} > ${sortbdgfile}

# 5. make bigwig
dt=$(date '+%d/%m/%Y %H:%M:%S');
echo "${cell} making bigwig   $dt"
bedGraphToBigWig ${sortbdgfile} ${GSIZE_FILE} ${bw}

dt=$(date '+%d/%m/%Y %H:%M:%S');

echo "done making bw for ${cell}      $dt"

    
