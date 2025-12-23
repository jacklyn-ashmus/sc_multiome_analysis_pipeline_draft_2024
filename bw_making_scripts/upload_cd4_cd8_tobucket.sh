

fileout=s3://gaulton-lab-ucsc/Jackie/pbmc2021-08_cpm/pbmc1_15.cd4_t_AND_cd8_t.bw
filein=/nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/combined_files/pbmc1to15/tagalign/pbmc1-15.cd4_t_AND_cd8_t.bw




aws s3 cp ${fileIn} ${fileOut}


aws s3 cp /nfs/lab/projects/pbmc_snATAC/pipeline/snATAC/combined_files/pbmc1to15/tagalign/pbmc1-15.cd4_t_AND_cd8_t.bw s3://gaulton-lab-ucsc/Jackie/pbmc2021-08_cpm/pbmc1_15.cd4_t_AND_cd8_t.bw



