This is a todo list for rootana tasks.  Some may be turned into tickets when and if necessary for wider discussion.  Not all of these tasks are high priority or necessarily likely to be completed.

### Overall tasks  
- [x] MakeDetectorPulses
- [x] MakeMuonEvent
- [ ] Combination generator
- [ ] ? Message service #16 

### Compilation 
- [ ] Tidy up compilation warnings
- [ ] Build the Alcapana data classes needed by rootana internally (so we don't need to compile alcapana first) #27 

### Tidy up TAP generators
- [x] generators should return an int to show success / falure from ProcessPulses
- [ ] Use ModulesParser to handle config file
- [x] Use modules factory mechanism to manage creating generators

### MakeDetectorPulses
- [x] Check that the module is finished
- [x] Check that the first generator exists
- [ ] Make sure it can handle multiple TAP generators
- [ ] Option to run multiple TDP generators in parallel
- [x] ~~Should TDPs inherit from TAP and use virtual methods in TAP for GetAmplitude and GetTime?~~ No
- [ ] generators should return an int to show success / falure from ProcessPulses
- [ ] Where does pile-up fit into this and how do we raise it
- [x] Use modules factory mechanism to manage creating generators

### MakeMuonEvent 
- [x] Check that the module is finished
- [x] Implement the first generator exists
- [x] Use modules factory mechanism to manage creating generators

### Modules parsing 
- [ ] Make string comparisons case independent
- [ ] Provide mechanism to make some options required 
- [x] Provide mechanism to give some options default values
- [ ] Provide mechanism to have options print warnings when using default values

### Modules navigator 
- [x] Make sure modules iterator uses modules file order

### CreateModules script
- [x] Create template TAP generator
- [ ] Create template TDP generator
- [ ] Create template TME generator

### ExportPulse module
- [x] Extend TAP class to provide DrawPulse(TCanvas*) virtual method
- [x] Add new method to register a TAP to be drawn

### Documentation 
- [ ] Write up tutorials for making a TAP, TDP and TME generator #13 
- [x] Write up tutorials for making a module #13 
- [x] Look into github hosting doxygen
