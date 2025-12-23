import os
import sys
import gzip
import argparse
import logging
import subprocess
#import pysam
import numpy as np
import pandas as pd
import scipy.sparse
from multiprocessing import Pool


def readNamesFromFile(filename):
    infile1 = open(filename)
    dict1 = {}
    list1 = list()
    for line in infile1:
        line = line.strip()
        if len(line) > 0 and not line.startswith('#'):
            list1.append(line)
            dict1[line] = line
    infile1.close()

    return dict1, list1



def generate_matrix(filePrefix, intersectFileName, barcodes_file, regions_file):
    lf_mtx_file = filePrefix + '.long_fmt_mtx.txt.gz'
    mtx_file = filePrefix + '.mtx'
    
    print("mtx_file = ", mtx_file)
    
    #uniqCountsFile = filePrefix + '.fragments.intersect_5kb.evenLessCol.uniq.bed'
    #uniq = subprocess.Popen(['uniq', '-c', intersectFileName, '>',  uniqCountsFile])
    tmp_R = filePrefix + '.tmp.r'
    
    
    #     lf_mtx = pd.read_table(uniqCountsFile, sep='\t', header=None, names=['region','barcode','count'])
    #     lf_mtx = lf_mtx.loc[lf_mtx['barcode'].isin(barcodesList)]
    # 	lf_mtx.to_csv(lf_mtx_file, sep='\t', header=False, index=False, compression='gzip')
    with open(tmp_R, 'w') as tR:
        print('''library(Matrix)''', file=tR)
        print('''library(methods)''', file=tR)
        print('''data <- read.table('{}', sep='\\t', header=FALSE)'''.format(intersectFileName), file=tR)
        print('''sparse.data <- with(data, sparseMatrix(i=as.numeric(V1), j=as.numeric(V2), x=V3, dimnames=list(levels(V1), levels(V2))))''', file=tR)
        print('''t <- writeMM(sparse.data, '{}')'''.format(mtx_file), file=tR)
        print('''write.table(data.frame(rownames(sparse.data)), file='{}', col.names=FALSE, row.names=FALSE, quote=FALSE)'''.format(barcodes_file), file=tR)
        print('''write.table(data.frame(colnames(sparse.data)), file='{}', col.names=FALSE, row.names=FALSE, quote=FALSE)'''.format(regions_file), file=tR)
    print("run rscript = ", tmp_R)
    subprocess.call(['Rscript', tmp_R])
    print("zip file = ", mtx_file)
    subprocess.call(['gzip', mtx_file])
    #os.remove(windows_file)
    os.remove(tmp_R)
    return



if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputIntersectFile', required=True, type=str, default='stdin', help="input intersect / long format matrix file. Has 3 columns: window position, barcode name, read count. no duplicates allowed.")
    parser.add_argument('-o', '--outputPrefix', required=True, type=str, help="output prefix with directory and sample name ")
    parser.add_argument('-b', '--barcodeFileName', required=True, type=str, help="barcode file ")  
    parser.add_argument('-r', '--regionsFileName', required=True, type=str, help="windows file ")  

    args = parser.parse_args()
    print("make matrix")
    generate_matrix(args.outputPrefix, args.inputIntersectFile, args.barcodeFileName, args.regionsFileName)
    print("Done with files in ", args.outputPrefix)
    