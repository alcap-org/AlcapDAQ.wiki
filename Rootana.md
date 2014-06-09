## Overview
Rootana is the ROOT-based analyzer and will be the main program we use for our offline analysis.
It has the responsibility of doing both the full event reconstruction and physics analysis.

The reconstruction part aims to build a muon centred tree which should be thought of as 1 muon entering the chamber and the list of resultant hits in the detectors.  
To reach this point, we first need to analyse the digitised waveforms for each detector, creating TAnalysedPulses.  Then we look at the detectors which had both fast and slow channels and pair up pulses for those detectors to give TDetectorPulses.  Finally we look at every detector and assemble the pulses into a TMuonEvent.

The analysis half of rootana should then be able to step in and use the muon-centred tree to look easily for coincidences between detectors and produce the various distributions and fits from which we extract the physics.

## Command line usage
From `$DAQDir/analyzer/rootana` do:
```
./rootana [options] -i INPUT_FILE -o OUTPUT_FILE
```
Where `INPUT_FILE` is a tree file produced by alcapana and output_file is the name of the root file that should contain the output.

Other command line `options` can be printed by just running rootana with no other arguments:
```
./rootana
```
which currently (28th May '14) gives:
```
  -n <count>             Analyze only <count> events.
     <first> <last>      Analyze only events from <first> to <last>.
  -r <PSI run number>            Run number specification for the shrubs.
  -m <modules file>              Name of the MODULES file to be used.
```
All other run-time configuration is currently controlled by the [MODULES file](#modules)

## Compiling
1. Go to the AlcapDAQ directory and source the setup script: `. thisdaq.sh`
2. Make sure alcapana is compiled: 
```
cd analyzer/work
cp work/user work/$USER
cd !$
make
```
3. Then change into the rootana directory and run make there:
```
cd $DAQDir/analyzer/rootana
make
```

## Modules
All functionality within rootana  is divided between individual modules.  Control over which module gets called in a run and what options they get passed is made using a MODULES file.
See [the modules file page](rootana_modules_file) for more on the syntax and use of this file.

Currently the available modules are:
- [MakeAnalysedPulses](rootana_module_MakeAnalysedPulses) - Create TAnalysedPulses from TPulseIslands.
- [MakeDetectorPulses](rootana_module_MakeDetectorPulses) - Create TDetectorPulses from TAnalysedPulses.
- [MakeMuonEvents](rootana_module_MakeMuonEvents) - Create TMuonEvents from TDetectorPulses
- [ExportPulses](rootana_module_ExportPulses) - Draw a pulse
- [PulseViewer](rootana-module-PulseViewer) - Draw all pulses meeting a certain criteria

See [here](rootana-create-module) for a walk-through to setup a new module.

## Access to data within the code
Access to all data within rootana is handled by the [EventNavigator](rootana_eventNavigator).

## On-going development
A list of things still being developed is kept [here](Rootana-todo-list)