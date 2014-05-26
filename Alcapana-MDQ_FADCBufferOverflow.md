## MDQ_FADCBufferOverflow 
This an alcapana data quality module that plots whether the NBUF bank in the FADC exists, this indiciates that the FADC buffer overflowed. The module is implemented in [analyzer/src/data_quality/MDQ_FADCBufferOverflow.cpp](https://github.com/alcap-org/AlcapDAQ/blob/master/analyzer/src/data_quality/MDQ_FADCBufferOverflow.cpp).

It produces the following histograms:
 - hDQ_FADCBufferOverflow_Total
  - the total number of MIDAS events in which the FADC buffer overflowed for each board
 - hDQ_FADCBufferOverflow_Fraction
  - the fraction of MIDAS events in which the FADC buffer overflowed for each board
 - hDQ_FADCBufferOverflow_TotalByEvent
  - the total number of MIDAS events in which the FADC buffer overflowed for each board on an event-by-event basis