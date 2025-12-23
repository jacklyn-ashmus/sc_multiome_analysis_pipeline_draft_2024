import os
import sys
import gzip
import argparse
import subprocess
from multiprocessing import Pool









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


def readListFromFile (infilename):
    infile = open(infilename)
    list1 = list()
    
    
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            if not line in list1:
                list1.append(line)
    infile.close()
    return list1


def readBedFile (infilename, barPeakDict):
    
    infile = open(infilename)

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
            
            
            barPeakDict[newCoord][barcode] = val
          
    infile.close()
    return barPeakDict

def makeEmptyDict (peakList, barcodeList):
    
    peakBarDict = {}
    
    for peak in peakList:
        if not peak in peakBarDict:
            peakBarDict[peak] = {}
        for bar in barcodeList:
            peakBarDict[peak][bar] = 0
    return peakBarDict
    

def writeToFile(outfilename, barcodeList, peakList, peakBarDict):
    outfile = open(outfilename, 'w')
    
    for peak in peakList:
        for bar in barcodeList:
            outline = peak + '\t' + bar + '\t' + str(peakBarDict[peak][bar]) + '\n'
            outfile.write(outline)
            
    outfile.close()
    
    
    
    
    


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputFile', required=True, type=str, default='stdin', help="input bed file")
    parser.add_argument('-o', '--outputFile', required=True, type=str, help="output file")
    parser.add_argument('-p', '--peakFile', required=True, type=str, help="peak list")
    parser.add_argument('-b', '--barcodeFile', required=True, type=str, help="barcode list")
    args = parser.parse_args()
    
    print('     reading in peaks')
    peakList = readListFromFile (args.peakFile)
    print('          # peaks = ', len(peakList))
    print('     reading in barcodeFile')
    barList = readListFromFile (args.barcodeFile)
    print('          # barcodes = ', len(barList))
    
    print('     making empty dict')
    peakBarDict = makeEmptyDict (peakList, barList)
    print('          # peaksBarDict_   peak len = ', len(peakBarDict))
    print('          # peaksBarDict_    bars = ', len(peakBarDict[peakList[0]]))
    numElTotal = len(peakBarDict[peakList[0]]) * len(peakBarDict)
    print('          # of peakBarPairs = ', numElTotal)
    
    print('      read file, fill dict')
    peakBarDict = readBedFile (args.inputFile, peakBarDict)
    
    print('      write lft matrix to file')
    writeToFile(args.outputFile, barList, peakList, peakBarDict)
    
#     print('       fixing file columns')
#     lft_mtx_filename =  fixInfileCoords (args.inputFile, args.outputFile)
    
   
    print("         Done!!")
    







