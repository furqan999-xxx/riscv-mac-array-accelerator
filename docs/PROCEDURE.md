# Design Procedure and Algorithm
## RISC-V Based Configurable MAC Array Accelerator

## 1. Introduction

This document explains the design methodology and step-by-step execution of the RISC-V-based configurable MAC array accelerator implemented on the PYNQ-Z2 FPGA board.

The design combines a PicoRV32 RISC-V processor with a configurable hardware MAC accelerator. The accelerator supports multiple operating modes, enabling different numbers of MAC processing units to be activated.

## 2. Design Methodology

The project was developed through the following stages:

1. **Processor integration:** Integrating the PicoRV32 RISC-V processor into the FPGA system.
2. **MAC unit development:** Designing individual Multiply-Accumulate processing units using Verilog HDL.
3. **MAC array development:** Combining multiple MAC units into a configurable processing array.
4. **Controller development:** Implementing control logic for selecting and managing the MAC operating modes.
5. **Peripheral integration:** Connecting the MAC accelerator to the processor through a memory-mapped interface.
6. **Mode selection:** Implementing switch-based hardware configuration.
7. **Simulation:** Verifying the RTL design using Icarus Verilog.
8. **FPGA implementation:** Synthesizing, implementing, and generating the bitstream using Vivado.
9. **Hardware verification:** Testing the design on the PYNQ-Z2 FPGA board.

## 3. MAC Algorithm

A Multiply-Accumulate operation performs multiplication followed by accumulation.

The mathematical expression is:

\[
Y = \sum_{i=0}^{N-1}(A_i \times B_i)
\]

Where:

- \(A_i\) represents an input operand.
- \(B_i\) represents another input operand.
- \(N\) represents the number of operations.
- \(Y\) represents the accumulated result.

Each MAC unit performs a multiplication and adds the product to an accumulated value.

The MAC operation can be represented as:

\[
ACC_{new} = ACC_{old} + (A \times B)
\]

Multiple MAC units operate as a configurable array to support parallel computation.

## 4. Configurable MAC Array Algorithm

The accelerator supports three primary operating modes.

| Mode | Switch input | Active MAC units |
|---|---|---:|
| LOW | 00 | 16 |
| MEDIUM | 01 | 64 |
| HIGH | 10 | 256 |

The mode-selection logic determines the number of active MAC processing units.

### Algorithmic Decision

Instead of activating all available MAC units for every operating condition, the design uses configurable processing resources.

This approach demonstrates how parallel hardware resources can be scaled according to the selected operating mode.

The mode selection is performed using the physical switch inputs on the FPGA board.

## 5. Step-by-Step System Execution

### Step 1: Clock and Reset Initialization

- The FPGA system receives its input clock.
- Reset logic initializes the processor and accelerator.
- The PicoRV32 processor and peripheral logic enter their initial states.
- The board-level switch inputs are synchronized before being used by the internal logic.

### Step 2: Mode Selection

- The user selects a mode using the onboard switches.
- The switch inputs are represented by a two-bit mode signal.
- The mode-selection logic determines the selected operating configuration.
- The controller uses the mode information to determine the active MAC resources.

### Step 3: Processor Initialization

- The PicoRV32 processor begins operation after reset.
- The processor communicates with the peripheral using its memory interface.
- The accelerator peripheral is accessible through its assigned memory-mapped address region.

### Step 4: Memory-Mapped Peripheral Communication

The accelerator is connected to the processor using a memory-mapped interface.

The peripheral base address is:

`0x10000000`

The mode register is located at:

`0x10000000`

The interface enables processor-side access to the accelerator's registers.

### Step 5: MAC Controller Operation

- The MAC controller receives the operating mode.
- It determines the required active processing resources.
- It coordinates the MAC array operation.
- The selected configuration determines the active computation resources.

### Step 6: MAC Array Computation

The activated MAC units perform Multiply-Accumulate operations.

Each processing unit performs:

\[
ACC_{new} = ACC_{old} + (A \times B)
\]

The resulting computation values are transferred to the peripheral output registers.

### Step 7: Result Handling

The peripheral makes the computation results available through its output interface.

The observed result registers are located at:

| Register address | Observed value |
|---|---:|
| 0x10000040 | 30 |
| 0x10000044 | 20 |
| 0x10000048 | 150 |
| 0x1000004C | 0 |

These values represent the recorded peripheral verification observations and should not be confused with the separate mode-wise simulation result table.

### Step 8: Hardware Output

- The computation results are made available to the output interface.
- The board-level output logic provides LED indication.
- Switch configurations can be changed to observe the different hardware modes.

## 6. Processor-Accelerator Interface

The PicoRV32 processor communicates with the accelerator using a memory-mapped interface.

The interface supports:

- Address decoding.
- Read and write requests.
- Peripheral register access.
- Data transfer.
- Completion and response handling.

The peripheral occupies the accelerator address region beginning at `0x10000000`.

The processor and peripheral communicate through the memory interface signals.

## 7. Design Modules

| RTL module | Function |
|---|---|
| `mac_unit.v` | Implements an individual MAC processing unit |
| `mac_array.v` | Organizes the MAC processing resources |
| `mac_controller.v` | Controls accelerator operation and configuration |
| `mac_peripheral.v` | Provides the memory-mapped peripheral interface |
| `riscv_mac_system.v` | Integrates the processor and accelerator |
| `pynq_mac_top.v` | Top-level FPGA design and board interfaces |
| `picorv32.v` | PicoRV32 processor implementation |

## 8. Algorithmic Design Decisions

### 8.1 Configurable Parallelism

Three primary modes are provided to demonstrate different levels of parallel processing.

The number of active MAC units increases from 16 to 64 to 256.

### 8.2 Memory-Mapped Communication

A memory-mapped interface was selected to provide a structured connection between the processor and accelerator peripheral.

It allows the processor to access accelerator registers through its memory interface.

### 8.3 Hardware-Based Mode Selection

Physical switches provide a direct way to select the operating mode without requiring an external user interface.

### 8.4 Modular RTL Design

The accelerator is divided into separate functional modules.

This improves readability, testing, debugging, and future modifications.

## 9. Verification Methodology

The design was verified at two levels.

**RTL simulation:**

- Mode-dependent MAC activation.
- Peripheral register behavior.
- Computation result outputs.
- Processor and accelerator integration.

**FPGA hardware testing:**

- Bitstream programming.
- Switch-based operating mode selection.
- LED output observation.
- Hardware response verification.

## 10. Simulation Results

| Mode | Result 0 | Result 1 | Result 2 | Result 3 |
|---|---:|---:|---:|---:|
| LOW | 30 | 0 | 0 | 0 |
| MEDIUM | 30 | 14 | 0 | 0 |
| HIGH | 30 | 14 | 10 | 105 |

The results demonstrate the mode-dependent output behavior of the accelerator.

## 11. Conclusion

The project demonstrates the integration of a RISC-V processor with a configurable hardware accelerator on an FPGA platform.

The modular architecture, memory-mapped interface, and switch-based mode selection provide a practical implementation of configurable parallel MAC processing.

The design was verified using RTL simulation and hardware testing on the PYNQ-Z2 development board.
