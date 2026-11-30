# MIPS Design Using VHDL — Phase I

A VHDL-based implementation of a simplified MIPS datapath, developed as part of the Computer Architecture course at the Faculty of Engineering, Ain Shams University.

Phase I focuses on designing and integrating a **32-bit Register File** and a **32-bit Arithmetic Logic Unit (ALU)** to support a selected set of MIPS R-type instructions.

## Project Overview

The design is composed of the following main components:

- **Register File:** A 32 × 32-bit register bank with two independent read ports and one synchronous write port.
- **ALU:** A 32-bit arithmetic and logic unit supporting six operations.
- **Top-Level MIPS Datapath:** Integrates the Register File and ALU to execute the supported operations.

The project also uses supporting VHDL modules for register storage, address decoding, multiplexing, and shared type definitions.

## Supported Instructions

The ALU supports the following MIPS R-type instructions:

| Instruction | Operation | ALU Control |
|---|---|---|
| `AND` | Bitwise AND | `0000` |
| `OR` | Bitwise OR | `0001` |
| `ADD` | Addition | `0010` |
| `SUB` | Subtraction | `0110` |
| `NOR` | Bitwise NOR | `1100` |
| `SLT` | Signed Set on Less Than | `0111` |

All supported instructions use the standard MIPS R-type format:

```text
 31       26 25      21 20      16 15      11 10       6 5        0
+-----------+----------+----------+----------+----------+----------+
|  opcode   |    rs    |    rt    |    rd    |  shamt   |  funct   |
+-----------+----------+----------+----------+----------+----------+
```

## System Architecture

### 1. Register File

The Register File provides the storage and data-access functionality required by the datapath.

**Features:**
- 32 registers, each 32 bits wide.
- Two independent combinational read ports.
- One synchronous write port.
- Register `$0` is protected and always contains zero.
- Register initialization provides predefined values for simulation and verification.

The instruction fields `rs` and `rt` select the two source registers, while `rd` identifies the destination register.

### 2. Supporting Register File Components

The Register File design uses the following supporting modules:

| Component | Description |
|---|---|
| `Register32` | 32-bit register component with clock and enable control. |
| `Decoder5_32_EN` | 5-to-32 decoder with enable input, used to select the destination register. |
| `mux32_5` | 32-to-1 multiplexer with a 5-bit select input, used for register read selection. |
| `myPackage` | Shared VHDL package containing common type definitions, including the register array type. |

### 3. Arithmetic Logic Unit (ALU)

The ALU performs arithmetic and logical operations on two 32-bit operands received from the Register File.

The operation is selected using a 4-bit `aluoperation` control input.

**Outputs:**
- `aluout`: The 32-bit result of the selected operation.
- `zero`: Asserted when the ALU result is equal to zero.

### 4. Top-Level MIPS Datapath

The top-level `MIPS` module connects the Register File and ALU.

The datapath operates as follows:

1. The instruction provides the source and destination register addresses.
2. The Register File reads the two source operands.
3. The ALU receives the operands and performs the operation selected by `aluoperation`.
4. The ALU result is forwarded to the output and the Register File write-data input.
5. When `regwrite` is asserted, the result is written to the destination register on the active clock edge.

**Important:** Phase I implements the datapath and its components, not a complete MIPS processor. There is no instruction decoder or control unit; the ALU operation is selected through the external `aluoperation` input.

## Simulation and Verification

A dedicated VHDL testbench, `tb_MIPS`, is used to verify the integrated design.

The testbench covers:

- All six supported ALU operations.
- Positive and negative arithmetic operands.
- Signed comparison cases for `SLT`.
- Zero-result conditions and zero-flag behavior.
- Different bit patterns for logical operations.
- Protection of register `$0`.
- Register write-enable behavior.
- Arithmetic boundary cases using 32-bit values.

Simulation waveforms are used to inspect the instruction, ALU control signal, register-write enable, ALU result, and zero flag.

## Repository Structure

```text
MIPS-Design-Using-VHDL/
│
├── src/
│   ├── MIPS.vhd
│   ├── Register_File.vhd
│   ├── Register32.vhd
│   ├── Decoder5_32_EN.vhd
│   ├── mux32_5.vhd
│   ├── ALU.vhd
│   └── myPackage.vhd
│
├── testbench/
│   └── tb_MIPS.vhd
│
├── report/
│   └── Phase_I_Report.pdf
│
└── README.md
```

*The structure is illustrative. Adjust filenames and directories to match the actual repository.*

## Tools and Technologies

- **VHDL** — Hardware description language.
- **AMD Xilinx Vivado** — HDL design and simulation environment.
- **VHDL Testbench** — Functional verification of the integrated datapath.

## Project Scope — Phase I

This phase focuses on the implementation and verification of the Register File, ALU, and their integration into a simplified MIPS datapath.

The following features are outside the scope of Phase I:

- Program Counter (PC).
- Instruction Memory.
- Instruction Fetch and Decode stages.
- Control Unit and instruction decoder.
- Data Memory.
- Load and Store instructions.
- Branch and Jump instructions.

## Academic Information

| | |
|---|---|
| **Course** | Computer Architecture |
| **Project** | MIPS Design Using VHDL |
| **Institution** | Faculty of Engineering, Ain Shams University |
| **Phase** | Phase I |

---

**MIPS Datapath Design and Verification — Phase I**
