#!/bin/bash
# QuickMDQPageCreation.sh - quickly create the bare bones of the MDQ modules by copying MDQ_Amplitude.md and replacing the name

modules=("FADCBufferOverflow" "FADCPacketLoss" "IslandCounter" "IslandLength"  "IslandRate"  "IslandTimestamp"  "muScTDiff"  "PulseShapes"  "RunTime"  "TDCCheck")

for mod in ${modules[@]} ; do
    cp Alcapana:MDQ_Amplitude.md Alcapana:MDQ_$mod.md
    sed -i "s/Amplitude/$mod/g" Alcapana:MDQ_$mod.md
done