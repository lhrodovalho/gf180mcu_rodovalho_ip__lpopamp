# GF180mcu rail-to-rail I/O general purpose operational amplifier

## Circuit description:
The proposed circuit is a rail-to-rail input/output class AB general purpose amplifier designed for Global Foundries 180 nm process technology. The circuit should performance should pass the specifications shown in the following table:

| Parameter                           | Min | Typical | Max      | Unit   | Notes                                     |
| ----------------------------------- | --- | ------- | -------- | ------ | ----------------------------------------- |
| Operating Temperature               | -40 |      25 |       85 |     °C |                                           |
| Load Resistance                     |   5 |         |          |   kOhm |                                           |
| Load Capacitance                    |     |         |       50 |     pF |                                           |
| Total Harmonic Distortion.          |     |     0.1 |      0.5 |      % | At nominal output power                   |
| Signal-to-Noise Ratio               |  90 |     100 |      110 |     dB |                                           |
| Output Voltage Swing                | 100 |         | avdd-100 |     mV | At 5 kOhms maximum load                   |
| Output Voltage Swing.               |  10 |         |  avdd-10 |     mV | At 50 kOhms load                          |
| Power Consumption (Enabled)         |     |         |      1.8 |     mA | At 5 kOhms maximum load                   |
| Power Consumption (No load)         |     |     150 |      200 |     uA |                                           |
| Power Consumption (Disabled).       |     |       1 |       10 |     nA |                                           |
| PSRR (Power Supply Rejection Ratio) |  45 |      70 |          |     dB |                                           |
| CMRR (Common mode Rejection Ratio)  |  60 |     100 |          |     dB |                                           |
| Gain Bandwidth Product.             | 1.0 |     1.6 |          |    MHz |                                           |
| Open loop gain                      |  85 |     100 |          |     dB |                                           |
| Phase margin                        |  55 |      65 |          |      ° |                                           |
| Wakeup time (ena transition 0 to 1) |     |     600 |          |     ns |                                           |
| Common-mode input voltage           |   0 |         |     avdd |      V | Rail-to-rail operation                    |
| Equivalent Input Noise              |     |         |       30 | nV/√Hz | At 4kOhms maximum load, measured at 10kHz |


## Circuit pinout:

| Pinout | Pin name                         | Use         |
| ------ | -------------------------------- | ----------- |
| avdd   | analog power                     | 3.0-5.5V    |
| avss   | analog ground                    |             |
| en     | enable                           | avdd domain |
| ib     | bandgap-controlled current bias  | 4.25u       |
| inm    | negative input                   |             |
| inp    | positive input                   |             |
| out    | output voltage                   |             |

## Circuit architecture:
The chosen operational amplifier topology is based on the class AB amplifier published in [1], designed for the SkyWater 130 nm process. The main difference is that the proposed amplifier will use a double gate-driven differential pair, as in the original article by Hogervorst in 1994 [2].

## Simulation and characterization

This project simulation and characterization (AC only) is partially run with [CACE](https://github.com/efabless/cace). Its simulation configuration files can be found at the [CACE folder](macros/lpopamp/verification/cace).

- [Documentation](macros/lpopamp/verification/cace/_docs/lpopamp.md)
- [Characterization](macros/lpopamp/verification/cace/_docs/lpopamp_pex.md)

Additional testbenches (DC and transient) and schematics can be found at [Xschem folder](macro/lpopamp/verification/cace/_docs/lpopamp.md).

## References
[1]: Rodovalho, Luis Henrique, Cesar Ramos Rodrigues, and Orazio Aiello. "Rail-to-rail input/output bulk driven class AB operational amplifier with improved composite transistors." Analog Integrated Circuits and Signal Processing (2023): 1-13. DOI: https://doi.org/10.1007/s10470-023-02160-0
[2]: Hogervorst, Ron, et al. "A compact power-efficient 3 V CMOS rail-to-rail input/output operational amplifier for VLSI cell libraries." IEEE journal of solid-state circuits 29.12 (1994): 1505-1513. DOI: https://doi.org/10.1109/ISSCC.1994.344656
