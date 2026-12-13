# Parameterized Synchronous FIFO Buffer in Verilog

A parameterized, synthesizable Synchronous First-In, First-Out (FIFO) memory buffer implemented in Verilog HDL and verified using Icarus Verilog on EDA Playground.

## Overview
A Synchronous FIFO buffers data between two digital modules operating on the same clock domain (`clk`), ensuring data integrity when burst write speeds differ from read speeds. This design uses a circular ring-buffer memory array, automatic pointer wrap-around, and an item counter to generate `full` and `empty` status flags while preventing overflow and underflow.

## Parameters

| **Parameter** | **Default** | **Description** |
| :--- | :--- | :--- |
| `DATA_WIDTH` | `8` | Bit-width of each stored data word |
| `DEPTH` | `16` | Total number of memory slots (must be a power of 2) |
| `ADDR_WIDTH` | `$clog2(DEPTH)` | Locked internal localparam (`4` bits for depth `16`) |

## Pin Description

| **Signal** | **Direction** | **Width** | **Description** |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1-bit | System clock (positive-edge triggered) |
| `rst` | Input | 1-bit | Active-high synchronous reset |
| `wr_en` | Input | 1-bit | Write enable (`1`: write `data_in` when not full) |
| `rd_en` | Input | 1-bit | Read enable (`1`: read `data_out` when not empty) |
| `data_in` | Input | `DATA_WIDTH` | Parallel input data bus |
| `data_out` | Output | `DATA_WIDTH` | Registered parallel output data bus |
| `full` | Output | 1-bit | High (`1`) when all `DEPTH` locations are occupied |
| `empty` | Output | 1-bit | High (`1`) when zero locations are occupied |

## Architecture & Design Highlights
* **Circular Buffer Memory:** Implemented as a register array (`reg [DATA_WIDTH-1:0] MEM [0:DEPTH-1]`) addressed by `wr_ptr` and `rd_ptr`.
* **Overflow & Underflow Protection:** Internal gating (`valid_wr = wr_en && !full` and `valid_rd = rd_en && !empty`) blocks illegal writes when full and illegal reads when empty.
* **Accurate Status Tracking:** A `(ADDR_WIDTH + 1)`-bit counter (`count`) tracks stored entries from `0` to `DEPTH`, cleanly handling simultaneous read and write operations (`{valid_wr, valid_rd} == 2'b11`) without altering `count`.

## Simulation & Verification
The design was verified using a testbench (`tb_sync_fifo.v`) covering:
1. **FIFO Ordering (First-In, First-Out):** Wrote sequential values (`10, 20, 30, 40`) and verified they exited `data_out` in the exact same order.
2. **Empty Flag Transition:** Verified `empty` de-asserts on the first write and re-asserts once all entries are read.
3. **Full Flag & Overflow Protection:** Filled all `16` locations (`100` to `115`) and verified `full` asserts when `count == 16`.
4. **Simultaneous Read & Write:** Verified concurrent read and write operations at full capacity preserve buffer count and data integrity.

### Simulation Waveform
![Simulation Waveform](<img width="1332" height="406" alt="sync_fifo_waveform jpeg" src="https://github.com/user-attachments/assets/7c24a675-63b3-492e-941a-b1ed3b64d698" />
)

## Files in Repository
* `SYNCHRONOUS_FIFO_RTL.v` – Synthesizable parameterized Synchronous FIFO RTL design
* `tb_sync_fifo.v` – Self-driven testbench covering burst write/read, full/empty boundaries, and simultaneous access
* `sync_fifo_waveform.png` – EPWave simulation waveform screenshot
