import numpy as np
import scipy
import pandas as pd
import scipy.io, scipy.sparse
import argparse
# mamba install -c conda-forge numpy scipy pandas



if __name__ == "__main__":

    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i', '--infile', required=True, type=str, default='stdin', help="long fmt matrix Filename")
    parser.add_argument('-o', '--outfilename', required=True, type=str, default='stdin', help="mm fmt matrix out filename")
    parser.add_argument('-s', '--sampleName', required=True, type=str, default='stdin', help="cluster / sample name")
    print('Parse args:')
    args = parser.parse_args()

    
    np.set_printoptions(suppress=True)  
    
    print(args.sampleName, 'read file')
    df = pd.read_table(args.infile, compression='gzip', delim_whitespace = True, header = 0)
    df.columns = ['peak', 'cell', 'value' ]
    df["value"] = pd.to_numeric(df["value"])
    print(args.sampleName, 'sort table')
    df = df.sort_values(['peak', 'cell'])
    
    
    print(args.sampleName, 'pivot table')
    df2 = df.pivot_table(index='cell', columns='peak', values='value', fill_value=0, aggfunc='sum')
    
    print(args.sampleName,  'write mm file with df.values')
    scipy.io.mmwrite(args.outfilename, scipy.sparse.csr_matrix(df2.values))
    print(args.sampleName,  'write cells file') 
    cellsFilename = args.outfilename + '.cells'
    with open(cellsFilename, 'w') as filehandle:
        for listitem in list(df['cell'].unique()):
            filehandle.write('%s\n' % listitem)

    print(args.sampleName,  'write peaks file')
    peaksFilename = args.outfilename + '.peaks'
    with open(peaksFilename, 'w') as filehandle:
        for listitem in list(df['peak'].unique()):
            filehandle.write('%s\n' % listitem)
    print(args.sampleName, 'DONE!!!')
