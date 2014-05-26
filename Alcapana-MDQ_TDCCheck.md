## MDQ_TDCCheck 
This an alcapana data quality module that plots various things related to the CAEN TDC and is implemented in [analyzer/src/data_quality/MDQ_TDCCheck.cpp](https://github.com/alcap-org/AlcapDAQ/blob/master/analyzer/src/data_quality/MDQ_TDCCheck.cpp).

It produces the following histograms:
 - hDQ_TDCCheck_muSc
  - plots the number of muSc hits as seen in the TDC (parameter = 6011)
 - hDQ_TDCCheck_muScA
  - plots the number of muScA hits as seen in the TDC (parameter = 6002)
 - hDQ_TDCCheck_muPC
  - plots the number of muPC hits as seen in the TDC (4001 <= parameter <= 4074)
 - hDQ_TDCCheck_Unknown
  - plots the number of hits in the TDC with any other parameter
 - hDQ_TDCCheck_muSc_time
  - plots the time of the muSc hits as seen in the TDC
 - hDQ_TDCCheck_TDiff
  - plots the time difference between muSc hits in the TDC and the BU CAEN