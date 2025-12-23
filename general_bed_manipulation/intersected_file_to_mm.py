import os
import sys
import gzip
import argparse
import subprocess
from multiprocessing import Pool








def generate_matrix(lf_mtx_file, prefixName):
    mtx_file = prefixName + '.mtx.mm'
    regions_file = prefixName + '.peaks'
    barcodes_file = prefixName + '.barcodes'
    tmp_R = prefixName + '.tmp.R'
    with open(tmp_R, 'w') as tR:
        print('''library(Matrix)''', file=tR)
        print('''library(methods)''', file=tR)      
        print('''data <- read.table('{}', sep='\\t', header=FALSE)'''.format(lf_mtx_file), file=tR)
        print('''sparse.data <- with(data, sparseMatrix(i=as.numeric(as.character(V1)), j=as.numeric(as.character(V2)), x=as.numeric(as.character(V3)), dimnames=list(levels(V1), levels(V2))))''', file=tR)
        print('''t <- writeMM(sparse.data, '{}')'''.format(mtx_file), file=tR)
        print('''write.table(data.frame(rownames(sparse.data)), file='{}', col.names=FALSE, row.names=FALSE, quote=FALSE)'''.format(barcodes_file), file=tR)
        print('''write.table(data.frame(colnames(sparse.data)), file='{}', col.names=FALSE, row.names=FALSE, quote=FALSE)'''.format(regions_file), file=tR)
    subprocess.call(['Rscript', tmp_R])
    subprocess.call(['gzip', mtx_file])
    return



def fixInfileCoords (infilename, outfilePrefix):
    outfileName = outfilePrefix + '.colFix.lft_mtx.bed'
#     barcodeDict = {}
#     peakDict = {}
#     barcodeDict = {}
    
    infile = open(infilename)
    outfile = open(outfileName, 'w')
    
    
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            s = line.split()
            # chr9	10642	11608	chr9	10839	11583	pbmc10_AAATGAGAGAAATTCG	2
            #   0     1      2       3        4     5             6                 7
            chr = s[0]
            start = s[1]
            end = s[2]
            barcode = s[6]
            val = s[7]
            chr = chr.replace('chr','')
            newCoord = chr + ':' + start + '-' + end
            outline = newCoord + '\t' + barcode + '\t' + val + '\n'
            outfile.write(outline)
    infile.close()
    outfile.close()
    return outfileName






if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputFile', required=True, type=str, default='stdin', help="input bed file")
    parser.add_argument('-o', '--outputFilePrefix', required=True, type=str, help="output file name prefix")
#     parser.add_argument('-p', '--peakFile', required=True, type=str, help="peak list")
#     parser.add_argument('-b', '--barcodeFile', required=True, type=str, help="barcode list")
    args = parser.parse_args()
#     print('       fixing file columns')
#     lft_mtx_filename =  fixInfileCoords (args.inputFile, args.outputFilePrefix)
    
    
    print('        Make R script and mm file')
    generate_matrix(args.inputFile, args.outputFilePrefix)
    
    print("         Done!!")
    







