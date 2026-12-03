
# CACE Summary for lpopamp

**netlist source**: pex

|      Parameter       |         Tool         |     Result      | Min Limit  |  Min Value   | Typ Target |  Typ Value   | Max Limit  |  Max Value   |  Status  |
| :------------------- | :------------------- | :-------------- | ---------: | -----------: | ---------: | -----------: | ---------: | -----------: | :------: |
| vos                  | ngspice              | vos                  |           -5 mV |  -1.101 mV |         0 mV |   2.051 mV |         5 mV |   4.221 mV |   Pass ✅    |
| idd                  | ngspice              | idd                  |          100 uA | 112.699 uA |       150 uA | 149.495 uA |       200 uA | 192.193 uA |   Pass ✅    |
| av                   | ngspice              | av0p1hz              |           80 dB |  85.076 dB |        90 dB |  98.316 dB |          any | 145.150 dB |   Pass ✅    |
| cmrr                 | ngspice              | cmrr0p1hz            |           60 dB |  87.620 dB |          any |  99.494 dB |          any | 127.146 dB |   Pass ✅    |
| psrr                 | ngspice              | psrr0p1hz            |           45 dB |  49.034 dB |          any |  73.333 dB |          any |  96.798 dB |   Pass ✅    |
| gbw                  | ngspice              | gbw                  |         1 megHz | 1.036 megHz |          any | 1.631 megHz |          any | 2.419 megHz |   Pass ✅    |
| pm                   | ngspice              | pm                   |       55 degree | 58.491 degree |          any | 64.357 degree |          any | 68.992 degree |   Pass ✅    |


## Plots
