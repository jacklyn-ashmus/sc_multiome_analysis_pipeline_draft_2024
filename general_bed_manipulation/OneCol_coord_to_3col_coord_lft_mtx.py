import argparse



def fixCols (infilename, outfilename):
    infile = open(infilename)
    outfile = open(outfilename, 'w')
    
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            #11:10098338-10098690	pbmc10_AAGGAGCGTAATGCAA	2
            s = line.split()
#             print('     s = ', s)
            coord = s[0]
#             print('     coord = ', coord)
            c = coord.split(':')
#             print('     c = ', c)
            chrom = c[0]
#             print('     chrom = ', chrom)
            startend = c[1]
            st = startend.split('-')
            start = st[0]
            end = st[1]
     
            newCoord = 'chr' + chrom + '\t' + start + '\t' + end
            line = line.replace(coord, newCoord)
            
            # chr11	76904	77135

            outfile.write(line + '\n')
    infile.close()
    outfile.close()
            
            
            
if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputFile', required=True, type=str, default='stdin', help="input bed file")
    parser.add_argument('-o', '--outputFile', required=True, type=str, help="output file name")
 
    args = parser.parse_args()
    fixCols (args.inputFile, args.outputFile)
    print('               Done!')