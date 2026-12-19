# RISC-V Based Configurable MAC Array Accelerator on FPGA

A configurable Multiply-Accumulate (MAC) accelerator integrated with a PicoRV32 RISC-V processor and implemented on the PYNQ-Z2 FPGA board using Verilog HDL.

## 1. Project Overview

This project implements a RISC-V-based hardware acceleration system that performs Multiply-Accumulate operations using a configurable array of processing units.

The system integrates the PicoRV32 RISC-V processor with a custom MAC accelerator through a memory-mapped peripheral interface. The accelerator supports multiple operating modes, allowing different numbers of MAC units to be activated depending on the selected configuration.

The operating mode is selected using onboard switches on the PYNQ-Z2 FPGA board. The design includes clock and reset logic, a MAC controller, configurable computation units, and LED-based hardware output indication.

## 2. Key Features

- PicoRV32 RISC-V processor integration.
- Custom MAC accelerator implemented in Verilog HDL.
- Configurable MAC array supporting 16, 64, and 256 active MAC units.
- Memory-mapped peripheral interface.
- Hardware switch-based mode selection.
- LED-based hardware output indication.
- RTL simulation using Icarus Verilog.
- Waveform analysis using GTKWave.
- FPGA synthesis, implementation, and bitstream generation using Vivado.

## 3. Hardware Platform and Software Tools

| Component | Details |
|---|---|
| FPGA board | PYNQ-Z2 |
| FPGA device | XC7Z020CLG400-1 |
| Processor | PicoRV32 RISC-V |
| HDL | Verilog |
| FPGA design software | Xilinx Vivado 2025.2.1 |
| RTL simulator | Icarus Verilog |
| Waveform viewer | GTKWave |
| Board interface | Onboard switches and LEDs |

## 4. System Architecture

The system consists of the following functional blocks:

1. **PicoRV32 processor:** Provides the RISC-V processing core.
2. **Memory-mapped interface:** Enables communication between the processor and the MAC peripheral.
3. **MAC peripheral:** Handles accelerator register access and computation results.
4. **MAC controller:** Controls the operation of the configurable MAC array.
5. **MAC array:** Contains the Multiply-Accumulate processing units.
6. **Mode selection logic:** Synchronizes and interprets the physical switch inputs.
7. **Output interface:** Provides computation result indication through onboard LEDs.

### Architecture Diagram

```mermaid
flowchart TD
    A["PYNQ-Z2 FPGA Board"]
    B["Clock and Reset"]
    C["Switch Inputs SW[1:0]"]
    D["Mode Selection Logic"]
    E["PicoRV32 RISC-V Processor"]
    F["Memory-Mapped Interface"]
    G["MAC Peripheral"]
    H["MAC Controller"]
    I["Configurable MAC Array"]
    J["Computation Results"]
    K["LED Output"]

    A --> B
    A --> C
    B --> D
    C --> D
    D --> E
    E <--> F
    F <--> G
    D --> H
    G --> H
    H --> I
    I --> J
    J --> G
    J --> K
```

## 5. Operating Modes

The accelerator supports three primary operating configurations.

| Switch configuration | Mode | Active MAC units |
|---|---|---:|
| 00 | LOW | 16 |
| 01 | MEDIUM | 64 |
| 10 | HIGH | 256 |
| 11 | Additional hardware-observed configuration | See hardware observations |

The number of active MAC units increases with the selected operating mode, allowing the design to demonstrate scalable parallel computation.

## 6. Repository Structure

```text
riscv-mac-array-accelerator/
│
├── README.md
│
├── docs/
│   ├── PROCEDURE.md
│   ├── EXECUTION.md
│   └── utilization_check.rpt
│
├── rtl/
│   ├── mac_array.v
│   ├── mac_controller.v
│   ├── mac_peripheral.v
│   ├── mac_unit.v
│   ├── pynq_mac_top.v
│   └── riscv_mac_system.v
│
├── processor/
│   └── picorv32/
│
├── constraints/
│
├── simulation/
│
└── testbench/
```

The structure above describes the principal project components. Additional files and generated Vivado outputs may be present in their respective directories.

## 7. Verification and Experimental Results

The design was verified through RTL simulation and hardware testing on the PYNQ-Z2 FPGA board.

### 7.1 Simulation Results

The following results were observed during simulation:

| Mode | Result 0 | Result 1 | Result 2 | Result 3 |
|---|---:|---:|---:|---:|
| LOW | 30 | 0 | 0 | 0 |
| MEDIUM | 30 | 14 | 0 | 0 |
| HIGH | 30 | 14 | 10 | 105 |

The simulation verified the mode-dependent computation behavior and the corresponding result outputs.

### 7.2 Hardware Verification

The synthesized design was implemented on the PYNQ-Z2 FPGA board.

Hardware verification involved:

- Programming the generated FPGA bitstream.
- Selecting operating modes using onboard switches.
- Observing LED output behavior.
- Checking the response of the accelerator to different switch configurations.

The hardware observations included all four switch combinations.

### 7.3 FPGA Resource Utilization

The Vivado utilization report is available at:

`docs/utilization_check.rpt`

It provides the synthesized FPGA resource utilization information.

### 7.4 Verification Evidence

Add the following evidence as it becomes available:

- RTL simulation waveform screenshots.
- Vivado synthesis and implementation reports.
- FPGA hardware photographs showing switch configurations.
- Hardware output observations.

## 8. Installation and Requirements

### Required Software

1. Xilinx Vivado 2025.2.1.
2. Icarus Verilog.
3. GTKWave.
4. Git.
5. Windows Command Prompt or a compatible terminal.

### Hardware Requirements

- PYNQ-Z2 FPGA development board.
- Compatible 12 V, 2.5 A power adapter.
- USB programming connection.
- Computer with Vivado installed.

Exact versions of Icarus Verilog and GTKWave should be recorded from the installed systems.

## 9. Documentation

Detailed project documentation is provided in the `docs/` directory.

| Document | Description |
|---|---|
| `PROCEDURE.md` | Design methodology, algorithm, architecture, and step-by-step operation |
| `EXECUTION.md` | Installation, simulation, Vivado implementation, and hardware execution |
| `utilization_check.rpt` | FPGA resource utilization report |

## 10. Future Improvements

- Performance and resource utilization optimization.
- More extensive hardware verification.
- Integration with additional RISC-V software workloads.
- Improved MAC array scalability.
- Further optimization of the processor-accelerator interface.

## Author

**MD Furqan Savanur**  
**Uday U M**
**Tanushri B**
**Niharika**
B.E. Electronics and Communication Engineering  
KLE Technological University
