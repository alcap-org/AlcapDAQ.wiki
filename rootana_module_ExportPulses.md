ExportPulses is a module to save a hsitogrammed version of a TPulseIsland that you may find interesting in the process of looping through the data.

## ExportPulse Declaration

In the modules file (loaded in rootana via the ```-m``` flag) all you need is

```
[ MODULES ]
...
export_module_instance = ExportPulse
...
```

## Module Code
And then in your code, if you find an interesting pulse island, you just call

```
if (ExportPulse::Instance()) {
    ExportPulse::Instance()->AddToExportList(detector_name, tpi_index);
}
```

Where detector_name is a string corresponding to the detector name (SiL1-1-F, Ge-S, ScVe,...) and the ```tpi_index``` is the position of the TPulseIsland* in the vector stored in the TGlobalData you're looking at.