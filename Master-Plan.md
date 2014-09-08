* Proton Energy Spectrum
    * Transfer Function (AE: Is this just the energy loss of the protons coming out of the stopping target?)
        * Active target pileup separation
            * Tail-to-total
            * Pulse templates
    * dE vs E
        * Si thick/thin pairing
            * Timing between thick/thin
            * Fast/Slow pairing
                * Timing resolution between fast/slow
                * Number unpaired fast/slow
                    * Function of timing
                    * Function of energy
                * TDetectorPulse code
                * Energy for fast vs energy of slow
                * Timing of fast vs timing of slow
            * Number unpaired thick/thin
               * Function of timing
               * Function of energy
        * Energy calibration
            * Code to load
            * How to implement
* Monte Carlo
    * Geometry
        * Code to switch between setups
    * Tolerances (AE: What are we looking at as output here? Just the change in the number of protons?)
        * Angle and position of target
        * Angle and position of silicon
        * Angle and position of germanium
        * Angle and position of liquid scintillators
    * Efficiency
      * Acceptance of Si
      * Acceptance of Ge (already done)
      * Particle ID cuts
      * (AE: Any others?)
* Germanium Spectrum
    * Timing with muSc (offset, resolution)
    * Timing with active target (offset, resolution)
    * Energy resolution and efficiencies
        * Calibration runs (how good is the fit to eff/energy)
    * Gain drift
        * Run-by-run fix
        * Drift per run
    * Identify peaks