#!/usr/bin/env bash

for cell in ${cells[@]}; do 
	((i=i%N)); ((i++==0)) && wait

	(
    tagalignFile="${tagalignFilePrefix}${cell}${tagalignFileSuffix}"
    fileSizeFile="${fileSizeFilePrefix}${cell}${fileSizeFileSuffix}"
    sortedTagalignFile="${tagalignFilePrefix}${cell}${tagalignSortedFileSuffix}"
    bdgFile="${bdgFilePrefix}${cell}${bdgFileSuffix}"
    bdgSortedFile="${bdgFilePrefix}${cell}${bdgSortedFileSuffix}"
    bwFile="${bwFilePrefix}${cell}${bwFileSuffix}"
    
    size=$(cat "$fileSizeFile")  
    SCALE_FACTOR=1e6/${size}
    dt=$(date '+%d/%m/%Y %H:%M:%S');
    echo "${cell} total reads = ${size}      $dt"
    echo "${cell} scale factor = ${SCALE_FACTOR}      $dt"
    # 2.5 sort tagalign file
    echo "${cell} sorting tagalign"
    sort -k1,1 -k2,2n ${tagalignFile} > ${sortedTagalignFile}
    
    
    # 3. make bdg file
    dt=$(date '+%d/%m/%Y %H:%M:%S');
    echo "${cell} calling bedtools genomecov     $dt"
    bedtools genomecov -i ${sortedTagalignFile} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${bdgFile}
    
    
    # 4. sort bdg file
    dt=$(date '+%d/%m/%Y %H:%M:%S');
    echo "$cell sorting bdg file    $dt"
    sort -k1,1 -k2,2n ${bdgFile} > ${bdgSortedFile}
    
    # 5. make bigwig
    dt=$(date '+%d/%m/%Y %H:%M:%S');
    echo "${cell} making bigwig   $dt"
    bedGraphToBigWig ${bdgSortedFile} ${GSIZE_FILE} ${bwFile}
    
    dt=$(date '+%d/%m/%Y %H:%M:%S');
    
    echo "done making bw for ${cell}      $dt"
    
    


    
    ) &

done



