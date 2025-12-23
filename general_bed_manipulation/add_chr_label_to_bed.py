import argparse




def fixName (inputfilename, outputfilename):
    
    infile = open(inputfilename)
    outfile = open(outputfilename, 'w')
    
    
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            if line.startswith('chr'):
                print('File already has line(s) that start with "chr"')
                break
            else:
                newLine = 'chr' + line + '\n'
                outfile.write(newLine)
    infile.close()
    outfile.close()
    
    
    


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputFile', required=True, type=str, default='stdin', help="input bed file")
    parser.add_argument('-o', '--outputFile', required=True, type=str, help="output file name")


    args = parser.parse_args()
    
    fixName(args.inputFile, args.outputFile)
    
    print("Done!!")
    