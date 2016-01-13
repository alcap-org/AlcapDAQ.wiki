# Contents
1. [Overview](#overview)
2. [Command Line Usage](#command-line-usage)
3. [Modules](#modules)
4. [Calibration Database](#calibration-database)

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
which currently (13th Jan '16) gives:
```
  -i <filename>          Input root tree file.
  -o <filename>          Output root tree file.
  -n <count>             Analyze only <count> events.
  -n <first> <last>      Analyze only events from <first> to <last>.
  -r <PSI run number>    Run number specification for the shrubs.
  -s <correction file>   Name of the correction file to be used.
  -m <modules file>      Name of the MODULES file to be used.
  -c                     Tell the setup navigator that this is a calibration
                         run, and it might not find all of the tables it needs
                         in the calibration database but to continue all the
                         same.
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
- in TAP_Generators/:  
  - [MakeAnalysedPulses](rootana_module_MakeAnalysedPulses) - Create TAnalysedPulses from TPulseIslands.
  - [PulseCandidateFinder_InvestigateParameters](rootana_module_PulseCandidateFinder_InvestigateParameters) - Plot the parameters that we need to look at to determine the parameter values for the PulseCandidateFinder
  - [TemplateCreator](rootana_module_TemplateCreator) - **In Development** Will create the template of pulses for the TemplateAPGenerator
  - in utils/:  
    - [PulseCandidateFinder](rootana_module_PulseCandidateFinder) - A utility class that searches for and stores the locations of pulses on a TPulseIsland
    - [TemplateArchive](rootana_module_TemplateArchive) - A utility class that handles reading and writing template histograms from a ROOT file (will be used by TemplateCreator and TemplateAPGenerator)
    - [TemplateFitter](rootana_module_TemplateFitter) - A utility class that handles the fitting of templates (will be used by TemplateCreator and TemplateAPGenerator)
    - [HistogramFitFCN](rootana_module_HistogramFitFCN) - The class that Minuit uses to fit histograms (will be used by TemplateCreator and TemplateAPGenerator)

- in TDP_generators/:  
  - [MakeDetectorPulses](rootana_module_MakeDetectorPulses) - Create TDetectorPulses from TAnalysedPulses.

- in TME_generators/:  
  - [MakeMuonEvents](rootana_module_MakeMuonEvents) - Create TMuonEvents from TDetectorPulses

- in plotters/:  
  - [ExportPulses](rootana_module_ExportPulses) - Draw a pulse
  - [PulseViewer](rootana-module-PulseViewer) - Draw all pulses meeting a certain criteria
  - [PlotPedestalAndNoise](rootana_module_PlotPedestalAndNoise) - Plots Pedestal vs Noise for each TPulseIsland based on the first n_samples of each digitised wavefomr

See [here](rootana-create-module) for a walk-through to setup a new module.


## Calibration Database

There is a database currently stored for each person at `AlcapDAQ/analyzer/rootana/calibration.db`. There are currently three tables: PedestalAndNoise, CoarseTimeOffset, and EnergyCalibration. That is the pedestal averaged over a run and its standard deviation, roughly the timing offset with respect to the muSc, and finally the energy calibration constants from fits and the associated errors and fitting measures returned by ROOT. Information on how to use and produce the DB can be found [here](Calibration_Database).

## Access to data within the code
Access to all data within rootana is handled by the [EventNavigator](rootana_eventNavigator).

## On-going development
A list of things still being developed is kept [here](Rootana-todo-list)