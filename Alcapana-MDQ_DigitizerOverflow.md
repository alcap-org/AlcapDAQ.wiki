## MDQ_DigitizerOverflow 
This an alcapana data quality module that plots overflows in each digitizer (CAENs and FADCs) and is implemented in [analyzer/src/data_quality/MDQ_DigitizerOverflow.cpp](https://github.com/alcap-org/AlcapDAQ/blob/master/analyzer/src/data_quality/MDQ_DigitizerOverflow.cpp).

It produces the following histograms:
 - hDQ_DigitizerOverflow_Fraction
  - plots the fraction of TPulseIslands with any sample above the largest possible ADC value for each channel
 - hDQ_DigitizerOverflow_FractionByEvent
  - plots the fraction of TPulseIslands with any sample above the largest possible ADC value for each channel on an event-by-event basis
 - hDQ_DigitizerOverflow_Total
  - plots the total number of TPulseIslands with any sample above the largest possible ADC value for each channel
  - for normalisation of the Fraction plot
 - hDQ_DigitizerOverflow_TotalByEvent
  - plots the total number of TPulseIslands with any sample above the largest possible ADC value for each channel on an event-by-event basis
  - for normalisation of the FractionByEvent plot