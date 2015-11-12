## Alcapana
Alcapana is a MIDAS analyzer that can be runs on MIDAS files and can be used both online and offline.

Online, we used it for data monitoring and rough analysis and many modules were written for this.

Now we are using it offline as our first stage analysis program. There are a few things that we aim to use alcapana for:
 - converting the raw data into a ROOT tree that contains the objects that rootana will use
 - validating the data quality and "software" settings (e.g. pedestal) of the various channels

It takes a .mid file as an input and outputs a hist file, containing any histograms that were created by the alcapana modules, and a tree file, which contains the ROOT tree.

This documentation will have a page for each module in alcapana, explaining what it does and what it produces, as well as instructions of how to run alcapana both locally and on Merlin for production runs.

### Instructions
**Running on a Local Machine**

Data is stored in stallion,
`/data/alcap/R15b`

To run alcapana you need to use the command:
`./alcapana -i run#####.mid -o [hist_file] -T [tree_file]`

for more information, use `./alcapana -help`

_Note the following information may be outdated!_  
You will also need to ensure that you have the correct ODB files loaded: 
``` 
odbedit -c "load analyzer/odb/Defaults.odb"
odbedit -c "load run#####.odb"
```

**Production Runs**

Instructions for the first alcapana production run can be found on [elog:76](https://muon.npl.washington.edu/elog/mu2e/Analysis-R13/76).

Future instructions will be written here.

### Modules
**Data Quality Modules**  
For the first alcapana production run, we wrote several modules to produce histograms that we could use to validate the quality of the data.
 - [MDQ_Amplitude](Alcapana-MDQ_Amplitude)
 - [MDQ_DigitizerOverflow](Alcapana-MDQ_DigitizerOverflow)
 - [MDQ_FADCBufferOverflow](Alcapana-MDQ_FADCBufferOverflow)
 - [MDQ_FADCPacketLoss](Alcapana-MDQ_FADCPacketLoss)
 - [MDQ_IslandCounter](Alcapana-MDQ_IslandCounter)
 - [MDQ_IslandLength](Alcapana-MDQ_IslandLength)
 - [MDQ_IslandRate](Alcapana-MDQ_IslandRate)
 - [MDQ_IslandTimestamp](Alcapana-MDQ_IslandTimestamp)
 - [MDQ_muScTDiff](Alcapana-MDQ_muScTDiff)
 - [MDQ_PulseShapes](Alcapana-MDQ_PulseShapes)
 - [MDQ_RunTime](Alcapana-MDQ_RunTime)
 - [MDQ_TDCCheck](Alcapana-MDQ_TDCCheck)
 - [MDQ_DAQLivetime](Alcapana-MDQ_DAQLivetime)
 - [MDQ_Thresholds](Alcapana-MDQ_Thresholds)

**Tree Output Modules**  
The following modules are used to convert the raw data into the ROOT tree file:  
 - MTreeOutput (TODO: Add link)
 - MOctalFADCProcessRaw (TODO: Add link)
 - MDT5720ProcessRaw (TODO: Add link)
 - MV1724ProcessRaw (TODO: Add link)
 - MCaenCompProcessRaw (TODO: Add link)

**Pulse Classes**
All the pulse classes that we use in both alcapana and rootana are in the alcapana src/ directory. This for [insert reason here] and will are explained [elsewhere](link):
 - TPulseIsland
 - TAnalysedPulse
 - TDetectorPulse
 - TMuonEvent

### Scripts
There have been a few scripts written that use output from alcapana for the following tasks:
 - Picture Book Generation (TODO: Add link)
 - [ODB Corrections](ODB Check)