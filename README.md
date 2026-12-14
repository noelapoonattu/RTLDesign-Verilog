# RTL Design Portfolio | Verilog HDL

## Overview

A collection of Verilog HDL-based RTL design projects covering digital logic design, arithmetic circuits, memory architectures, FIFO implementations, combinational and sequential logic, and functional verification.

The repository demonstrates fundamental RTL design principles through modular hardware implementations, simulation-based verification, and testbench development.

Projects range from basic digital building blocks to parameterized memory architectures and synchronous data buffering systems.

## Technical Focus Areas

- Verilog HDL and RTL Design
- Combinational and Sequential Logic Design
- Arithmetic and Logical Circuit Design
- SRAM and Memory Architecture
- Synchronous FIFO Design
- Finite State Machines (FSMs)
- Encoders and Decoders
- Counters and Shift Registers
- Linear Feedback Shift Registers (LFSRs)
- Parameterized RTL Development
- Register Transfer Logic
- Digital Datapath Design
- Functional Verification and Debugging
- RTL Simulation using ModelSim

## RTL Design Projects

### 1. Single-Port SRAM

A 64×8 Single-Port SRAM modeled in Verilog, supporting synchronous read and write operations.

**Features:**
- 64 memory locations with 8-bit data width
- 6-bit address interface
- Synchronous read/write operations
- Memory enable and write-enable control
- Tri-state output behavior
- Output register reset functionality

**Concepts Demonstrated:**
- SRAM Architecture
- Memory Array Modeling
- Address Decoding
- Sequential Memory Access
- RTL Memory Design

### 2. Dual-Port SRAM

A parameterized Dual-Port SRAM supporting independent memory access through two ports.

**Features:**
- Configurable address and data widths
- Independent Port A and Port B interfaces
- Concurrent read/write operations
- Shared memory array architecture
- Same-address access handling
- Synchronous memory operations

**Concepts Demonstrated:**
- Dual-Port Memory Architecture
- Concurrent Memory Access
- Parameterized RTL
- Memory Access Control
- Read/Write Collision Scenarios

### 3. Synchronous FIFO

An 8-entry synchronous FIFO designed for sequential data buffering within a single clock domain.

**Features:**
- 8×4-bit memory architecture
- Read and write pointer management
- FIFO occupancy counter
- Full and empty flag generation
- Simultaneous read/write support
- Circular buffer organization

**Concepts Demonstrated:**
- FIFO Architecture
- Pointer-Based Memory Management
- Occupancy Tracking
- Flow Control
- Sequential Logic Design

### 4. Half Adder

A single-bit Half Adder implemented using combinational Verilog RTL.

**Features:**
- XOR-based Sum generation
- AND-based Carry generation
- Single-bit binary arithmetic
- Gate-level Boolean expressions

**Concepts Demonstrated:**
- Combinational Logic
- Binary Arithmetic
- Arithmetic Datapath Fundamentals
- Boolean Logic Implementation

### 5. 3-to-8 Decoder

An enable-controlled 3-to-8 binary decoder generating one-hot outputs.

**Features:**
- 3-bit binary input decoding
- 8-bit one-hot output
- Active-high enable control
- Case-based combinational logic
- Synthesizable Verilog implementation

**Concepts Demonstrated:**
- Combinational Logic Design
- One-Hot Encoding
- Address Decoding
- Control Signal Generation

### 6. Fibonacci Series

Verilog implementation of Fibonacci sequence computation using recursive and iterative automatic functions.

**Features:**
- Recursive Fibonacci calculation
- Iterative Fibonacci calculation
- Automatic function declarations
- Integer arithmetic
- Procedural loop implementation
- Simulation-based computation

**Concepts Demonstrated:**
- Verilog Functions
- Recursive Algorithms
- Iterative Algorithms
- Behavioral Modeling
- Procedural Programming

**Note:** This project demonstrates simulation-oriented behavioral modeling rather than a clocked, synthesizable Fibonacci hardware architecture.

## Additional Digital Design Areas

The repository may be extended with:

- Arithmetic Logic Units (ALUs)
- Full Adders and Carry Look-Ahead Adders
- Priority Encoders
- Multiplexers and Demultiplexers
- Up/Down Counters
- Shift Registers
- Linear Feedback Shift Registers
- FSM-Based Controllers
- Register Files

## Verilog Design Concepts

### Combinational Logic
- Boolean Logic Implementation
- Arithmetic Circuits
- Encoders and Decoders
- Multiplexing Logic
- Continuous Assignments
- Case-Based Logic Design

### Sequential Logic
- Clock-Driven Registers
- Synchronous Memory Access
- Reset and Enable Control
- Counter Architectures
- FIFO Pointer Management
- Sequential Data Storage

### Memory Architecture
- Single-Port SRAM
- Dual-Port SRAM
- Memory Array Declaration
- Address and Data Width Parameterization
- Concurrent Memory Access
- Read/Write Control Logic
- Memory Collision Handling

### FIFO Architecture
- Circular Buffer Organization
- Read and Write Pointers
- Occupancy Counter
- Full/Empty Flag Generation
- Simultaneous Read/Write Operations
- Data Buffering and Flow Control

## Functional Verification

The repository includes Verilog testbenches for exercising RTL functionality through directed simulation.

### Verification Techniques
- Clock and Reset Stimulus Generation
- Directed Functional Testing
- Read/Write Transaction Testing
- Memory Access Verification
- FIFO Status Monitoring
- Randomized Input Stimulus
- Boundary-Condition Testing
- Waveform-Based Debugging
- Simulation Logging using $monitor and $display

### Simulation Environment

- HDL: Verilog HDL
- Simulator: ModelSim
- Verification Approach: Directed Functional Simulation
- Debugging: Waveform Analysis and Simulation Logs

## Repository Organization

RTLDesign-Verilog/
├── Single_Port_SRAM/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Dual_Port_SRAM/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Synchronous_FIFO/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Half_Adder/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Decoder_3to8/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Fibonacci/
│   └── rtl/
│
└── README.md

## Design and Verification Status

The repository contains Verilog RTL implementations and simulation testbenches.

The current verification approach primarily uses directed stimulus, simulation monitoring, and waveform inspection.

Several designs are being refined to improve:

- Functional Correctness
- Memory Collision Handling
- FIFO Boundary Conditions
- Parameterized RTL Design
- Automated Result Checking
- Synthesis Compatibility
- Testbench Coverage

Comprehensive verification, synthesis results, and timing closure are not yet claimed.
