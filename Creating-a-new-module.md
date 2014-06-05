# Walkthrough
This will take you through the steps to get a working module.  It should highlight some of the basic concepts of the module framework and how the modules are made to be configurable.

I'll assume you've got rootana compiled and have sourced thisdaq.sh in the AlcapDAQ directory.
I'll use the variable ROOTANA_HOME to point to the rootana directory where you run `make`.  This is equivalent to `$DAQDir/analyzer/rootana`.

### CreateModule.sh
Creating a new module or generator from scratch is most easily achieved by using the `CreateModule.sh` script, located in `$DAQDir/analzyer/rootana/scripts/`, (although it should be executable from any location).

Usage for the CreateModule.sh script can be obtained by running the script with no arguments:
```text
./CreateModule.sh
> Usage: ./CreateModule.sh Name [Type] [TargetDirectory]
>      Script to create a set of skeleton files to implement a new module or generator
>      ModuleName   = The name of the new component.
>      Type (optional) = Make a special type of component.  
>                        Must be one of: module TAP_generator TDP_generator TME_generator
>                        Default is 'module'.
>      TargetDirectory = Specify a target directory to place the new files.
>      (optional)        Default is src or one of the *_generators directories if 'type==*generator'
```
## 1. Make a module
To create a new module, only 1 argument is necessary, the name of the new module.  To make a module called `MyFirstModule` do:
```bash
cd $ROOTANA_HOME
./scripts/CreateModule MyFirstModule
```
Now look in the src directory, and you should see, amongst the other code directories, a new header and implementation file:
```bash
ls src/*.*
> files.make  LibraryLinkDef.h  main.cpp
> MyFirstModule.cpp  MyFirstModule.h  testModule.txt
```
The files.make and LibraryLinkDef.h files are there to help build rootana, and we don't need them yet.  main.cpp is the code used to build the actual rootana executable. testModule.txt is an example modules file which we'll use shortly. 

For now though, let's try running make from `ROOTANA_HOME` and test the new module.
```bash
cd $ROOTANA_HOME
make
```

Assuming that completes without a problem (the final line should read: `Building Rootana`) we're good to try running.

## 2. Run with the new module
Now we need to go back to the testModule.txt file.  This file is an example of what we're calling a MODULES file and tells rootana how to run.  It tells rootana which modules to run with and how to configure each one.

To use your new module, open this file in a text editor.
> **Tip:** If you're working with vim, run `:set syn=cfg` which will highlight this file nicely.  If you're not working with vim, try switching to vim!

It's worth reading through the comments in this file as they explain a lot of how the file works.  Actually, I'm not going to copy this here (so I only need to maintain one area), so that's the best place right now to understand the file.  I'll wait a while for you to read it.....


Once you're satisfied with reading things, go to the part of the file which says: `[MODULES]`.  You should see (without the comments):
```cfg
[ MODULES ]
analyse_pulses = MakeAnalysedPulses 
detector_pulses = MakeDetectorPulses
muon_events = MakeMuonEvents
draw_pulses = ExportPulse
```

To use our new module, add it's name to this list, ideally just above ExportPulse.  Let's also give it an alias so we can use a later section of the file to give the module options.  The alias is the part to the left of the equals sign.  

The MODULES section should now look something like:
```cfg
[ MODULES ]
analyse_pulses = MakeAnalysedPulses 
detector_pulses = MakeDetectorPulses
muon_events = MakeMuonEvents
my_first_module = MyFirstModule
draw_pulses = ExportPulse
```