# lpopamp

- Description: Low power operational amplifier macro for GF180mcu
- PDK: gf180mcuD

## Authorship

- Designer: Luis Henrique Rodovalho
- Company: NaN
- Created: December 1, 2026
- License: Apache-2.0 WITH SHL-2.1
- Last modified: None

## Pins

- inm
  + Description: Inverting input
  + Type: signal
  + Direction: input
- inp
  + Description: Non-inverting input
  + Type: signal
  + Direction: input
- out
  + Description: Output
  + Type: signal
  + Direction: inout
- avdd
  + Description: Analog voltage supply
  + Type: power
  + Direction: inout
  + Vmin: 3.0
  + Vmax: 5.5
- avss
  + Description: Analog ground
  + Type: ground
  + Direction: inout
- vsub
  + Description: Substrate input
  + Type: ground
  + Direction: inout
- en
  + Description: Enable
  + Type: signal
  + Direction: input
- ib
  + Description: Bising current
  + Type: signal
  + Direction: inout

## Default Conditions

- vdd
  + Description: Analog power supply voltage
  + Display: VDD
  + Unit: V
  + Typical: 5.0
- ib
  + Description: Biasing current
  + Display: IB
  + Unit: A
  + Typical: 4.25u
- cl
  + Description: Capacitive load
  + Display: CL
  + Unit: F
  + Typical: 50p
- rl
  + Description: Capacitive load
  + Display: RL
  + Unit: Ohm
  + Typical: 5k
- corner_mos
  + Description: Process corner MOSFET
  + Display: Corner MOSFET
  + Typical: typical
- corner_cap
  + Description: Process corner CAP
  + Display: Corner CAP
  + Typical: typical
- temp
  + Description: Ambient temperature
  + Display: Temperature
  + Unit: °C
  + Typical: 27

## Symbol

![Symbol of lpopamp](lpopamp_symbol.svg)

## Schematic

![Schematic of lpopamp](lpopamp_schematic.svg)

## Layout

![Layout of lpopamp with white background](lpopamp_w.png)
![Layout of lpopamp with black background](lpopamp_b.png)
