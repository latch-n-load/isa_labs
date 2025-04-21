# Logic syntheis with the Skywater 130nm library

This directory contains all the scripts that are necessary to launch the logic synthesis using the open-source Skywater 130nm PDF from Google using Synopsys Design Compiler. In particular:
- The [`read_libs.tcl`](./design_compiler/read_libs.tcl) script points to the technology libraries (`.lib` and `.db`) for the standard cells and memory macros, that are available [here](../hw/asic/tech/).
- The [`set_constraints.tcl`](./design_compiler/set_constraints.tcl) contains the definition of the clock signal for the circuit. This is set to 15nm by default, which should be relaxed enough to accomodate the critical path of the system, including your accelerator. Of course, you are free to change this value if needed.
- Finally, the [`dc_script.tcl`](./design_compiler/dc_script.tcl) contains all the commands that are needed to perform the logic synthesis in Design Compiler.

All the above scripts are automatically passed to Design Compiler by FuseSoC when launching the `asic_synthesis` target from [`GR-HEEP.core`](../GR-HEEP.core), which in turn is called by the `synthesis` target in the top-level [`makefile`](../makefile).

## Assignment

You are required to perform the logic synthesis of your entire system (GR-HEEP + your 1D convolution accelerator), verify that your RTL gets correctly synthesized, and report the obtained area and timing characteristics.

The synthesis can be launched by running the following command in the top-level directory:
```bash
make synthesis
```
> Remember that Synopsys Design Compiler (`dc_shell`) must be available in your PATH before launching the above command. Refer to the documentation from the previous laboratories to know how to correctly initialize the EDA tool.

You may modify the clock segnal definition inside [`set_constraints.tcl`](./design_compiler/set_constraints.tcl) and the commands in [`dc_script.tcl`](./design_compiler/dc_script.tcl) to try to hit the maximum frequency of your system. What is the critical path? Is it inside your accelerator or the MCU?
