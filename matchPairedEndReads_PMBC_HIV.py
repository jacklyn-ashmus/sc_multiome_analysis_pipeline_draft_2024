import argparse



class SingleEnd (object):
    def __init__(self, barcodeID, chrom, start, end, strand, length, sequence, mapq):
        self.barcodeID = barcodeID
        self.chrom = chrom
        self.start = start
        self.end = end
        self.strand = strand
        self.length = length
        self.sequence = sequence
        self.mapq = mapq
        self.count = 1


class PairedEnd (object):
    def __init__(self, barcodeID, r1_chrom, r1_start, r1_end, r1_strand, r1_length, r1_sequence, r1_mapq, r1_count, r2_chrom, r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count, isMatched, hasR1, hasR2, isLowQual):
        self.barcodeID = barcodeID
        self.r1_chrom = r1_chrom
        self.r1_start = r1_start
        self.r1_end = r1_end
        self.r1_strand = r1_strand
        self.r1_length = r1_length
        self.r1_sequence = r1_sequence
        self.r1_count = r1_count
        self.r2_chrom = r2_chrom
        self.r2_start = r2_start
        self.r2_end = r2_end
        self.r2_strand = r2_strand
        self.r2_length = r2_length
        self.r2_sequence = r2_sequence
        self.r1_mapq = r1_mapq
        self.r2_mapq = r2_mapq
        self.r2_count = r2_count
        self.isMatched = isMatched
        self.hasR1 = hasR1
        self.hasR2 = hasR2
        self.isLowQual = isLowQual


class PairedEndStep2 (object):
    def __init__(self, barcodeID, r1_chrom, r1_start, r1_end, r1_strand, r1_length, r1_sequence, r1_mapq, r1_count, r1_isHuman, r1_isHIV,
                 r2_chrom, r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count, r2_isHuman, r2_isHIV,
                 isMatched, isLowQual, hasHIV_R1, hasHIV_R2, hasHuman_R1, hasHuman_R2, isMatched_hiv2hiv, isMatched_hiv2human):
        self.barcodeID = barcodeID
        self.r1_chrom = r1_chrom
        self.r1_start = r1_start
        self.r1_end = r1_end
        self.r1_strand = r1_strand
        self.r1_length = r1_length
        self.r1_sequence = r1_sequence
        self.r1_count = r1_count
        self.r1_isHuman = r1_isHuman
        self.r1_isHIV = r1_isHIV
        self.r2_chrom = r2_chrom
        self.r2_start = r2_start
        self.r2_end = r2_end
        self.r2_strand = r2_strand
        self.r2_length = r2_length
        self.r2_sequence = r2_sequence
        self.r1_mapq = r1_mapq
        self.r2_mapq = r2_mapq
        self.r2_count = r2_count
        self.r2_isHuman = r2_isHuman
        self.r2_isHIV = r2_isHIV
        self.isMatched = isMatched
        self.hasHIV_R1 = hasHIV_R1
        self.hasHIV_R2 = hasHIV_R2
        self.hasHuman_R1 = hasHuman_R1
        self.hasHuman_R2 = hasHuman_R2
        self.isLowQual = isLowQual
        self.isMatched_hiv2hiv = isMatched_hiv2hiv
        self.isMatched_hiv2human = isMatched_hiv2human


def readFileSingleEndBed (filename):
    infile = open(filename)
    singleEndDict = dict()
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            l = line.split()
            # chr1	5	8	AATACGCAGTCCGTGC:K00180:760:H3CYTBBXY:8:1128:23855:40965	0	+	0	3M	*	0	0	CTC	AAF	X0:i:271	MD:Z:3	PG:Z:MarkDuplicates	XG:i:0	NM:i:0	XM:i:0	XO:i:0	XT:A:R
            #   0   1   2                 3                                            4    5   6   7   8   9   10   11
            # chrom start end           id                                           mapqscore  strand
            chrom = l[0]
            start = l[1]
            end = l[2]
            barcodeID = l[3]
            mapq = int(l[4])
            strand = l[5]
            length = int(end) - int(start)
            sequence = l[11]
            se = SingleEnd(barcodeID, chrom, start, end, strand, length, sequence, mapq)
            if not se.barcodeID in singleEndDict:
                singleEndDict[se.barcodeID] = se
            else:
                se = singleEndDict[se.barcodeID]
                se.count = se.count + 1
                singleEndDict[se.barcodeID] = se
    infile.close()
    return singleEndDict



def readFileSingleEndBedStep2 (filename, minMapQ):
    infile = open(filename)
    singleEndDict = dict()
    for line in infile:
        line = line.strip()
        if len(line) > 0:
            l = line.split()
            # chr1	5	8	AATACGCAGTCCGTGC:K00180:760:H3CYTBBXY:8:1128:23855:40965	0	+	0	3M	*	0	0	CTC	AAF	X0:i:271	MD:Z:3	PG:Z:MarkDuplicates	XG:i:0	NM:i:0	XM:i:0	XO:i:0	XT:A:R
            #   0   1   2                 3                                            4    5   6   7   8   9   10   11
            # chrom start end           id                                           mapqscore  strand
            chrom = l[0]
            start = l[1]
            end = l[2]
            barcodeID = l[3]
            mapq = int(l[4])
            strand = l[5]
            length = int(end) - int(start)
            sequence = l[11]
            if mapq >= minMapQ:
                print(sequence + "\t" + str(mapq))
                se = SingleEnd(barcodeID, chrom, start, end, strand, length, sequence, mapq)
                if not se.barcodeID in singleEndDict:
                    singleEndDict[se.barcodeID] = se
                else:
                    se = singleEndDict[se.barcodeID]
                    se.count = se.count + 1
                    singleEndDict[se.barcodeID] = se
    infile.close()
    return singleEndDict









def getPairs (r1Dict, r2Dict, minMapq):
    keysR1 = r1Dict.keys()
    pairedEndDict = dict()
    for k in keysR1:
        seR1 = r1Dict[k]
        hasR1 = True
        hasR2 = False
        if seR1.barcodeID in r2Dict:
            hasR2 = True
        if hasR2:
            isMatched = True
            seR2 = r2Dict[seR1.barcodeID]
            r2_chrom = seR2.chrom
            r2_start = seR2.start
            r2_end = seR2.end
            r2_strand = seR2.strand
            r2_count = seR2.count
            r2_length = seR2.length
            r2_sequence = seR2.sequence
            r2_mapq = seR2.mapq
        else:
            isMatched = False
            r2_chrom = "."
            r2_start = "."
            r2_end = "."
            r2_strand = "."
            r2_count = 0
            r2_length = 0
            r2_sequence = "."
            r2_mapq = 0
        if hasR2:
            if seR1.mapq < minMapq and r2_mapq < minMapq:
                isLowQual = True
            else:
                isLowQual = False
        else:
            if seR1.mapq < minMapq:
                isLowQual = True
            else:
                isLowQual = False

        pe = PairedEnd(seR1.barcodeID, seR1.chrom, seR1.start, seR1.end, seR1.strand, seR1.length, seR1.sequence, seR1.mapq, seR1.count,
                       r2_chrom, r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count, isMatched,
                       hasR1, hasR2, isLowQual)
        pairedEndDict[pe.barcodeID] = pe
    keysR2 = r2Dict.keys()
    for k in keysR2:
        seR2 = r2Dict[k]
        hasR2 = True
        isMatched = False
        r2_chrom = seR2.chrom
        r2_start = seR2.start
        r2_end = seR2.end
        r2_strand = seR2.strand
        r2_count = seR2.count
        r2_length = seR2.length
        r2_sequence = seR2.sequence
        r2_mapq = seR2.mapq
        if not seR2.barcodeID in pairedEndDict:
            if seR2.mapq < minMapq:
                isLowQual = True
            else:
                isLowQual = False
            hasR1 = False
            r1_chrom = "."
            r1_start = "."
            r1_end = "."
            r1_strand = "."
            r1_count = 0
            r1_length = 0
            r1_sequence = "."
            r1_mapq = 0
            pe = PairedEnd(seR2.barcodeID, r1_chrom, r1_start, r1_end, r1_strand, r1_length, r1_sequence, r1_mapq, r1_count, r2_chrom,
                           r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count, isMatched,
                           hasR1, hasR2, isLowQual)
            pairedEndDict[pe.barcodeID] = pe
    return pairedEndDict




def writeReadsToFile (pairedEndDict, outfilename):

    of = open(outfilename, 'w')

    of.write("Barcode\tR1_Chr\tR1_Start\tR1_Stop\tR1_Strand\tR1_Length\tR1_Sequence\tR1_MapQ\tR1_Count\tR2_Chr\tR2_Start\tR2_Stop"
             "\tR2_Strand\tR2_Length\tR2_Sequence\tR2_MapQ\tR2_Count\tisMatched\thasR1\thasR2\tisLowQual\n")


    keys1 = pairedEndDict.keys()

    for k in keys1:

        pe = pairedEndDict[k]

        hasR1 = '0'
        hasR2 = '0'
        isLowQual = '0'
        isLowQual = '0'
        isMatched = '0'
        if pe.hasR1:
            hasR1 = '1'
        if pe.hasR2:
            hasR2 = '2'

        if pe.isLowQual:
            isLowQual = '1'
        if pe.isMatched:
            isMatched = '1'
        r1_count = str(pe.r1_count)
        r2_count = str(pe.r2_count)


        of.write(pe.barcodeID + "\t" )
        of.write(pe.r1_chrom + "\t" + pe.r1_start + "\t" + pe.r1_end + "\t" + pe.r1_strand
                 + "\t" + str(pe.r1_length)  + "\t" + pe.r1_sequence  + "\t" + str(pe.r1_mapq) + "\t" + r1_count + "\t" )
        of.write(pe.r2_chrom + "\t" + pe.r2_start + "\t" + pe.r2_end + "\t" + pe.r2_strand
                 + "\t" + str(pe.r2_length) + "\t" + pe.r2_sequence + "\t" + str(pe.r2_mapq) + "\t" + r2_count + "\t" )
        of.write(isMatched + "\t" + hasR1 + "\t" + hasR2 + "\t" + isLowQual + "\n")

    of.close()




def writeUnmatchedBarcodesToFile (pairedEndDict, outfilename):
    outfilename2 = outfilename + "_unmatchedBarcodes.txt"
    of = open(outfilename2, 'w')
    keys1 = pairedEndDict.keys()
    for k in keys1:
        pe = pairedEndDict[k]
        if not pe.isMatched and not pe.isLowQual:
            of.write(pe.barcodeID + "\n")
    of.close()


def writeLongEnoughReadsToFile (pairedEndDict, outfilename):
    of = open(outfilename + "_SufficientlyLongReads.bed", 'w')
    of.write("Barcode\tR1_Chr\tR1_Start\tR1_Stop\tR1_Strand\tR1_Length\tR1_Sequence\tR1_MapQ\tR1_Count\tR2_Chr\tR2_Start\tR2_Stop"
             "\tR2_Strand\tR2_Length\tR2_Sequence\tR2_MapQ\tR2_Count\tisMatched\thasR1\thasR2\tisLowQual\n")
    keys1 = pairedEndDict.keys()

    for k in keys1:
        pe = pairedEndDict[k]

        if not pe.isLowQual:
            hasR1 = '0'
            hasR2 = '0'
            isLowQual = '0'
            isMatched = '0'

            if pe.hasR1:
                hasR1 = '1'
            if pe.hasR2:
                hasR2 = '2'

            if pe.isLowQual:
                isLowQual = '1'
            if pe.isMatched:
                isMatched = '1'
            r1_count = str(pe.r1_count)
            r2_count = str(pe.r2_count)

            of.write(pe.barcodeID + "\t")
            of.write(pe.r1_chrom + "\t" + pe.r1_start + "\t" + pe.r1_end + "\t" + pe.r1_strand
                     + "\t" + str(pe.r1_length) + "\t" + pe.r1_sequence + "\t" + str(
                pe.r1_mapq) + "\t" + r1_count + "\t")
            of.write(pe.r2_chrom + "\t" + pe.r2_start + "\t" + pe.r2_end + "\t" + pe.r2_strand
                     + "\t" + str(pe.r2_length) + "\t" + pe.r2_sequence + "\t" + str(
                pe.r2_mapq) + "\t" + r2_count + "\t")
            of.write(isMatched + "\t" + hasR1 + "\t" + hasR2 + "\t" + isLowQual + "\n")
    of.close()





def getPairsStep2 (pairedEndDict2, singleEndDict, isR1, isHIV):
    keys1 = singleEndDict.keys()
    for k in keys1:
        se = singleEndDict[k]
        if k in pairedEndDict2:
            pe = pairedEndDict2[k]
            if isR1:
                pe.r1_chrom = se.chrom
                pe.r1_start = se.start
                pe.r1_end = se.end
                pe.r1_strand = se.strand
                pe.r1_length = se.length
                pe.r1_sequence = se.sequence
                pe.r1_mapq = se.mapq
                pe.r1_count = se.count

                if isHIV:
                    pe.r1_isHuman = False
                    pe.hasHIV_R1 = True
                else:
                    pe.r1_isHuman = True
                    pe.hasHIV_R1 = False
                    pe.hasHuman_R1 = True
            if not isR1:
                pe.r2_chrom = se.chrom
                pe.r2_start = se.start
                pe.r2_end = se.end
                pe.r2_strand = se.strand
                pe.r2_length = se.length
                pe.r2_sequence = se.sequence
                pe.r2_mapq = se.mapq
                pe.r2_count = se.count

                if isHIV:
                    pe.r2_isHuman = False
                    pe.hasHIV_R2 = True
                else:
                    pe.r2_isHuman = True
                    pe.hasHIV_R2 = False
                    pe.hasHuman_R2 = True
            pairedEndDict2[k] = pe
        else:

            barcodeID = se.barcodeID
            r1_chrom = '.'
            r1_start = '.'
            r1_end = '.'
            r1_strand = '.'
            r1_length = 0
            r1_sequence = '.'
            r1_mapq = 0
            r1_count = 0
            r1_isHuman = False
            r1_isHIV = False
            r2_chrom = '.'
            r2_start = '.'
            r2_end = '.'
            r2_strand = '.'
            r2_length = 0
            r2_sequence = '.'
            r2_mapq = 0
            r2_count = 0
            r2_isHuman = False
            r2_isHIV = False
            isMatched = False
            isLowQual = False
            hasHIV_R1 = False
            hasHIV_R2 = False
            hasHuman_R1 = False
            hasHuman_R2 = False
            isMatched_hiv2hiv = False
            isMatched_hiv2human = False
            if isR1:
                r1_chrom = se.chrom
                r1_start = se.start
                r1_end = se.end
                r1_strand = se.strand
                r1_length = se.length
                r1_sequence = se.sequence
                r1_mapq = se.mapq
                r1_count = se.count

                if isHIV:
                    r1_isHuman = False
                    r1_isHIV = True
                    hasHIV_R1 = True
                else:
                    r1_isHuman = True
                    r1_isHIV = False
                    hasHuman_R1 = True
            else:
                r2_chrom = se.chrom
                r2_start = se.start
                r2_end = se.end
                r2_strand = se.strand
                r2_length = se.length
                r2_sequence = se.sequence
                r2_mapq = se.mapq
                r2_count = se.count
                if isHIV:
                    r2_isHuman = False
                    r2_isHIV = True
                    hasHIV_R2 = True
                else:
                    r2_isHuman = True
                    r2_isHIV = False
                    hasHuman_R2 = True
            pe =  PairedEndStep2( barcodeID,
                                  r1_chrom, r1_start, r1_end, r1_strand, r1_length, r1_sequence, r1_mapq, r1_count,
                                  r1_isHuman, r1_isHIV,
                                  r2_chrom, r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count,
                                  r2_isHuman, r2_isHIV,
                                  isMatched, isLowQual, hasHIV_R1, hasHIV_R2, hasHuman_R1,
                                  hasHuman_R2, isMatched_hiv2hiv, isMatched_hiv2human)
            pairedEndDict2[k] = pe
    return pairedEndDict2




# PairedEndStep2 (object):
#     def __init__(self, barcodeID, r1_chrom, r1_start, r1_end, r1_strand, r1_length, r1_sequence, r1_mapq, r1_count, r1_isHuman, r1_isHIV,
#                  r2_chrom, r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count, r2_isHuman, r2_isHIV,
#                  isMatched, isLowQual, hasHIV_R1, hasHIV_R2, hasHuman_R1, hasHuman_R2, isMatched_hiv2hiv, isMatched_hiv2human)


# SingleEnd (object):
#     def __init__(self, barcodeID, chrom, start, end, strand, length, sequence, mapq):
#         self.barcodeID = barcodeID
#         self.chrom = chrom
#         self.start = start
#         self.end = end
#         self.strand = strand
#         self.length = length
#         self.sequence = sequence
#         self.mapq = mapq
#         self.count = 1





def writeReadPairsToFile (pairedEndDict2, outfilename):

    of = open(outfilename, 'w')

    t = "\t"

    #          barcodeID,       r1_chrom,       r1_start,      r1_end,       r1_strand,        r1_length,
    of.write("BarcodeID" + t + "R1_Chr" + t + "R1_Start" + t + "R1_End" + t + "R1_Strand" + t + "R1_Length"+ t)
    #        r1_sequence,          r1_mapq,       r1_count,          r1_isHuman,       r1_isHIV
    of.write( "R1_Sequence" + t + "R1_MapQ" + t + "R1_Count" + t + "R1_isHuman" + t + "R1_isHIV"+ t)
    #        r2_chrom,       r2_start,       r2_end,          r2_strand,            r2_length,
    of.write(  "R2_Chr" + t + "R2_Start" + t + "R2_End" + t + "R2_Strand" + t + "R2_Length"+ t)
    #        r2_sequence, r2_mapq, r2_count, r2_isHuman, r2_isHIV,
    of.write("R2_Sequence" + t + "R2_MapQ" + t + "R2_Count" + t + "R2_isHuman" + t + "R2_isHIV" + t )

    #          isMatched,          isLowQual,      hasHIV_R1,          hasHIV_R2,        hasHuman_R1,    hasHuman_R2,
    of.write( "isMatched" + t + "isLowQual" + t + "hasHIV_R1" + t + "hasHIV_R2" + t + "hasHuman_R1" + t + "hasHuman_R2" + t )
    #           isMatched_hiv2hiv, isMatched_hiv2human
    of.write( "isMatched_hiv2hiv" + t +  "isMatched_hiv2human" + "\n")

    keys1 = pairedEndDict2.keys()

    for k in keys1:
        pe = pairedEndDict2[k]
        barcodeID = pe.barcodeID
        r1_chrom = pe.r1_chrom
        r1_start = pe.r1_start
        r1_end = pe.r1_end
        r1_strand = pe.r1_strand
        r1_length = str(pe.r1_length)
        r1_sequence = str(pe.r1_sequence)
        r1_mapq = str(pe.r1_mapq)
        r1_count = str(pe.r1_count)

        r2_chrom = pe.r2_chrom
        r2_start = pe.r2_start
        r2_end = pe.r2_end
        r2_strand = pe.r2_strand
        r2_length = str(pe.r2_length)
        r2_sequence = pe.r2_sequence
        r2_mapq = str(pe.r2_mapq)
        r2_count = str(pe.r2_count)
        r1_isHuman = str(pe.r1_isHuman)
        r1_isHIV = str(pe.r1_isHIV)
        r2_isHuman = str(pe.r2_isHuman)
        r2_isHIV = str(pe.r2_isHIV)
        isMatched = str(pe.isMatched)
        isLowQual = str(pe.isLowQual)
        hasHIV_R1 = str(pe.hasHIV_R1)
        hasHIV_R2 = str(pe.hasHIV_R2)
        hasHuman_R1 = str(pe.hasHuman_R1)
        hasHuman_R2 = str(pe.hasHuman_R2)
        isMatched_hiv2hiv = False
        isMatched_hiv2human = False

        if pe.hasHIV_R1 or pe.hasHuman_R1:
            if pe.hasHIV_R2 or pe.hasHuman_R2:
                isMatched = True

        if pe.r1_chrom == '.' or pe.r2_chrom == '.':
            isMatched = False

        if pe.hasHIV_R1 and pe.hasHIV_R2:
            isMatched_hiv2hiv = True

        if pe.r1_isHIV and pe.r2_isHuman:
            isMatched_hiv2human = True
        if pe.r1_isHIV and pe.r2_isHuman:
            isMatched_hiv2human = True



        if pe.hasHIV_R1 and pe.hasHuman_R1:
            isMatched_hiv2human = True
        if pe.hasHIV_R2 and pe.hasHuman_R1:
            isMatched_hiv2human = True
        if pe.hasHIV_R1 and pe.hasHuman_R2:
            isMatched_hiv2human = True
        if pe.hasHIV_R2 and pe.hasHuman_R2:
            isMatched_hiv2human = True

        isMatched_hiv2hiv = str(isMatched_hiv2hiv)
        isMatched_hiv2human = str(isMatched_hiv2human)
        isMatched = str(isMatched)

        #          barcodeID,       r1_chrom,       r1_start,      r1_end,       r1_strand,        r1_length,
        of.write(barcodeID + t + r1_chrom + t + r1_start + t + r1_end + t + r1_strand + t + r1_length + t)
        #        r1_sequence,          r1_mapq,       r1_count,          r1_isHuman,       r1_isHIV
        of.write(r1_sequence + t + r1_mapq + t + r1_count + t + r1_isHuman + t + r1_isHIV + t)
        #        r2_chrom,       r2_start,       r2_end,          r2_strand,            r2_length,
        of.write(r2_chrom + t + r2_start + t + r2_end + t + r2_strand + t + r2_length + t)
        #        r2_sequence, r2_mapq, r2_count, r2_isHuman, r2_isHIV,
        of.write(r2_sequence + t + r2_mapq + t + r2_count + t + r2_isHuman + t + r2_isHIV + t )

        #          isMatched,          isLowQual,      hasHIV_R1,          hasHIV_R2,        hasHuman_R1,    hasHuman_R2,
        of.write(
            isMatched + t + isLowQual + t + hasHIV_R1 + t + hasHIV_R2 + t + hasHuman_R1 + t + hasHuman_R2 + t )
        #           isMatched_hiv2hiv, isMatched_hiv2human
        #           isMatched_hiv2hiv, isMatched_hiv2human
        of.write(isMatched_hiv2hiv + t + isMatched_hiv2human + "\n")

# PairedEndStep2 (object):
#     def __init__(self, barcodeID, r1_chrom, r1_start, r1_end, r1_strand, r1_length, r1_sequence, r1_mapq, r1_count, r1_isHuman, r1_isHIV,
#                  r2_chrom, r2_start, r2_end, r2_strand, r2_length, r2_sequence, r2_mapq, r2_count, r2_isHuman, r2_isHIV,
#                  isMatched, isLowQual, hasHIV_R1, hasHIV_R2, hasHuman_R1, hasHuman_R2, isMatched_hiv2hiv, isMatched_hiv2human)
    of.close()




if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    parser.add_argument('-i1', '--inputFile1', required=True, type=str, default='stdin', help="input bed file single end 1")
    parser.add_argument('-i2', '--inputFile2', required=True, type=str, default='stdin', help="input bed file single end 2")
    parser.add_argument('-o', '--outputFile', required=True, type=str, help="output file name")
    parser.add_argument('-q', '--minmapq', required=True, type=str, help="minimum mapq score")
    parser.add_argument('-s2', '--step2', required=False,  action='store_true',  help="step 2 flag (matching mapped single end hiv bed with mapped single end human bed)")
    parser.add_argument('-h1', '--humanInputFile1', required=True, type=str, default='stdin',
                        help="input human mapped bed file single end 1")
    parser.add_argument('-h2', '--humanIinputFile2', required=True, type=str, default='stdin',
                        help="input human mapped bed file single end 2")


    args = parser.parse_args()

    if not args.step2:
        # step 1
        r1SingleEndDict = readFileSingleEndBed(args.inputFile1)
        r2SingleEndDict = readFileSingleEndBed(args.inputFile2)
        pairedEndDict = getPairs (r1SingleEndDict, r2SingleEndDict, int(args.minmapq))

        writeUnmatchedBarcodesToFile(pairedEndDict, args.outputFile)
        writeReadsToFile (pairedEndDict, args.outputFile)
        writeLongEnoughReadsToFile (pairedEndDict, args.outputFile)


    # step 2
    if args.step2:

        hiv_r1SingleEndDict = readFileSingleEndBedStep2(args.inputFile1, int(args.minmapq))
        hiv_r2SingleEndDict = readFileSingleEndBedStep2(args.inputFile2, int(args.minmapq))
        human_r1SingleEndDict = readFileSingleEndBedStep2(args.humanInputFile1, int(args.minmapq))
        human_r2SingleEndDict = readFileSingleEndBedStep2(args.humanIinputFile2, int(args.minmapq))
        pairedEndDict2 = dict()
        pairedEndDict2 = getPairsStep2(pairedEndDict2, hiv_r1SingleEndDict, True, True)
        pairedEndDict2 = getPairsStep2(pairedEndDict2, hiv_r2SingleEndDict, False, True)
        pairedEndDict2 = getPairsStep2(pairedEndDict2, human_r1SingleEndDict, True, False)
        pairedEndDict2 = getPairsStep2(pairedEndDict2, human_r2SingleEndDict, True, False)

        writeReadPairsToFile(pairedEndDict2, args.outputFile)




