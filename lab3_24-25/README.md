# Multichannel 1D Convolution Hardware Accelerator (`conv1d`)

## Overview

This repository contains the Register-Transfer Level (RTL) SystemVerilog design, C++ verification environment, and platform integration configuration for a **weight-stationary, multichannel 1D convolution hardware accelerator (`conv1d`)**. 

Designed as a memory-mapped peripheral compliant with the **Open Bus Interface (OBI)** protocol, the accelerator is built for seamless integration into ultra-low-power RISC-V microcontroller platforms such as **X-HEEP**. It offloads compute-intensive 1D convolutional workloads (commonly used in time-series analysis, edge audio processing, and biomedical signal inference) by executing tiled, parallel multiply-accumulate (MAC) operations directly over a dedicated local SRAM bank.

## Key Architectural Features

* **Weight-Stationary Dataflow:** Minimizes redundant weight fetches by holding filter kernels stationary across sliding input windows, computing output samples one output channel at a time while accumulating dot products across all input channels.
* **OBI-Compliant Peripheral Interface (`conv1d_obi`):** Exposes memory-mapped Control/Status Registers (`CONTROL` and `STATUS`) alongside arbitrated read/write access (`conv1d_obi_to_sram_gnt`) to an internal 512-byte (128-word) `tc_sram` scratchpad.
* **Byte-Unaligned Fetch & Alignment Unit (`fetch_align`):** Reads contiguous 32-bit packed words of 8-bit samples and weights from SRAM, performing dynamic byte-shifting and truncation to align 5-element kernel windows over 4-cycle compute windows.
* **Resource-Optimized Pipelined Datapath:** Computes 5-tap 1D convolutions using **4 parallel 8×8 signed multipliers** (sign-extended to 32 bits) and a **5-adder reduction/accumulation tree** with MUX-controlled bypass routing for the 5th tap.
* **Automated Verification & Scoreboarding:** Verified in **Verilator** via FuseSoC using a cycle-accurate C++ testbench (`conv1d_tb.cpp`) with automated golden-model data generation and an OBI transaction scoreboard (`scb`) checking 100% of output samples.

## Microarchitecture

### System Hierarchy

```text
+-----------------------------------------------------------------------------------+
|                                    conv1d_obi                                     |
|                                                                                   |
|  +-----------------------------------------------------------------------------+  |
|  |                             conv1d_control_reg                              |  |
|  |             [ config_reg (CONTROL) ]   [ status_reg (STATUS) ]              |  |
|  +-----------------------------------------------------------------------------+  |
|                                        |                                          |
|  +-----------------------------------------------------------------------------+  |
|  |                                   conv1d                                    |  |
|  |  +-----------------------------------------------------------------------+  |  |
|  |  |                         conv1d_obi_to_sram_gnt                        |  |  |
|  |  +-----------------------------------------------------------------------+  |  |
|  |         |                                                        |          |  |
|  |         v                                                        v          |  |
|  |  +--------------------+           +--------------------------------------+  |  |
|  |  | conv1d_sram_wrapper|           |             conv1d_core              |  |  |
|  |  |                    |           |  +--------------------------------+  |  |  |
|  |  |     [ tc_sram ]    |<=========>|  |     control_unit (6-State)     |  |  |  |
|  |  |    (128 x 32-bit)  |           |  +--------------------------------+  |  |  |
|  |  +--------------------+           |  +--------------+  +--------------+  |  |  |
|  |                                   |  | fetch_align  |->|  data_path   |  |  |  |
|  |                                   |  | (Word Shift) |  | (4xMUL/5xADD)|  |  |  |
|  |                                   |  +--------------+  +--------------+  |  |  |
|  |                                   +--------------------------------------+  |  |
|  +-----------------------------------------------------------------------------+  |
+-----------------------------------------------------------------------------------+
```

### Core Execution Pipeline (`conv1d_core`)

1. **Control Unit (`control_unit`):** A 6-state Finite State Machine (`IDLE` $\rightarrow$ `STATE_1` $\rightarrow$ `STATE_2` $\rightarrow$ `STATE_3` $\rightarrow$ `STATE_4` $\rightarrow$ `STATE_5`) orchestrates memory fetches, pipeline latches, address offset generation (`addr_genr`), and output write-backs.
2. **Fetch & Align (`fetch_align`):** Fetches two consecutive 32-bit input words and two consecutive 32-bit weight words across `STATE_1`–`STATE_4`, extracts the required 8-bit operands (`in_smpl1..5` and `wt_1..5`), and holds them stable for 4 clock cycles while prefetching the next words.
3. **Datapath (`data_path`):**
   * **Taps 1–4:** Computed simultaneously across 4 signed multipliers, sign-extended from 16-bit to 32-bit, summed via a 3-adder tree, and accumulated into the 32-bit output register.
   * **Tap 5:** Computed sequentially and routed via a bypass multiplexer directly into the accumulator adder before advancing to the next input channel or writing the final 32-bit output word to SRAM.

## Data Specifications & Memory Map

### Default Workload Configuration
* **Input Tensor:** 16 input channels $\times$ 128 samples/channel (8-bit signed fixed-point, tiled in chunks of 8 samples per channel).
* **Filter Kernels:** 8 output filter sets $\times$ 16 kernels/set $\times$ 5 weights/kernel (8-bit signed fixed-point).
* **Output Tensor:** 8 output channels (32-bit signed accumulated values), supporting configurable MCU-managed stride.

### Internal SRAM Layout (`128 Words × 32-bit`)

| Word Address Range | Allocation | Description |
| :--- | :--- | :--- |
| `0` – `31` | **Input Tile Buffer** | 16 channels $\times$ 8 samples (packed 4 bytes/word, 2 words/channel). |
| `64` – `83` | **Filter Kernel Buffer** | 16 kernels $\times$ 5 weights (80 bytes packed contiguously starting at configurable `kernel_start_addr`). |
| `112` – `127` | **Output Sample Buffer** | 32-bit accumulated output results written starting at configurable `out_smpl_start_addr`. |

## Control and Status Registers (CSRs)

Auto-generated via OpenTitan's `regtool.py` from `control_reg.hjson`:

### `CONTROL` Register (Offset `0x00`)

| Bits | Field | Access | Description |
| :--- | :--- | :--- | :--- |
| `28:22` | `OUT_ADDR` | R/W | Starting SRAM word address for output samples. |
| `21:15` | `KERNEL_ADDR` | R/W | Starting SRAM word address for the active filter kernel set. |
| `14:11` | `KERNEL_LEN` | R/W | Number of weights per channel kernel (e.g., `5`). |
| `10:6` | `INPUT_CH` | R/W | Number of input channels (e.g., `16`). |
| `5:1` | `TILE_SIZE` | R/W | Number of input samples loaded per channel tile (e.g., `8`). |
| `0` | `START` | R/W | Write `1` to trigger convolution execution (cleared once running). |

### `STATUS` Register (Offset `0x04`)

| Bits | Field | Access | Description |
| :--- | :--- | :--- | :--- |
| `1` | `DONE` | R/O | Asserted (`1`) when convolution completes and outputs are ready in SRAM. |
| `0` | `RUNNING` | R/O | Asserted (`1`) while the `conv1d_core` FSM is actively processing. |

## Getting Started

### Prerequisites

* **Simulation & Build Tools:** Verilator, FuseSoC, Make, and GTKWave (optional, for waveform inspection).
* **Environment:** Pre-configured X-HEEP Docker container (includes Verilator, FuseSoC, and Python dependencies out of the box).

### 1. Generate Input Stimulus & Golden Reference

Use the Makefile target to generate randomized 8-bit input sequences, filter weights, and expected 32-bit reference outputs:

```bash
make gen-data APP_PARAMS="--in_len 128 --in_ch 16 --k_len 5 --k_num 8 --stride 1 --seed 1"
```

### 2. Run RTL Simulation (Verilator + FuseSoC)

Build the FuseSoC core (`conv1d.core`) and execute the C++ OBI testbench (`conv1d_tb.cpp`):

```bash
make verilator-sim
```

#### Verification Results
The C++ testbench drives tiled OBI write/read transactions, polls the `STATUS` register / interrupt signal, and compares every hardware output against the golden model via the scoreboard (`tb_components.cpp`):

```text
[LOG] conv1d_tb.cpp:180 > [     0] Starting simulation
[OK!] tb_components.cpp:173 > [   378] SCB | OBI Received data: 0xffff7e44 (expected: 0xffff7e44)
...
[LOG] conv1d_tb.cpp:370 > [292298] End of simulation reached: terminating.
[OK!] conv1d_tb.cpp:398 > [292298] CHECKS PASSED errors: 0 (checked 992 transactions)
```

### 3. X-HEEP SoC Integration (Vendoring)

This IP is packaged with a `conv1d.vendor.hjson` manifest compatible with OpenTitan's `vendor` utility, allowing direct cloning and integration into `x-heep/hw/vendor` via `make vendor-update`.
