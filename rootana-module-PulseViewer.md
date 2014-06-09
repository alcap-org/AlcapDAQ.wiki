# Pulse Viewer Module
This module can be used to plot all pulses that match a given criteria

## Usage
To use this module,  add it to the list of requested modules in your [MODULES file](rootana_modules_file).  It is important to also include the ExportPulse module and the MakeAnalysedPulses module:
```cfg
[ MODULES ]
MakeAnalysedPulses
PulseViewer
ExportPulse

```

## Configuration
The PulseViewer is set up to work with both the constructor approach and an aliased section (see [[Rootana-create-module]]).

If you use it as a constructor, the arguments are the channel name (eg. SiR1-S) and the plotting criteria (eg. amplitude > 200):
```cfg
[ MODULES ]
MakeAnalysedPulses
PulseViewer(SiR1-S, amplitude > 200)
ExportPulse

```

If you want to use an aliased section, the corresponding option names are `channel` and `trigger`:
```cfg
[ MODULES ]
MakeAnalysedPulses
pulse_viewer = PulseViewer
ExportPulse

[pulse_viewer]
channel = SiR1-S
trigger = amplitude > 200

```
which would run in the same way as the previous example.

### Channel option
All valid detector channels can be given here.

### Trigger option
The trigger option should contain a property of the pulse ( one of `amplitude` or `time`), a comparison operator (one of `<`, `>`, `<=`, `>=`, `==`), and a value to compare to.

## Todo's and future extensions
- Accept boolean operators to combine criteria
- Extend the range of pulse properties. 
  * TPI length
  * Pedestal
  * Generator specific properties