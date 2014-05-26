# Summary
Looks through ODB and Low Level Data Quality (LLDQ) histograms to estimate what are the *Pedestal*, *Polarity*, and *TimeShift* (called *Offset* in the code sometimes). Outputs an ODB file to be read in on the next running of alcapana.

# Algorithms
## Pedestal
Looks at the Y-projection of the Shapes 2D histogram and takes the bin with the highest value.
## Polarity
Looks for the farthest non-zero bin from the pedestal; the polarity is in this direction.
## TimeShift
Looks at the muSc timing correlation plots and takes the bin with the largest value. If there aren't
enough hits, rebins until a reasonable peak is seen.

# Compiling
```
cd AlcapDAQ
. thisdaq.sh
cd analyzer/odb_check/
make
```

# Running
```
odb_check [--usage] [-h|--help] -d DATA_DIR [-c CORRECTED_ODB_DIR] [-r RUN_MIN RUN_MAX] [run1 run2 ...]

-d    Directory where hist/ and odb/ directories are.
-c    Directory where corrected OFB files should go (default: DATA_DIR/corr/)
-r    Run range to process. Multiple run ranges can be passed with multiple -r flags
run#  Space separated list of runs to process
```

For directory arguments, the trailing slash is optional.