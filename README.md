# I2C Memory Verification using SystemVerilog & UVM

A complete UVM-based verification environment developed for a custom I2C Memory controller written in SystemVerilog. The project verifies the DUT using constrained-random stimulus, functional coverage, directed tests, assertions (SVA), and a self-checking scoreboard.

---

## Project Overview

This project demonstrates an industry-style Design Verification flow using UVM.

The verification environment includes:

- Class-based UVM testbench
- Constrained-random stimulus generation
- Functional coverage using a UVM Subscriber
- Directed sequences for coverage closure
- Self-checking scoreboard
- SystemVerilog Assertions (SVA)
- Protocol monitoring
- Coverage-driven verification methodology

---

## DUT Features

The DUT implements a simplified I2C Memory Controller supporting:

- Memory Reset
- Memory Write
- Memory Read
- 128 x 8-bit memory
- Transaction completion through `done`
- Address and data transfer over an I2C-style interface

---

## Verification Architecture

```
                 +------------------+
                 |      Test        |
                 +---------+--------+
                           |
                    Starts Sequences
                           |
                 +---------v--------+
                 |    Sequencer     |
                 +---------+--------+
                           |
                 +---------v--------+
                 |      Driver      |
                 +---------+--------+
                           |
                 +---------v--------+
                 |       DUT        |
                 +---------+--------+
                           |
                 +---------v--------+
                 |     Monitor      |
                 +----+--------+----+
                      |        |
          +-----------+        +------------+
          |                             |
+---------v---------+          +---------v---------+
| Functional Coverage|          |   Scoreboard     |
|   (Subscriber)     |          | Self Checking    |
+--------------------+          +------------------+
```

---

## Verification Components

- Transaction
- Driver
- Monitor
- Sequencer
- Agent
- Environment
- Scoreboard
- Functional Coverage Subscriber
- Assertions
- Directed Sequences
- Test

---

## Functional Coverage

Functional coverage is implemented using a dedicated **UVM Subscriber**.

### Coverpoints

| Coverpoint | Description |
|------------|-------------|
| cp_op | Operation type (Reset / Write / Read) |
| cp_addr | Address space coverage |
| cp_din | Write data patterns |
| cp_datard | Read data patterns |

### Cross Coverage

| Cross | Purpose |
|--------|----------|
| cross_wr_addr | Write operations across address bins |
| cross_rd_addr | Read operations across address bins |
| cross_addr_din | Address vs written data combinations |
| cross_addr_datard | Address vs read data combinations |

---

## Directed Tests for Coverage Closure

The following directed sequences were added to close uncovered functional coverage bins:

- Boundary Address Sequence
- Write → Read Same Address Sequence
- Overwrite Same Address Sequence
- Read Unwritten Address Sequence
- Address/Data Cross Coverage Sequence
- Special Data Pattern Sequence

Special data values verified include:

- 0x00
- 0xFF
- 0xAA
- 0x55
- 0x01
- 0x80

Boundary addresses verified include:

- Address 0
- Address 1
- Mid-range addresses
- Highest address (127)

---

## Assertions (SVA)

Assertions were implemented using a separate assertion module bound to the DUT.

Assertions verify:

- Reset behavior
- No unknown values on outputs
- Write completion
- Read completion
- Protocol stability
- Control signal correctness

---

## Results

### Functional Coverage

- Overall Functional Coverage: **100%**
- Coverpoints: **100%**
- Cross Coverage: **100%**

Coverage closure was achieved using a combination of constrained-random stimulus and targeted directed sequences.

---

## Waveform Verification

Waveforms were analyzed to verify:

- Reset operation
- Write transaction
- Read transaction
- Memory update after write
- Correct data returned during read

---

## Repository Structure

```
.
├── rtl/
│   └── i2c_mem.sv
│
├── interface/
│   └── i2c_i.sv
│
├── verification/
│   ├── transaction.sv
│   ├── driver.sv
│   ├── monitor.sv
│   ├── scoreboard.sv
│   ├── i2c_coverage.sv
│   ├── i2c_assertions.sv
│   ├── agent.sv
│   ├── env.sv
│   ├── test.sv
│   ├── i2c_pkg.sv
│   └── sequences/
│
├── reports/
│   ├── coverage_summary.pdf
│   ├── coverage_details.pdf
│   └── waveform_analysis.pdf
│
└── README.md
```

---

## Tools Used

- SystemVerilog
- UVM 1.2
- Vivado XSim
- Xilinx Functional Coverage (xcrg)

---

## Verification Methodology

- Constrained-Random Verification
- Directed Verification
- Coverage-Driven Verification
- Assertion-Based Verification
- Self-Checking Scoreboard

---


## Author

**Drumil Panchal**

Master of Science, Electrical & Computer Engineering

University of Illinois Chicago

Interested in ASIC Design Verification, UVM, SystemVerilog, Functional Verification, and RTL Design.