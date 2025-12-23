#!/usr/bin/env bash

TAGALIGN_DIR_T_CT=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/peak_calls/softlinks/tagalign/treatment_celltype/
TAGLALIGN_DIR_CT=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/peak_calls/softlinks/tagalign/celltype/
GSIZE_FILE=/nfs/lab/ref/hg38.chrom.sizes

treatments_celltypes=(CoCl2__acinar CoCl2__activated_stellate CoCl2__alpha CoCl2__alpha_1 CoCl2__alpha_2 CoCl2__alpha_3 CoCl2__alpha_4 CoCl2__beta CoCl2__beta_1 CoCl2__beta_2 CoCl2__delta CoCl2__ductal CoCl2__endothelial CoCl2__gamma CoCl2__immune CoCl2__mast CoCl2__monocyte CoCl2__quiescent_stellate CoCl2__schwann CoCl2__stellate CoCl2__unk_stellate Unt__acinar Unt__activated_stellate Unt__alpha Unt__alpha_1 Unt__alpha_2 Unt__alpha_3 Unt__alpha_4 Unt__beta Unt__beta_1 Unt__beta_2 Unt__delta Unt__ductal Unt__endothelial Unt__gamma Unt__immune Unt__mast Unt__monocyte Unt__quiescent_stellate Unt__schwann Unt__stellate Unt__unk_stellate)

celltypes=(acinar activated_stellate alpha alpha_1 alpha_2 alpha_3 alpha_4 beta beta_1 beta_2 delta ductal endothelial gamma immune mast monocyte quiescent_stellate schwann stellate unk_stellate)

OUTDIR=/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/bw/

filesizefilesuffix=.tagalign_read_count.txt

############### COUNT READS ###########################
N=6   # <- number of cpus you want to use at once
# for cell in ${treatments_celltypes[@]}; do 
# 	((i=i%N)); ((i++==0)) && wait
#     (
#         dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
#         echo "start counting reads    ${cell}       $dt"
#         # All of your commands, variables, etc for each thread go here:
#         tagalign="${TAGALIGN_DIR_T_CT}${cell}.tagalign"
#         file_size="${OUTDIR}${cell}${filesizefilesuffix}"
#         sizeA=$(wc -l ${tagalign})
#         sizearray=($sizeA)
#         size=${sizearray[0]}
#         echo ${size} > ${file_size}
#         # stupid print statement to let you know an iteration in loop is ending:
#         dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
#         echo "end counting reads   ${cell}       $dt"
#     ) &
# done

# for cell in ${celltypes[@]}; do 
# 	((i=i%N)); ((i++==0)) && wait
#     (
#         dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
#         echo "start counting reads    ${cell}       $dt"
#         # All of your commands, variables, etc for each thread go here:
#         tagalign="${TAGLALIGN_DIR_CT}${cell}.tagalign"
#         file_size="${OUTDIR}${cell}${filesizefilesuffix}"
#         sizeA=$(wc -l ${tagalign})
#         sizearray=($sizeA)
#         size=${sizearray[0]}
#         echo ${size} > ${file_size}
#         # stupid print statement to let you know an iteration in loop is ending:
#         dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
#         echo "end counting reads   ${cell}       $dt"
#     ) &
# done





# ############## Get BDG file ###########################
for cell in ${treatments_celltypes[@]}; do 
	((i=i%N)); ((i++==0)) && wait
    (
        dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
        echo "start making bdg    ${cell}       $dt"
        # All of your commands, variables, etc for each thread go here:
        tagalign="${TAGALIGN_DIR_T_CT}${cell}.tagalign"
        file_size="/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/bw/tagalign_read_count/${cell}${filesizefilesuffix}"
        outfile_bdg="${OUTDIR}${cell}.bdg"
        read -r size < "$file_size"
        # integer_size=$((size)) # do not do this. this doesnt work
        SCALE_FACTOR=$(awk "BEGIN {printf \"%.2f\", 1000000 / ${size}}")
        dt=$(date '+%d/%m/%Y %H:%M:%S');  
        echo "${cell} total reads = ${size}      $dt"
        echo "${cell} scale factor = ${SCALE_FACTOR}      $dt"
        bedtools genomecov -i ${tagalign} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${outfile_bdg}
        # stupid print statement to let you know an iteration in loop is ending:
        dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
        echo "end making bdg   ${cell}       $dt"
    ) &
done

for cell in ${celltypes[@]}; do 
	((i=i%N)); ((i++==0)) && wait
    (
        dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
        echo "start making bdg    ${cell}       $dt"
        # All of your commands, variables, etc for each thread go here:
        tagalign="${TAGLALIGN_DIR_CT}${cell}.tagalign"
        file_size="/nfs/lab/projects/islet_multiomics_stress_CoCl2/pipeline/bw/tagalign_read_count/${cell}${filesizefilesuffix}"
        outfile_bdg="${OUTDIR}${cell}.bdg"
        read -r size < "$file_size"
        integer_size=$((size))
        SCALE_FACTOR=$(awk "BEGIN {printf \"%.2f\", 1000000 / ${size}}")
        dt=$(date '+%d/%m/%Y %H:%M:%S');  
        echo "${cell} total reads = ${size}      $dt"
        echo "${cell} scale factor = ${SCALE_FACTOR}      $dt"
        bedtools genomecov -i ${tagalign} -bg -scale ${SCALE_FACTOR} -g ${GSIZE_FILE} > ${outfile_bdg}
        # stupid print statement to let you know an iteration in loop is ending:
        dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
        echo "end making bdg   ${cell}       $dt"
    ) &
done
############### SORT BDG ###########################
for cell in ${treatments_celltypes[@]}; do 
	((i=i%N)); ((i++==0)) && wait
    (
        dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
        echo "start sorting bdg    ${cell}       $dt"
        # All of your commands, variables, etc for each thread go here:
        file_size="${OUTDIR}${cell}.tagalign_read_count.txt"
        bdgFile="${OUTDIR}${cell}.bdg"
        sortbdgfile="${OUTDIR}${cell}.sort.bdg"
        sort -k1,1 -k2,2n ${bdgFile} > ${sortbdgfile}
        dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
        echo "end sorting bdg   ${cell}       $dt"
    ) &
done

for cell in ${celltypes[@]}; do 
	((i=i%N)); ((i++==0)) && wait
    (
        dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
        echo "start sorting bdg    ${cell}       $dt"
        # All of your commands, variables, etc for each thread go here:
        file_size="${OUTDIR}${cell}.tagalign_read_count.txt"
        bdgFile="${OUTDIR}${cell}.bdg"
        sortbdgfile="${OUTDIR}${cell}.sort.bdg"
        sort -k1,1 -k2,2n ${bdgFile} > ${sortbdgfile}
        dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
        echo "end sorting bdg   ${cell}       $dt"
    ) &
done
# ############### Make BW File ###########################
for cell in ${treatments_celltypes[@]}; do 
	((i=i%N)); ((i++==0)) && wait
    (
        dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
        echo "start bedGraphToBigWig    ${cell}       $dt"
        # All of your commands, variables, etc for each thread go here:
        file_size="${OUTDIR}${cell}.tagalign_read_count.txt"
        sortbdgfile="${OUTDIR}${cell}.sort.bdg"
        bw="${OUTDIR}${cell}.bw"
        bedGraphToBigWig ${sortbdgfile} ${GSIZE_FILE} ${bw}
        dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
        echo "end bedGraphToBigWig   ${cell}       $dt"
    ) &
done

for cell in ${celltypes[@]}; do 
	((i=i%N)); ((i++==0)) && wait
    (
        dt=$(date '+%d/%m/%Y %H:%M:%S');  # <- get current time for start
        echo "start bedGraphToBigWig    ${cell}       $dt"
        # All of your commands, variables, etc for each thread go here:
        file_size="${OUTDIR}${cell}.tagalign_read_count.txt"
        sortbdgfile="${OUTDIR}${cell}.sort.bdg"
        bw="${OUTDIR}${cell}.bw"
        bedGraphToBigWig ${sortbdgfile} ${GSIZE_FILE} ${bw}
        dt=$(date '+%d/%m/%Y %H:%M:%S');     # <- get current time for end
        echo "end bedGraphToBigWig   ${cell}       $dt"
    ) &
done

dt=$(date '+%d/%m/%Y %H:%M:%S');
echo "Done!!!     $dt"
# exit 0