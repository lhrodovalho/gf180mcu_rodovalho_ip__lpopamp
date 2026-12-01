
# CACE Summary for lpopamp

**netlist source**: schematic

|      Parameter       |         Tool         |     Result      | Min Limit  |  Min Value   | Typ Target |  Typ Value   | Max Limit  |  Max Value   |  Status  |
| :------------------- | :------------------- | :-------------- | ---------: | -----------: | ---------: | -----------: | ---------: | -----------: | :------: |
| vos                  | ngspice              | vos                  |           -5 mV |  -1.064 mV |         0 mV |   2.040 mV |         5 mV |   4.219 mV |   Pass ✅    |
| idd                  | ngspice              | idd                  |          100 uA | 106.082 uA |       150 uA | 140.741 uA |       200 uA | 181.795 uA |   Pass ✅    |
| av                   | ngspice              | av0p1hz              |           80 dB |  85.172 dB |        90 dB |  98.528 dB |          any | 134.635 dB |   Pass ✅    |
| cmrr                 | ngspice              | cmrr0p1hz            |           60 dB |  87.524 dB |          any |  99.383 dB |          any | 124.644 dB |   Pass ✅    |
| psrr                 | ngspice              | psrr0p1hz            |           45 dB |  49.187 dB |          any |  73.559 dB |          any |  99.724 dB |   Pass ✅    |
| gbw                  | ngspice              | gbw                  |         1 megHz | 1.015 megHz |          any | 1.605 megHz |          any | 2.397 megHz |   Pass ✅    |
| pm                   | ngspice              | pm                   |       55 degree | 59.324 degree |          any | 65.301 degree |          any | 70.050 degree |   Pass ✅    |


## Plots
