v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Level shifter transient testbench} 470 -1720 0 0 1.2 1.2 {}
N 540 -840 580 -840 {lab=a}
N 540 -780 580 -780 {lab=vddhi}
N 540 -760 580 -760 {lab=vddlo}
N 540 -740 580 -740 {lab=vss}
N 760 -840 800 -840 {lab=q}
N 760 -820 800 -820 {lab=b}
C {devices/code_shown.sym} 1200 -1070 0 0 {name=NGSPICE
simulator=ngspice
only_toplevel=false
value="
.include /foss/designs/gf180mcu_rodovalho_ip__lpopamp/macros/lvlshifter/verification/cace/netlist/schematic/lvlshifter.spice

* Simulation control
.option gmin=1e-12
.option cshunt=1e-15
.option method=Gear
.param xtstart = 0
.param xtend   = \{xper\}
.param xtstep  = \{xper/100\}
.tran \{xtstep\} \{xtend\} \{xtstart\}

.save v(a) v(q)
.control
  run
  let dv = v(a)-(vq)

  meas tran vos find dv at=1.5u

  wrdata /foss/designs/gf180mcu_rodovalho_ip__lpopamp/macros/lvlshifter/verification/cace/_runs/RUN_2026-12-01_13-05-12/parameters/tran_params/run_0/tb_lvlshifter_tran_0.data v(a) v(q)

.endc
"}
C {title-3.sym} 0 0 0 0 {name=l67 author="Luis Henrique Rodovalho" rev=1.0 lock=true}
C {devices/code_shown.sym} 1200 -1320 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.include $\{PDK_ROOT\}/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib sm141064.ngspice typical

* no monte carlo
.param   sw_stat_global = 0   sw_stat_mismatch = 0

.temp 27
"}
C {lvlshifter.sym} 580 -720 0 0 {name=xdut}
C {lab_wire.sym} 540 -840 0 0 {name=p2 sig_type=std_logic lab=a}
C {lab_wire.sym} 540 -780 0 0 {name=p3 sig_type=std_logic lab=vddhi}
C {lab_wire.sym} 540 -760 0 0 {name=p4 sig_type=std_logic lab=vddlo}
C {lab_wire.sym} 540 -740 0 0 {name=p5 sig_type=std_logic lab=vss}
C {lab_wire.sym} 800 -840 0 1 {name=p6 sig_type=std_logic lab=q}
C {lab_wire.sym} 800 -820 0 1 {name=p7 sig_type=std_logic lab=b}
C {devices/code_shown.sym} 510 -1320 0 0 {name=PARAMS only_toplevel=true
format="tcleval( @value )"
value="
* Simulation parameters
.param xavdd = 5.0
.param xdvdd = 3.0
.param xavss = 0

.param xvhi  = \{xdvdd\}
.param xvlo  = \{0\}
.param xper  = \{1u\}
.param xtdel = \{0\}
.param xtr   = \{xper/2\}
.param xpw   = \{1f\}
"}
C {devices/code_shown.sym} 510 -1050 0 0 {name=SOURCES only_toplevel=true
format="tcleval( @value )"
value="
v_vss   GND vss 0
v_vddhi vddhi avss dc \{xavdd\} 
v_vddlo vddlo avss dc \{xdvdd\} 
v_a a avss pulse(\{xvlo\} \{xvhi\} \{xtdel\} \{xtr\} \{xtr\} \{xpw\} \{xper\})
"}
