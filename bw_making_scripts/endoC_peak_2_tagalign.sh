#!/usr/bin/env bash


PEAK_BED=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/endoC_ATAC/callpeak/CoCl2_and_Unt_peaks.sort.filt.bed

INDIR=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/endoC_ATAC/


OUTDIR=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/endoC_ATAC/tagalign/


CTRL1_BAM="${INDIR}endoc_batch3_ctrl_1.sort.filt.rmdup.bam"
CTRL2_BAM="${INDIR}endoc_batch3_ctrl_2.sort.filt.rmdup.bam"

cocl2_24h_1_BAM="${INDIR}endoc_cocl2_24h_1.sort.filt.rmdup.bam"
cocl2_24h_2_BAM="${INDIR}endoc_cocl2_24h_2.sort.filt.rmdup.bam"
cocl2_24h_3_BAM="${INDIR}endoc_cocl2_24h_3.sort.filt.rmdup.bam"
cocl2_72h_1_BAM="${INDIR}endoc_cocl2_72h_1.sort.filt.rmdup.bam"
cocl2_72h_2_BAM="${INDIR}endoc_cocl2_72h_2.sort.filt.rmdup.bam"
cocl2_72h_3_BAM="${INDIR}endoc_cocl2_72h_3.sort.filt.rmdup.bam"

CTRL1_BED="${INDIR}endoc_batch3_ctrl_1.bam2bed.bed"
CTRL2_BED="${INDIR}endoc_batch3_ctrl_2.bam2bed.bed"
cocl2_24h_1_BED="${INDIR}endoc_cocl2_24h_1.bam2bed.bed"
cocl2_24h_2_BED="${INDIR}endoc_cocl2_24h_2.bam2bed.bed"
cocl2_24h_3_BED="${INDIR}endoc_cocl2_24h_3.bam2bed.bed"
cocl2_72h_1_BED="${INDIR}endoc_cocl2_72h_1.bam2bed.bed"
cocl2_72h_2_BED="${INDIR}endoc_cocl2_72h_2.bam2bed.bed"
cocl2_72h_3_BED="${INDIR}endoc_cocl2_72h_3.bam2bed.bed"

CTRL1_BED2="${OUTDIR}endoc_batch3_ctrl_1.bam2bed.fixCol.bed"
CTRL2_BED2="${OUTDIR}endoc_batch3_ctrl_2.bam2bed.fixCol.bed"
cocl2_24h_1_BED2="${OUTDIR}endoc_cocl2_24h_1.bam2bed.fixCol.bed"
cocl2_24h_2_BED2="${OUTDIR}endoc_cocl2_24h_2.bam2bed.fixCol.bed"
cocl2_24h_3_BED2="${OUTDIR}endoc_cocl2_24h_3.bam2bed.fixCol.bed"
cocl2_72h_1_BED2="${OUTDIR}endoc_cocl2_72h_1.bam2bed.fixCol.bed"
cocl2_72h_2_BED2="${OUTDIR}endoc_cocl2_72h_2.bam2bed.fixCol.bed"
cocl2_72h_3_BED2="${OUTDIR}endoc_cocl2_72h_3.bam2bed.fixCol.bed"





# bedtools bamtobed -i aligned_reads.bam > reads.bed


# echo "bam2bed CTRL1"
# bedtools bamtobed -i ${CTRL1_BAM} > ${CTRL1_BED}
# echo "bam2bed CTRL2"
# bedtools bamtobed -i ${CTRL2_BAM} > ${CTRL2_BED}

# echo "bam2bed cocl2_24h_1"
# bedtools bamtobed -i ${cocl2_24h_1_BAM} > ${cocl2_24h_1_BED}

# echo "bam2bed cocl2_24h_2"
# bedtools bamtobed -i ${cocl2_24h_2_BAM} > ${cocl2_24h_2_BED}

# echo "bam2bed cocl2_24h_3"
# bedtools bamtobed -i ${cocl2_24h_3_BAM} > ${cocl2_24h_3_BED}

# echo "bam2bed cocl2_72h_1"
# bedtools bamtobed -i ${cocl2_72h_1_BAM} > ${cocl2_72h_1_BED}

# echo "bam2bed cocl2_72h_2"
# bedtools bamtobed -i ${cocl2_72h_2_BAM} > ${cocl2_72h_2_BED}

# echo "bam2bed cocl2_72h_3"
# bedtools bamtobed -i ${cocl2_72h_3_BAM} > ${cocl2_72h_3_BED}




# chrom  start  end  name  score  strand
# chr1    10001   10102   A00953:700:HVVTHDSX5:2:1215:3531:22451/1        30     -
#   1      2        3              4                                      5      6
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_1", $5, $6}' ${CTRL1_BED} > ${CTRL1_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${CTRL2_BED} > ${CTRL2_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${cocl2_24h_1_BED} > ${cocl2_24h_1_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${cocl2_24h_2_BED} > ${cocl2_24h_2_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${cocl2_24h_3_BED} > ${cocl2_24h_3_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${cocl2_72h_1_BED} > ${cocl2_72h_1_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${cocl2_72h_2_BED} > ${cocl2_72h_2_BED2}

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, "endoc_batch3_ctrl_2", $5, $6}' ${cocl2_72h_3_BED} > ${cocl2_72h_3_BED2}

CTRL1_BED2S="${OUTDIR}endoc_batch3_ctrl_1.bam2bed.fixCol.sort.bed"
CTRL2_BED2S="${OUTDIR}endoc_batch3_ctrl_2.bam2bed.fixCol.sort.bed"
cocl2_24h_1_BED2S="${OUTDIR}endoc_cocl2_24h_1.bam2bed.fixCol.sort.bed"
cocl2_24h_2_BED2S="${OUTDIR}endoc_cocl2_24h_2.bam2bed.fixCol.sort.bed"
cocl2_24h_3_BED2S="${OUTDIR}endoc_cocl2_24h_3.bam2bed.fixCol.sort.bed"
cocl2_72h_1_BED2S="${OUTDIR}endoc_cocl2_72h_1.bam2bed.fixCol.sort.bed"
cocl2_72h_2_BED2S="${OUTDIR}endoc_cocl2_72h_2.bam2bed.fixCol.sort.bed"
cocl2_72h_3_BED2S="${OUTDIR}endoc_cocl2_72h_3.bam2bed.fixCol.sort.bed"




# sort -k1,1 -k2,2n ${CTRL1_BED2} > ${CTRL1_BED2S}
# sort -k1,1 -k2,2n ${CTRL2_BED2} > ${CTRL2_BED2S}
# sort -k1,1 -k2,2n ${cocl2_24h_1_BED2} > ${cocl2_24h_1_BED2S}
# sort -k1,1 -k2,2n ${cocl2_24h_2_BED2} > ${cocl2_24h_2_BED2S}
# sort -k1,1 -k2,2n ${cocl2_24h_3_BED2} > ${cocl2_24h_3_BED2S}
# sort -k1,1 -k2,2n ${cocl2_72h_1_BED2} > ${cocl2_72h_1_BED2S}
# sort -k1,1 -k2,2n ${cocl2_72h_2_BED2} > ${cocl2_72h_2_BED2S}
# sort -k1,1 -k2,2n ${cocl2_72h_3_BED2} > ${cocl2_72h_3_BED2S}



CTRL1_BED2I="${OUTDIR}endoc_batch3_ctrl_1.intersect_peaks.bed"
CTRL2_BED2I="${OUTDIR}endoc_batch3_ctrl_2.intersect_peaks.bed"
cocl2_24h_1_BED2I="${OUTDIR}endoc_cocl2_24h_1.intersect_peaks.bed"
cocl2_24h_2_BED2I="${OUTDIR}endoc_cocl2_24h_2.intersect_peaks.bed"
cocl2_24h_3_BED2I="${OUTDIR}endoc_cocl2_24h_3.intersect_peaks.bed"
cocl2_72h_1_BED2I="${OUTDIR}endoc_cocl2_72h_1.intersect_peaks.bed"
cocl2_72h_2_BED2I="${OUTDIR}endoc_cocl2_72h_2.intersect_peaks.bed"
cocl2_72h_3_BED2I="${OUTDIR}endoc_cocl2_72h_3.intersect_peaks.bed"


# bedtools intersect -a ${PEAK_BED} -b ${CTRL1_BED2S} -wa -wb > ${CTRL1_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${CTRL2_BED2S} -wa -wb > ${CTRL2_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${cocl2_24h_1_BED2S} -wa -wb > ${cocl2_24h_1_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${cocl2_24h_2_BED2S} -wa -wb > ${cocl2_24h_2_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${cocl2_24h_3_BED2S} -wa -wb > ${cocl2_24h_3_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${cocl2_72h_1_BED2S} -wa -wb > ${cocl2_72h_1_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${cocl2_72h_2_BED2S} -wa -wb > ${cocl2_72h_2_BED2I}
# bedtools intersect -a ${PEAK_BED} -b ${cocl2_72h_3_BED2S} -wa -wb > ${cocl2_72h_3_BED2I}

CTRL1_BED2P="${OUTDIR}endoc_batch3_ctrl_1.peaks.tagalign"
CTRL2_BED2P="${OUTDIR}endoc_batch3_ctrl_2.peaks.tagalign"
cocl2_24h_1_BED2P="${OUTDIR}endoc_cocl2_24h_1.peaks.tagalign"
cocl2_24h_2_BED2P="${OUTDIR}endoc_cocl2_24h_2.peaks.tagalign"
cocl2_24h_3_BED2P="${OUTDIR}endoc_cocl2_24h_3.peaks.tagalign"
cocl2_72h_1_BED2P="${OUTDIR}endoc_cocl2_72h_1.peaks.tagalign"
cocl2_72h_2_BED2P="${OUTDIR}endoc_cocl2_72h_2.peaks.tagalign"
cocl2_72h_3_BED2P="${OUTDIR}endoc_cocl2_72h_3.peaks.tagalign"

# chr1    804846  805060  chr1    804829  804930  endoc_batch3_ctrl_1     49      +
#  1        2        3     4         5      6          7                  8       9

# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${CTRL1_BED2I} > ${CTRL1_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${CTRL2_BED2I} > ${CTRL2_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${cocl2_24h_1_BED2I} > ${cocl2_24h_1_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${cocl2_24h_2_BED2I} > ${cocl2_24h_2_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${cocl2_24h_3_BED2I} > ${cocl2_24h_3_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${cocl2_72h_1_BED2I} > ${cocl2_72h_1_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${cocl2_72h_2_BED2I} > ${cocl2_72h_2_BED2P}
# awk 'BEGIN{OFS="\t"} {print $1, $2, $3, $7, $8, $9 }' ${cocl2_72h_3_BED2I} > ${cocl2_72h_3_BED2P}



GSIZE_FILE=/nfs/lab/ref/hg38.chrom.sizes
samples=(endoc_batch3_ctrl_1 endoc_batch3_ctrl_2 endoc_cocl2_24h_1  endoc_cocl2_24h_2  endoc_cocl2_24h_3 endoc_cocl2_72h_1 endoc_cocl2_72h_2 endoc_cocl2_72h_3)

# for samp in ${samples[@]}; do 
# echo "$samp"
# tagalign="${OUTDIR}${samp}.peaks.tagalign"
# fileSizeFile="${OUTDIR}${samp}.peaks.tagalign.size"
# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "$samp    wc -l       $dt"
# sizeA=$(wc -l ${tagalign})
# sizearray=($sizeA)
# size=${sizearray[0]}

# echo ${size} > ${fileSizeFile}

# SCALE_FACTOR=1e6/${size}
# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "$samp total reads = ${size}      $dt"
# echo "$samp scale factor = ${SCALE_FACTOR}      $dt"

# bdgfile="${OUTDIR}${samp}.scale_1e6.bdg"

# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "$samp calling bedtools genomecov     $dt"
# bedtools genomecov -i ${tagalign} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${bdgfile}


# sortbdgfile="${OUTDIR}${samp}.scale_1e6.sort.bdg"

# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "$samp sorting bdg file    $dt"
# sort -k1,1 -k2,2n ${bdgFile} > ${sortbdgfile}


# bw="${OUTDIR}${samp}.scale_1e6.bw"

# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "${samp} making bigwig   $dt"
# bedGraphToBigWig ${sortbdgfile} ${GSIZE_FILE} ${bw}
# echo "done making bw for ${samp}      $dt"

# done


samples2=(endoc_cocl2_24h_1  endoc_cocl2_24h_2  endoc_cocl2_24h_3 endoc_cocl2_72h_1 endoc_cocl2_72h_2 endoc_cocl2_72h_3)
 
endoc_batch3_ctrl_1.scale_1e6.bdg

for samp in ${samples2[@]}; do 
echo "$samp"
tagalign="${OUTDIR}${samp}.peaks.tagalign"
fileSizeFile="${OUTDIR}${samp}.peaks.tagalign.size"
dt=$(date '+%d/%m/%Y %H:%M:%S');
echo "$samp    wc -l       $dt"
sizeA=$(wc -l ${tagalign})
sizearray=($sizeA)
size=${sizearray[0]}

echo ${size} > ${fileSizeFile}

SCALE_FACTOR=1e6/${size}
dt=$(date '+%d/%m/%Y %H:%M:%S');
echo "$samp total reads = ${size}      $dt"
echo "$samp scale factor = ${SCALE_FACTOR}      $dt"

bdgfile="${OUTDIR}${samp}.scale_1e6.bdg"

dt=$(date '+%d/%m/%Y %H:%M:%S');
echo "$samp calling bedtools genomecov     $dt"
bedtools genomecov -i ${tagalign} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${bdgfile}


# sortbdgfile="${OUTDIR}${samp}.scale_1e6.sort.bdg"

# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "$samp sorting bdg file    $dt"
# sort -k1,1 -k2,2n ${bdgFile} > ${sortbdgfile}


# bw="${OUTDIR}${samp}.scale_1e6.bw"

# dt=$(date '+%d/%m/%Y %H:%M:%S');
# echo "${samp} making bigwig   $dt"
# bedGraphToBigWig ${sortbdgfile} ${GSIZE_FILE} ${bw}
# echo "done making bw for ${samp}      $dt"

done
































echo "done with all!!!"
exit 0