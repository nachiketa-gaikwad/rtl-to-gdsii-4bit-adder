# 4-Bit Adder: RTL to GDSII

**A registered 4-bit adder taken from Verilog to a routed 32 nm layout with Synopsys tools.**

Verilog · Design Compiler · IC Compiler II · SAED 32 nm educational library · 1 GHz clock constraint

| Result | Value |
|---|---|
| Functional check | **512 / 512** input combinations correct (Vivado XSim) |
| Clock constraint | 1.00 ns (1 GHz), with 0.30 ns setup and 0.10 ns hold uncertainty |
| Setup and hold violations after routing | **0 / 0** |
| Routing | **0 DRC violations, 0 open nets**, 57 nets |
| Standard cells | 44, of which 14 are flip-flops |
| Cell area | 161.64 µm² |
| Still open | 9 max-transition violations |

![Placed layout with power grid in IC Compiler II](results/images/icc2_layout.jpg)

## The problem

Working Verilog is not yet a chip. It has to become real gates that meet timing, sit legally in rows, receive power and a clock, and connect without shorts or opens. This project takes a small design through every one of those steps, so each stage can be seen and checked.

## Design

Inputs `A`, `B` and `C_in` are registered, added, and registered again, so a result appears two clock edges after its inputs. The registers give the tools real register-to-register paths to time.

## Flow

```mermaid
flowchart LR
  A["Verilog RTL"] --> B["Simulation"] --> C["Synthesis"] --> D["Floorplan"] --> E["Power grid"] --> F["Placement"] --> G["Clock tree"] --> H["Routing"] --> I["GDSII, SPEF, netlist"]
```

| Stage | What happens | File |
|---|---|---|
| RTL | Describes the adder and its registers | [full_adder.v](rtl/full_adder.v) |
| Simulation | Tries all 512 input combinations and checks each result | [tb_exhaustive.v](tb/tb_exhaustive.v) |
| Constraints | Sets the 1 ns clock, I/O delays, uncertainty and transition limits | [full_adder.sdc](constraints/full_adder.sdc) |
| Synthesis | Maps the RTL to library gates with `compile_ultra` | [run_dc.tcl](scripts/dc/run_dc.tcl) |
| Floorplan | Sets the core shape and pin positions. The script also holds other shapes tried as exercises | [floorplan.tcl](scripts/icc2/floorplan.tcl) |
| Power grid | Builds M7/M8 rings, an M6–M8 mesh and M1 cell rails | [power_planning.tcl](scripts/icc2/power_planning.tcl) |
| Placement | Places and legalizes the cells | [placement.tcl](scripts/icc2/placement.tcl) |
| Clock tree | Builds the clock with concurrent clock and data optimization | [clock.tcl](scripts/icc2/clock.tcl) |
| Routing | Global, track and detail routing, then `route_opt` | [route.tcl](scripts/icc2/route.tcl) |

## Results

Slack in nanoseconds against the 1 ns clock:

| Path group | After placement | After clock-tree optimization |
|---|---:|---:|
| Input to register | 0.06 | 0.086 |
| Register to output | 0.12 | 0.085 |
| Register to register | 0.39 | 0.371 |

After routing, the tool's summary shows zero setup and hold violations. The figures come from the [ICC2 log excerpts](results/icc2_qor_excerpts.txt). The [synthesized](results/full_adder.mapped.v) and [routed](results/full_adder.routed.v) netlists are included.

## Run it

The simulation needs only Vivado:

```bash
xvlog rtl/full_adder.v tb/tb_exhaustive.v
xelab tb_exhaustive -s t -timescale 1ns/1ps -override_timeunit -override_timeprecision
xsim t -R
```

The physical flow needs licensed Synopsys tools and the SAED 32 nm library. The scripts use the lab's original folder names, so adjust the paths first.

## Limitations

- Nine max-transition violations remain.
- PrimeTime sign-off scripts are included, but no sign-off reports were saved, so no sign-off timing is claimed.
- Antenna checking was not active, and there is no separate LVS or foundry DRC run.

## Not included

The SAED 32 nm library, the ICC2 database, the GDSII file and Synopsys setup scripts are left out because they contain licensed material.
