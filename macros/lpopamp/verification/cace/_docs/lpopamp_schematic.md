
# CACE Summary for lpopamp

**netlist source**: schematic

|      Parameter       |         Tool         |     Result      | Min Limit  |  Min Value   | Typ Target |  Typ Value   | Max Limit  |  Max Value   |  Status  |
| :------------------- | :------------------- | :-------------- | ---------: | -----------: | ---------: | -----------: | ---------: | -----------: | :------: |
| vos                  | ngspice              | vos                  |           -5 mV |   2.067 mV |         0 mV |   2.067 mV |         5 mV |   2.067 mV |   Pass ✅    |
| idd                  | ngspice              | idd                  |          140 uA | 145.078 uA |       150 uA | 145.078 uA |       200 uA | 145.078 uA |   Pass ✅    |
| av                   | ngspice              | av0p1hz              |           80 dB |  98.530 dB |        90 dB |  98.530 dB |          any |  98.530 dB |   Pass ✅    |
| cmrr                 | ngspice              | cmrr0p1hz            |           60 dB |  99.263 dB |          any |  99.263 dB |          any |  99.263 dB |   Pass ✅    |
| cmrr                 | ngspice              | psrr0p1hz            |           60 dB |  74.087 dB |          any |  74.087 dB |          any |  74.087 dB |   Pass ✅    |
| gbw                  | ngspice              | gbw                  |         1 megHz | 1.646 megHz |          any | 1.646 megHz |          any | 1.646 megHz |   Pass ✅    |
| pm                   | ngspice              | pm                   |       55 degree | 65.566 degree |          any | 65.566 degree |          any | 65.566 degree |   Pass ✅    |


## Plots
