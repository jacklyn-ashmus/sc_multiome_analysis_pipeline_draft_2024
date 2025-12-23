import os
import sys
import gzip
import argparse
import subprocess
from multiprocessing import Pool









def fixInfileCoords (infilename, outfilename):
    infile = open(infilename)
    outfile = open(outfilename, 'w')
    
    
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            s = line.split()
            # chr10	119691	120300	chr10	119691	120281	pbmc10_ACTGTCCCACAAACAA	2
            #   0     1      2       3        4     5             6                 7
            chr = s[0]
            start = s[1]
            end = s[2]
            chr = chr.replace('chr','')
            bar = s[6]
            val = s[7]
            newCoord = chr + ':' + start + '-' + end
            outline = newCoord + '\t' + bar + '\t' + val + '\n'
            outfile.write(outline)
    infile.close()
    outfile.close()
    return outfilename






if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputFile', required=True, type=str, default='stdin', help="input bed file")
    parser.add_argument('-o', '--outputFile', required=True, type=str, help="output file name")
    args = parser.parse_args()
    print('       fixing file columns')
    fixInfileCoords (args.inputFile, args.outputFile)
    
    
    print("         Done!!")
    







