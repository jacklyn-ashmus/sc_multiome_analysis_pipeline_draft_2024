#!/usr/bin/env bash



bulkList=(pbmc_B-cell pbmc_CD4_T-cell pbmc_CD8_T-cell pbmc_Megakaryocyte pbmc_Monocyte pbmc_NK_cell pbmc_pDC Bulk_B Gamma_delta_T Memory_Tregs pDC Bulk_CD8_T Immature_NK Monocytes  Plasmablasts Bulk_cDC Mature_NK Naive_B Regulatory_T Central_memory_CD8_T Memory_B Naive_CD8_T Th17_precursors Effector_memory_CD8_T Memory_NK Naive_Teffs Th1_precursors Follicular_T_Helper Memory_Teffs Naive_Tregs Th2_precursors)
bulkListSort=(Gamma_delta_T Memory_Tregs pDC Bulk_CD8_T Immature_NK Monocytes  Plasmablasts Bulk_cDC Mature_NK Naive_B Regulatory_T Central_memory_CD8_T Memory_B Naive_CD8_T Th17_precursors Effector_memory_CD8_T Memory_NK Naive_Teffs Th1_precursors Follicular_T_Helper Memory_Teffs Naive_Tregs Th2_precursors)


inDir=/nfs/lab/jnewsome/compare_to_sorted_softlinks/mergedBams2/

inSuffix=.merged.bam


sortDir=/nfs/lab/jnewsome/compare_to_sorted_softlinks/sortedBams/

sortSuffix=.merged.sorted.bam
GSIZE_FILE='/nfs/lab/jnewsome/references/hg19.chrom.sizes'

bedGraphDir=/nfs/lab/jnewsome/compare_to_sorted_softlinks/bdg/
bdgSuffix=.scale_1e6.bdg
bdgSortedSuffix=.scale_1e6.sorted.bdg

linesFileDir=/nfs/lab/jnewsome/compare_to_sorted_softlinks/nReadsFiles/
linesFileSuffix=.readCount.txt
scaleFileSuffix=.scaleFactor.txt

bwDir=/nfs/lab/jnewsome/compare_to_sorted_softlinks/bw2/
bwSuffix=.scale_1e6.bw

# echo "sorting bams"
# N=4
# (
# for cell in  ${bulkList[@]}; do 
#    ((i=i%N)); ((i++==0)) && wait

#    inBam="${inDir}${cell}${inSuffix}"
#    outBam="${sortDir}${cell}${sortSuffix}"
#    cmd="samtools sort ${inBam} > ${outBam}"
#    echo "sorting $cell" & eval "${cmd}" &

# done
# )


# effectorCD8Bam=/nfs/lab/jnewsome/compare_to_sorted_softlinks/mergedBams2/Effector_memory_CD8_T.merged.bam
# sortedEffectorCD8Bam=/nfs/lab/jnewsome/compare_to_sorted_softlinks/sortedBams/Effector_memory_CD8_T.merged.sorted.bam


# echo "sorting effector cd8"
# samtools sort ${effectorCD8Bam} > ${sortedEffectorCD8Bam}

# echo "indexing effector cd8"
# samtools index ${sortedEffectorCD8Bam}


# echo "indexing bams"
# N=4
# (
# for cell in  ${bulkList[@]}; do 
#    ((i=i%N)); ((i++==0)) && wait

#    outBam="${sortDir}${cell}${sortSuffix}"
#    cmd="samtools index ${outBam}"
#    echo "indexing $cell" & eval "${cmd}" &

# done
# )



# effectorCD8ReadFile="${linesFileDir}Effector_memory_CD8_T${linesFileSuffix}"

# echo "counting reads effector cd8"
# samtools index ${sortedEffectorCD8Bam}
# samtools view -c ${sortedEffectorCD8Bam} > ${effectorCD8ReadFile}



# echo "counting reads"

# N=4
# (
# for cell in  ${bulkList[@]}; do 
#    ((i=i%N)); ((i++==0)) && wait

#    outBam="${sortDir}${cell}${sortSuffix}"
#    outReadFile="${linesFileDir}${cell}${linesFileSuffix}"
#    cmd="samtools view -c ${outBam} > ${outReadFile}"
#    echo "counting $cell" & eval "${cmd}" &

# done
# )


# echo "Getting scale factor"
# N=4
# (
# for cell in  ${bulkList[@]}; do 
#    ((i=i%N)); ((i++==0)) && wait

#    outBam="${sortDir}${cell}${sortSuffix}"
#    outReadFile="${linesFileDir}${cell}${linesFileSuffix}"
#    outScaleFactor="${linesFileDir}${cell}${scaleFileSuffix}"
#    READS=$(cat "$outReadFile")
#    SCALE_FACTOR=`awk -v nreads=${READS} 'BEGIN {printf("%.20f", 1e6/nreads)}'`
#    cmd="echo ${SCALE_FACTOR} > ${outScaleFactor}"
#    echo "scaling $cell  reads = ${READS}  scale = ${SCALE_FACTOR}" & eval "${cmd}" &

# done
# )

# N=4
# echo "making bdg"

# (
# for cell in  ${bulkList[@]}; do 
#    ((i=i%N)); ((i++==0)) && wait

#    outBam="${sortDir}${cell}${sortSuffix}"
#    outReadFile="${linesFileDir}${cell}${linesFileSuffix}"
#    outScaleFactor="${linesFileDir}${cell}${scaleFileSuffix}"
#    bdg="${bedGraphDir}${cell}${bdgSuffix}"
#    SCALE_FACTOR=$(cat "$outScaleFactor")
#    cmd="bedtools genomecov -ibam ${outBam} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${bdg}"
#    echo "making bdg $cell   scale =  ${SCALE_FACTOR}" & eval "${cmd}" &

# done
# )


N=8
# (
# for cell in  ${bulkList[@]}; do 
#    ((i=i%N)); ((i++==0)) && wait
#    bdg="${bedGraphDir}${cell}${bdgSuffix}"
#    bdgSort="${bedGraphDir}${cell}${bdgSortedSuffix}"
#    cmd="sort -k1,1 -k2,2n ${bdg} > ${bdgSort}"
#    echo "sort bdg $cell" & eval "${cmd}" &
# done
# )


(
for cell in  ${bulkList[@]}; do 
   ((i=i%N)); ((i++==0)) && wait
   outReadFile="${linesFileDir}${cell}${linesFileSuffix}"
   outScaleFactor="${linesFileDir}${cell}${scaleFileSuffix}"
   bdg="${bedGraphDir}${cell}${bdgSuffix}"
   bdgSort="${bedGraphDir}${cell}${bdgSortedSuffix}"
   bw="${bwDir}${cell}${bwSuffix}"
   SCALE_FACTOR=$(cat "$outScaleFactor")
   cmd="bedGraphToBigWig ${bdgSort} ${GSIZE_FILE} ${bw}"
   echo "making bw $cell" & eval "${cmd}" &
done
)

echo "Done!"

