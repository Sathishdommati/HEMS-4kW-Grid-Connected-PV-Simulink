# HEMS – 4 kW Grid-Connected Solar PV System (MATLAB/Simulink)

Design and simulation of a 4 kW grid-connected solar PV system for a Home Energy Management System (HEMS), using a boost DC-DC converter with MPPT and a bidirectional inverter connected to the grid.

## Objective
To design and simulate a HEMS that integrates a 4 kW PV array, a 10 kWh battery energy storage system and a bidirectional grid interface, supplying a residential load of two single-phase induction motors and two lighting loads under varying grid and load conditions.

## System Specifications
| Component | Specification |
|---|---|
| PV array | 4 kW, 10 series × 2 parallel modules of 200 W |
| PV voltage / current (STC) | Vmp = 264 V, Imp = 15.16 A |
| DC-DC converter | Boost converter, switching frequency 25 kHz |
| MPPT method | Fixed (constant) voltage method |
| Inverter | Bidirectional DC-AC inverter |
| Grid | 100 V, 50 Hz, ±10% voltage variation |
| Load | Induction motors 3.0 kW + 3.5 kW, lighting 0.2 kW + 0.5 kW |

## Block Diagram
PV Array → DC-DC Converter (with MPPT) → DC-AC Inverter → Filter → Grid

## Boost Converter Design Summary
| Parameter | Value |
|---|---|
| Load resistance (Ro) | 707.12 Ω |
| Duty cycle at MPP (Dmp) | 0.84 |
| Duty cycle at worst condition (Dmpw) | 0.36 |
| Output voltage at MPP (Vo) | 1650 V |
| Input capacitor (Ci) | 3.71 mF |
| Output capacitor (Co) | 47.5 µF |
| Inductor (L) | 8.15 mH |

## Results
Simulation plots of the PV array output, DC-DC converter output and inverter/grid waveforms are in the `plots` folder.

## Repository Contents
- `model/` – Simulink model files
- `plots/` – Simulation result screenshots
- `docs/` – Project presentation (PDF)

## How to Run
1. Open MATLAB and Simulink (version used: R2023a).
2. Open the `.slx` file from the `model` folder.
3. Click **Run** and view the results in the Scope blocks.

## Future Work
- Battery energy storage system with BMS (state-of-charge control)
- Load-side analysis with induction motor transients
- Comparison of Perturb & Observe and Incremental Conductance MPPT

## Team
B.Tech EEE, Anurag University – Renewable Energy Technology 
- MD. Maaz
- D. Sathish Kumar
- CH. Hemanth Kumar
- snehith 
  
