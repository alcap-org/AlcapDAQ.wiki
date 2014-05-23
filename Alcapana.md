## Alcapana
Alcapana is a MIDAS analyzer that can be runs on MIDAS files and can be used both online and offline.

Online, we used it for data monitoring and rough analysis and many modules were written for this.

Now we are using it offline as our first stage analysis program. There are a few things that we aim to use alcapana for:
 - converting the raw data into a ROOT tree that contains the objects that rootana will use
 - validating the data quality and "software" settings (e.g. pedestal) of the various channels

It takes a .mid file as an input and outputs a hist file, containing any histograms that were created by the alcapana modules, and a tree file, which contains the ROOT tree.

This documentation will have a page for each module in alcapana, explaining what it does and what it produces, as well as instructions of how to run alcapana both locally and on Merlin for production runs.

### Modules

### Instructions