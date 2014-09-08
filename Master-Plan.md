* Proton Energy Spectrum
    * Transfer Function (AE: Is this just the energy loss of the protons coming out of the stopping target? JQ: Yes)
        * Active target pileup separation
            * Tail-to-total
            * Pulse templates
    * dE vs E
        * Si thick/thin pairing
            * Timing between thick/thin
            * Fast/Slow pairing
                * Timing resolution between fast/slow
                * Number unpaired fast/slow
                    * Function of timing **[Ben K / John Q]**
                    * Function of energy **[Ben K / John Q]**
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
        * Decide location for NDet for next run
        * Where do muons stop?
    * Tolerances (AE: What are we looking at as output here? Just the change in the number of protons?)
        * Angle and position of target
        * Angle and position of silicon
        * Angle and position of germanium
        * Angle and position of liquid scintillators
    * Efficiency
      * Acceptance of Si
      * Acceptance of Ge (already done)
      * Acceptance of NDets
      * Particle ID cuts
      * (AE: Any others?)
    * Timing
        * TDiff
    * Energy
        * E distributions
* Germanium Spectrum
    * Timing with muSc (offset, resolution) **[John Q]**
    * Timing with active target (offset, resolution)
    * Energy resolution and efficiency **[John Q]**
        * Calibration runs (how good is the fit to eff/energy) **[John Q]**
        * Best energy method
    * Gain drift **[John Q]**
        * Run-by-run fix **[John Q]**
        * Drift per run **[John Q]**
    * Identify peaks **[John Q]**
    * Muon counting
        * Compare to active target
        * Compare to MC
* Neutron Spectrum
    * Total rate
    * Design for next run
* Stopped muons
    * Percent punch through
    * Rate of stops in arms
    * Veto counter efficiency
    * MuScA efficiency