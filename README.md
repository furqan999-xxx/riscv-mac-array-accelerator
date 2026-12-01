# RISC-V Based Configurable MAC Array Accelerator on FPGA

A configurable Multiply-Accumulate (MAC) accelerator integrated with a RISC-V processor and implemented on the PYNQ-Z2 FPGA board using Verilog HDL.

## Project Overview

This project implements a RISC-V based hardware acceleration system designed to perform Multiply-Accumulate operations using configurable processing resources.

The system integrates the PicoRV32 RISC-V processor with a custom MAC accelerator through a memory-mapped interface. Different operating modes can be selected using onboard switches, allowing the accelerator configuration to be changed dynamically.

## Key Features

- PicoRV32 RISC-V processor integration
- Custom MAC accelerator designed using Verilog HDL
- Configurable operating modes
- Memory-mapped peripheral interface
- Switch-based mode selection
- LED-based hardware output indication
- RTL simulation and FPGA implementation

## Hardware Platform and Tools

| Component | Details |
|---|---|
| FPGA Board | PYNQ-Z2 |
| FPGA Device | XC7Z020CLG400-1 |
| Processor | PicoRV32 RISC-V |
| Hardware Description Language | Verilog HDL |
| Design Tool | Xilinx Vivado |
| Simulation | Icarus Verilog |
| Waveform Analysis | GTKWave |

## Operating Modes

The accelerator supports three configurations:

| Mode | Active MAC Units |
|---|---:|
| LOW (00) | 16 |
| MEDIUM (01) | 64 |
| HIGH (10) | 256 |

The fourth switch combination (11) is also included in the hardware mode-selection observations.

## System Architecture

The system consists of:
1. PicoRV32 processor
2. Memory-mapped MAC peripheral
3. MAC controller
4. Configurable MAC computation units
5. Switch-based mode selection logic
6. LED output interface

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




## Verification and Results

The design was verified through RTL simulation and hardware testing on the PYNQ-Z2 FPGA board.

Simulation verified the configurable MAC modes and computation outputs.

### Simulation Results

| Mode | Result 0 | Result 1 | Result 2 | Result 3 |
|---|---:|---:|---:|---:|
| LOW | 30 | 0 | 0 | 0 |
| MEDIUM | 30 | 14 | 0 | 0 |
| HIGH | 30 | 14 | 10 | 105 |

### Hardware Testing

The design was programmed onto the PYNQ-Z2 FPGA board. Onboard switches were used to select operating modes, and LEDs were observed to verify hardware response.

Screenshots of simulation waveforms and FPGA hardware testing will be added here.

## Repository Structure

The RTL source files, testbenches, simulation evidence, and project documentation will be organized here.

## Future Improvements

- Performance and resource utilization analysis
- More extensive hardware verification
- Integration with additional RISC-V software workloads
- Further optimization of the MAC architecture

## Author

**MD Furqan Savanur**  
B.E. Electronics and Communication Engineering  
KLE Technological University
