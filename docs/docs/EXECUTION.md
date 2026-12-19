# Execution Guide
## RISC-V Based Configurable MAC Array Accelerator

## 1. Overview

This document provides instructions for setting up, simulating, synthesizing, and testing the RISC-V-based configurable MAC array accelerator.

The project targets the PYNQ-Z2 FPGA development board.

## 2. Required Environment

### Hardware Requirements

- PYNQ-Z2 FPGA development board.
- Compatible 12 V, 2.5 A power adapter.
- USB programming connection.
- Computer running Windows.

### Software Requirements

| Software | Purpose |
|---|---|
| Xilinx Vivado 2025.2.1 | RTL synthesis, implementation and bitstream generation |
| Icarus Verilog | RTL simulation |
| GTKWave | Simulation waveform analysis |
| Git | Repository cloning and version control |
| Windows Command Prompt | Command-line execution |

The exact installed versions of Icarus Verilog and GTKWave should be checked locally.

## 3. Installation and Setup

### Step 1: Install Git

Install Git for Windows and verify the installation:

```cmd
git --version
```

### Step 2: Install Icarus Verilog

Install Icarus Verilog and ensure its executable directory is added to the Windows PATH.

Verify:

```cmd
iverilog -V
```

### Step 3: Install GTKWave

Install GTKWave and verify that it can be launched.

Example:

```cmd
gtkwave --version
```

### Step 4: Install Vivado

Install Xilinx Vivado 2025.2.1 with support for the Zynq-7000 device family.

Verify that Vivado is accessible:

```cmd
vivado -version
```

## 4. Clone the Repository

Open Windows Command Prompt.

Navigate to the desired project directory and execute:

```cmd
git clone https://github.com/furqan999-xxx/riscv-mac-array-accelerator.git
```

Enter the repository:

```cmd
cd riscv-mac-array-accelerator
```

Inspect the project files:

```cmd
dir
```

## 5. RTL Simulation Using Icarus Verilog

### Step 1: Locate the Testbench

Navigate to the testbench directory:

```cmd
cd testbench
```

List available Verilog files:

```cmd
dir *.v
```

Identify the testbench corresponding to the required simulation.

### Step 2: Compile the Design

Icarus Verilog requires the relevant RTL source files and testbench to be included during compilation.

General compilation format:

```cmd
iverilog -g2012 -o simulation.out <RTL_SOURCE_FILES> <TESTBENCH_FILE>
```

Replace the placeholders with the actual files and their relative paths from the current working directory.

### Step 3: Execute the Simulation

```cmd
vvp simulation.out
```

Observe the simulation output in the terminal.

### Step 4: Generate Waveform Data

If the testbench contains VCD waveform generation using `$dumpfile` and `$dumpvars`, the simulation will generate the specified waveform file.

For example:

```verilog
$dumpfile("simulation.vcd");
$dumpvars(0, testbench);
```

### Step 5: View Waveforms

Open the generated VCD file:

```cmd
gtkwave simulation.vcd
```

Inspect relevant signals, including:

- Clock and reset.
- Mode selection.
- Processor memory interface.
- MAC controller signals.
- MAC computation outputs.
- Peripheral result registers.

Note: The exact testbench name, source-file list, and waveform filename must match the files present in the repository.

## 6. FPGA Implementation Using Vivado

### Step 1: Open the Vivado Project

Locate the existing Vivado project file:

`RISC_V_MAC_PYNQ.xpr`

Open Vivado and select:

**File → Open Project**

Navigate to the project directory and open the `.xpr` file.

### Step 2: Verify the Target Device

Confirm that the target FPGA device is:

`xc7z020clg400-1`

Confirm that the PYNQ-Z2 board definition is available and that the project constraints are included.

### Step 3: Run Synthesis

In the Vivado Flow Navigator:

1. Select Run Synthesis.
2. Wait for synthesis to complete.
3. Review the synthesis messages.
4. Open the synthesized design and check the utilization report.

### Step 4: Run Implementation

1. Select Run Implementation.
2. Wait for implementation to complete.
3. Review timing and resource utilization reports.
4. Confirm that implementation completes successfully.

### Step 5: Generate Bitstream

Select:

**Generate Bitstream**

Wait for bitstream generation to complete successfully.

The generated `.bit` file is used to configure the FPGA.

## 7. PYNQ-Z2 Hardware Execution

### Step 1: Prepare the Board

- Connect the PYNQ-Z2 board to the compatible power supply.
- Verify the board power configuration.
- Connect the board to the computer using the USB programming connection.

### Step 2: Program the FPGA

1. Open Vivado Hardware Manager.
2. Select Open Target.
3. Select Auto Connect.
4. Detect the FPGA device.
5. Select Program Device.
6. Browse to the generated bitstream.
7. Program the FPGA.

### Step 3: Select Operating Modes

Use the onboard switches to select the accelerator configuration.

| Switch input | Operating mode | Active MAC units |
|---|---|---:|
| 00 | LOW | 16 |
| 01 | MEDIUM | 64 |
| 10 | HIGH | 256 |
| 11 | Additional configuration | Hardware-observed separately |

### Step 4: Observe Hardware Outputs

Observe the onboard LED response for each switch configuration.

Record the hardware observations separately from RTL simulation results.

## 8. Expected Simulation Results

The following results were obtained during RTL simulation:

| Mode | Result 0 | Result 1 | Result 2 | Result 3 |
|---|---:|---:|---:|---:|
| LOW | 30 | 0 | 0 | 0 |
| MEDIUM | 30 | 14 | 0 | 0 |
| HIGH | 30 | 14 | 10 | 105 |

### Peripheral Register Verification

The following values were observed during peripheral verification:

| Address | Expected value |
|---|---:|
| 0x10000040 | 30 |
| 0x10000044 | 20 |
| 0x10000048 | 150 |
| 0x1000004C | 0 |

These are separate verification observations; they should not be treated as the mode-wise simulation table.

## 9. FPGA Resource Utilization

The Vivado utilization report is available at:

`docs/utilization_check.rpt`

Open the report to inspect the FPGA resource utilization.

The report can be used to evaluate the hardware resources consumed by the accelerator implementation.

## 10. Troubleshooting

| Problem | Suggested action |
|---|---|
| `iverilog` command not recognized | Check installation and Windows PATH |
| GTKWave does not open | Verify GTKWave installation and executable path |
| Simulation compilation errors | Check RTL source-file paths and module dependencies |
| Missing testbench | Verify the contents of the testbench directory |
| Vivado cannot locate the board | Check PYNQ-Z2 board definition installation |
| Synthesis errors | Inspect the Vivado synthesis messages |
| Implementation errors | Review timing, constraints and implementation reports |
| FPGA programming failure | Check board power, USB connection and selected device |

## 11. Reproducibility Checklist

Before considering the experiment complete, verify the following:

- [ ] Repository cloned successfully.
- [ ] Required software installed.
- [ ] Correct RTL source files identified.
- [ ] Testbench compiled successfully.
- [ ] Simulation executed successfully.
- [ ] Expected simulation outputs observed.
- [ ] VCD waveform generated and inspected.
- [ ] Vivado project opened successfully.
- [ ] Synthesis completed.
- [ ] Implementation completed.
- [ ] Bitstream generated.
- [ ] PYNQ-Z2 programmed successfully.
- [ ] Hardware switch configurations tested.
- [ ] Results and experimental evidence recorded.

## 12. Conclusion

Following this guide allows users to set up the development environment, reproduce RTL simulations, implement the accelerator using Vivado, and test the design on the PYNQ-Z2 FPGA platform.
