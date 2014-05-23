## MDQ_FADCPacketLoss 
This an alcapana data quality module that plots whether the NLSS bank in the FADC exists, this indicates that there was a packet lost between detector and FADC channel. The module is implemented in [analyzer/src/data_quality/MDQ_FADCPacketLoss.cpp](https://github.com/alcap-org/AlcapDAQ/blob/master/analyzer/src/data_quality/MDQ_FADCPacketLoss.cpp).

It produces the following histograms:
 - hDQ_FADCPacketLoss_Total
  - the total number of MIDAS events that had a packet lost for each board
 - hDQ_FADCPacketLoss_Fraction
  - the fraction of MIDAS events that had a packet lost for each board
 - hDQ_FADCPacketLoss_TotalByEvent
  - the total number of MIDAS events that had a packet lost for each board on an event-by-event basis