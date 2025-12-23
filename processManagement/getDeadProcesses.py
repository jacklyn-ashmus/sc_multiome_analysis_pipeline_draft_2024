import argparse
def filterList(infilename, user):
    infile = open(infilename)
    dedlist = list()
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            if not line.startswith('PID'):
                s = line.split()
                if s[1] == user:
                    dedlist.append(s[0])
    infile.close()
    return dedlist


def overwriteListOut (infilename, dedlist):
    outfile = open(infilename, 'w')
    for l in dedlist:
        outfile.write(l + '\n')
    outfile.close()



if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--inputFile', required=True, type=str, default='stdin', help="input bed file")
    parser.add_argument('-u', '--user', required=True, type=str, default='stdin', help="username")
    args = parser.parse_args()
    
    dedlist = filterList(args.inputFile, args.user)
    overwriteListOut (args.inputFile, dedlist)