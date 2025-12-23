#!/usr/bin/env bash

samples=(R217  R221  R226  R234  R238  R247  R277  R290  R296  R317  R325  R327  R343  R353  R362  R364 R207   R218  R223  R228  R237  R246  R275  R284  R292  R316  R319  R326  R332  R349  R354  R363)
prefix=/nfs/lab/projects/multiomic_islet/data/multiomics/cellranger/deep-shallow/
suffix=/outs/atac_possorted_bam.bam

for sample in ${samples[@]}; do 
	bip1="${prefix}${sample}${suffix}"
    echo "$bip1"
done

