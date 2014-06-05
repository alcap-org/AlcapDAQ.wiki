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
