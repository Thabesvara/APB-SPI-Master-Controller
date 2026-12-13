# APB-to-SPI Master Controller

A Verilog-based design of an **Advanced Peripheral Bus (APB) to Serial Peripheral Interface (SPI) Master Controller**. The project integrates an APB slave interface with SPI clock generation, serial data transfer, and slave-selection control.

## Project Overview

The APB interface allows a processor or bus master to configure and communicate with the SPI controller through memory-mapped registers. The SPI controller handles serial data transmission and reception using configurable SPI operating parameters.

### Key Features

- APB-based register interface.
- SPI master controller architecture.
- Programmable SPI baud-rate configuration.
- Configurable clock polarity (CPOL) and clock phase (CPHA).
- Support for MSB-first and LSB-first data ordering.
- 8-bit serial data transmission and reception.
- Slave-selection and transfer-control logic.
- Interrupt request output.
- Modular RTL architecture.

## Architecture

The design is divided into five functional Verilog modules.

| Module | Description |
|---|---|
| `apb_slave_interface` | Handles APB transactions, register access, and SPI configuration. |
| `baudrate_generator` | Generates the SPI serial clock and timing signals based on the configured baud-rate parameters. |
| `shift_register` | Handles serial-to-parallel reception and parallel-to-serial transmission. |
| `slave_control_select` | Controls SPI transfer operation and slave-select signal generation. |
| `top_module` | Integrates all functional modules into the complete APB-to-SPI controller. |

## Repository Structure

```text
APB-SPI-Master-Controller/
│
├── rtl/
│   ├── api_inter.v
│   ├── br.v
│   ├── shift.v
│   ├── sl.v
│   └── top.v
│
├── testbench/
│   └── top_tb.v
│
├── sim/
│   └── api_spi/
│       ├── api_spi.xise
│       └── simulation project files
│
├── lint/
│   ├── Makefile
│   ├── vc_lint.tcl
│   └── reports/
│       ├── report_lint_apb_slave_interface.txt
│       ├── report_lint_baudrate_generator.txt
│       ├── report_lint_shift_register.txt
│       ├── report_lint_slave_control_select.txt
│       └── report_lint_top_module.txt
│
├── synthesis/
│   ├── lab2.tcl
│   └── netlist/
│       ├── apb_slave_interface_netlist.v
│       ├── baud_rate_generator_netlist.v
│       ├── shift_register_netlist.v
│       ├── slave_control_select_netlist.v
│       └── top_module_netlist.v
│
├── docs/
│   └── images/
│       ├── APB transactions1.png
│       ├── APB transactions2.png
│       ├── Overview waveform1.png
│       ├── Overview waveform2.png
│       └── SPI transfer.png
│
├── .gitignore
└── README.md
```

## RTL Interface

### APB Interface

| Signal | Description |
|---|---|
| `pclk` | APB clock |
| `presetn` | Active-low reset |
| `paddr_i[2:0]` | APB address |
| `pwrite_i` | APB write control |
| `psel_i` | APB peripheral select |
| `penable_i` | APB enable |
| `pwdata_i[7:0]` | APB write data |
| `prdata_o[7:0]` | APB read data |
| `pready_o` | APB transfer ready |
| `pslverr_o` | APB error indication |

### SPI Interface

| Signal | Description |
|---|---|
| `mosi_o` | Master Out Slave In |
| `miso_i` | Master In Slave Out |
| `sclk_o` | SPI serial clock |
| `ss_o` | Slave select |

Additional outputs include the SPI interrupt request.

## Simulation

The project includes a Verilog testbench:

```text
testbench/top_tb.v
```

The Xilinx ISE project is available at:

```text
sim/api_spi/api_spi.xise
```

The project was configured for the Spartan-3 FPGA family.

**Target device configuration:**

- FPGA Family: Spartan-3
- Device: XC3S50
- Package: PQ208
- Speed Grade: -5

Open the `.xise` project in Xilinx ISE and use its simulation environment to inspect the testbench and run the behavioral simulation.

## Simulation Results

The APB-to-SPI Master Controller was simulated using QuestaSim. The following waveforms illustrate the APB transactions and SPI communication.

### 1. Complete APB-to-SPI Waveform

The overview waveforms show the APB and SPI interface signals during the simulation.

**Overview Waveform 1**

![Overview Waveform 1](docs/images/Overview%20waveform1.png)

**Overview Waveform 2**

![Overview Waveform 2](docs/images/Overview%20waveform2.png)

### 2. APB Write and Read Transactions

The following waveforms demonstrate APB write and read operations, including address, control, write data, read data, and ready signals.

**APB Transactions 1**

![APB Transactions 1](docs/images/APB%20transactions1.png)

**APB Transactions 2**

![APB Transactions 2](docs/images/APB%20transactions2.png)

### 3. SPI Master Data Transfer

The waveform illustrates SPI communication through the slave-select signal, serial clock, MOSI, and MISO signals.

![SPI Transfer](docs/images/SPI%20transfer.png)

## Lint Analysis

The project includes a lint setup and individual reports for the five RTL modules.

The lint configuration uses Synopsys VC Static through the provided Makefile.

```bash
cd lint
make help
make lint
```

Running lint requires the appropriate licensed tool installation and the `VC_STATIC_HOME` environment variable.

The reports are included for reference; review their findings before treating the design as lint-clean.

## Synthesis

The synthesis script is available at:

```text
synthesis/lab2.tcl
```

The script describes a synthesis flow involving:

1. Design removal and library configuration.
2. Verilog analysis.
3. Top-level elaboration.
4. Design linking and checking.
5. Logic synthesis.
6. Verilog netlist generation.

The repository also contains generated netlists under `synthesis/netlist/`.

**Tool dependency:** The original synthesis flow references a Synopsys standard-cell library (`lsi_10k.db`). This proprietary library is not included in the repository. Running the flow requires an appropriate licensed synthesis environment and compatible library setup.

## Tools and Technologies

- Verilog HDL
- QuestaSim
- Xilinx ISE Design Suite
- Synopsys VC Static
- Synopsys Design Compiler synthesis flow
- Linux

## Project Objective

The objective of this project is to design a modular APB-to-SPI master controller using Verilog HDL, with separate functional blocks for bus interfacing, clock generation, serial data handling, and transfer control.

The project provides practical experience in RTL design, digital system integration, bus interfacing, serial communication, lint analysis, and synthesis workflows.

---

**Note:** This repository contains the RTL implementation, testbench, project configuration, QuestaSim simulation waveforms, lint reports, synthesis script, and generated netlists. Tool-specific execution may require licensed software and external technology libraries.
