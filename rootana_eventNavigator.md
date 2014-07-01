## Event Navigator
**Please note the event navigator is still in development.  The descriptions in here are placeholders &/or a record of current intent.  The most up-to-date version of the main class is on [here](https://github.com/alcap-org/AlcapDAQ/blob/feature/event_navigator/analyzer/rootana/src/framework/EventNavigator.h)** 

***

### Overview
The event navigator (`EventNavigator`) is a resource management singleton that takes care of:
* Opening and closing files for reading and writing
* Management of trees and setting of branch pointers
* Access to the meta-data stored in TSetupData
* Selection of data vectors for consumption by modules

### Design document
See [here](rootana_eventNavigator_design)