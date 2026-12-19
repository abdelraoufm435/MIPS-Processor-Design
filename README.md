# MIPS Design Using VHDL — Phase II

A VHDL-based implementation of a **32-bit Single-Cycle MIPS Processor**, developed as part of the Computer Architecture course at the Faculty of Engineering, Ain Shams University.

Phase II extends the initial datapath implementation into a complete processor by integrating the Program Counter (PC), Instruction Memory, Register File, ALU, Control Unit, Data Memory, and supporting components.

The processor executes instructions through an integrated datapath and control architecture, allowing instructions to be fetched, decoded, executed, and completed within a single clock cycle.

## Project Overview

The processor is designed using a modular architecture consisting of the following main components:

- **Program Counter (PC):** Maintains the address of the current instruction and updates it according to sequential execution, branches, and jumps.
- **Instruction Memory:** Stores the machine-code instructions executed by the processor.
- **Register File:** A 32 × 32-bit register bank with two independent read ports and one synchronous write port.
- **ALU:** A 32-bit Arithmetic Logic Unit supporting arithmetic, logical, and comparison operations.
- **Control Unit:** Generates the control signals required to coordinate instruction execution.
- **Data Memory:** Provides storage for data accessed by load and store instructions.
- **Supporting Components:** Multiplexers, sign and zero extension units, adders, and branch/jump logic used to construct the processor datapath.

## Supported Instructions

The processor is designed to support the following instruction categories:

### 1. Arithmetic and Logical Instructions

| Instruction | Description |
|---|---|
| `ADD` | Adds two registers. |
| `SUB` | Subtracts two registers. |
| `SLT` | Signed set on less than. |
| `AND` | Bitwise AND. |
| `OR` | Bitwise OR. |
| `XOR` | Bitwise XOR. |
| `NOR` | Bitwise NOR. |

### 2. Immediate Instructions

| Instruction | Description |
|---|---|
| `ADDI` | Adds a sign-extended immediate value. |
| `SLTI` | Signed comparison with an immediate value. |
| `ANDI` | Bitwise AND with a zero-extended immediate. |
| `ORI` | Bitwise OR with a zero-extended immediate. |
| `XORI` | Bitwise XOR with a zero-extended immediate. |

### 3. Memory Instructions

| Instruction | Description |
|---|---|
| `LW` | Loads a word from Data Memory into a register. |
| `SW` | Stores a register value into Data Memory. |
| `LWR` | Loads a word using the implemented right-oriented memory operation. |

### 4. Branch Instructions

| Instruction | Description |
|---|---|
| `BEQ` | Branches when two registers are equal. |
| `BNE` | Branches when two registers are not equal. |
| `BLT` | Branches when one signed register value is less than another. |
| `BLE` | Branches when one signed register value is less than or equal to another. |
| `BGT` | Branches when one signed register value is greater than another. |
| `BGE` | Branches when one signed register value is greater than or equal to another. |

### 5. Jump Instructions

| Instruction | Description |
|---|---|
| `J` | Unconditional jump. |
| `JAL` | Jump and link. |
| `JR` | Jump to an address stored in a register. |
| `JALR` | Jump to a register address and link. |
| `JM` | Memory-based jump operation. |
| `JALM` | Memory-based jump and link operation. |

*Note: The instruction list describes the intended processor instruction set. The final supported-instruction list should be checked against the completed Control Unit, Datapath, and simulation results.*

## System Architecture

### 1. Program Counter (PC)

The Program Counter maintains the address of the instruction currently being executed.

**Features:**
- 32-bit instruction address.
- Sequential instruction execution.
- Support for asynchronous reset.
- Next-address selection for sequential execution, branches, and jumps.

The PC is updated on the active clock edge and supplies the address used by Instruction Memory.

### 2. Instruction Memory

Instruction Memory stores the machine-code program executed by the processor.

**Features:**
- 256 words of 32-bit instruction storage.
- Word-aligned instruction addressing.
- Instruction selection using address bits `9 downto 2`.
- Preinitialized with the Phase II test program.

The instruction address is supplied by the Program Counter, and the corresponding 32-bit instruction is provided to the datapath and control logic.

### 3. Register File

The Register File provides the processor's general-purpose register storage.

**Features:**
- 32 registers, each 32 bits wide.
- Two independent combinational read ports.
- One synchronous write port.
- Register `$0` is protected and always contains zero.
- Register initialization supports simulation and verification.

The instruction fields select the source and destination registers according to the instruction format.

### 4. Arithmetic Logic Unit (ALU)

The ALU performs arithmetic, logical, and comparison operations on 32-bit operands.

The operation is selected through the ALU control signals generated by the control logic.

**Operations include:**
- Arithmetic: ADD and SUB.
- Logical: AND, OR, XOR, and NOR.
- Comparison: SLT and the operations required for conditional branching.

The ALU provides the calculated result and zero-condition information to the datapath.

### 5. Control Unit

The Control Unit coordinates the execution of instructions by generating the required control signals.

It interprets the instruction opcode and, where necessary, the function field to determine the appropriate datapath behavior.

Control signals coordinate:
- Register write operations.
- ALU operation selection.
- Immediate operand selection.
- Memory read and write operations.
- Write-back data selection.
- Branch conditions.
- Jump operations.
- Next-PC selection.

### 6. Data Memory

Data Memory provides storage for values accessed by load and store instructions.

**Features:**
- 256 words of 32-bit data storage.
- Word-aligned addressing.
- Address indexing using bits `9 downto 2`.
- Synchronous memory writes.
- Read and write functionality for supported memory instructions.

### 7. Supporting Datapath Components

The processor uses additional components to connect the main modules and implement instruction execution.

These include:

| Component | Purpose |
|---|---|
| Multiplexers | Select between alternative datapath inputs. |
| Sign Extension | Extends signed immediate values to 32 bits. |
| Zero Extension | Extends logical immediate values to 32 bits. |
| Adders | Calculate sequential and branch addresses. |
| Branch Logic | Determines whether a conditional branch is taken. |
| Jump Logic | Calculates or selects jump destinations. |
| Write-Back Logic | Selects the value written into the Register File. |

## Instruction Execution

The processor follows a single-cycle execution architecture.

The general instruction execution process consists of:

1. **Instruction Fetch:** The Program Counter supplies the address to Instruction Memory, which returns the corresponding instruction.
2. **Instruction Decode:** The Control Unit interprets the instruction and generates the required control signals.
3. **Register Read:** The Register File provides the required source operands.
4. **Execution:** The ALU performs the requested arithmetic, logical, or comparison operation.
5. **Memory Access:** Load and store instructions access Data Memory when required.
6. **Write Back:** The selected result is written into the destination register when register writing is enabled.
7. **PC Update:** The next instruction address is selected according to sequential execution, branching, or jumping.

All these operations are integrated into a single-cycle datapath.

## Phase II Simulation Program

A dedicated test program is stored in Instruction Memory to verify the integrated processor.

The program exercises multiple instruction categories, including:

- Immediate arithmetic.
- Register-to-register arithmetic.
- Logical operations.
- Conditional branches.
- Signed comparisons.
- Load and store operations.
- Jump operations.

The test program is initialized using machine-code hexadecimal instructions at word-aligned addresses.

### Expected Results

The following values are expected after successful execution of the Phase II test program:

| Register / Memory Location | Expected Value |
|---|---:|
| `$2` | `7` |
| `$3` | `12` |
| `$4` | `1` |
| `$5` | `11` |
| `$7` | `7` |
| `DataMemory[80]` | `7` |
| `DataMemory[84]` | `7` |

These values provide reference checkpoints for verifying instruction execution, register updates, and memory operations.

## Simulation and Verification

The processor is developed and simulated using VHDL.

Verification focuses on the correct integration and interaction of the processor components.

The verification process includes:

- Sequential instruction fetching.
- Correct instruction decoding.
- Register read and write operations.
- Arithmetic and logical execution.
- Immediate value handling.
- Conditional branch decisions.
- Jump address selection.
- Data Memory read and write operations.
- Correct write-back behavior.
- Program Counter updates.

Simulation waveforms can be used to inspect the PC, instruction, control signals, ALU operands, ALU result, register write data, memory addresses, and memory contents.

## Tools and Technologies

- **VHDL:** Hardware Description Language used to implement the processor.
- **AMD Xilinx Vivado:** HDL design, compilation, and simulation environment.
- **VHDL Testbenches:** Functional verification of individual components and the integrated processor.

## Project Scope

Phase II extends the initial Phase I datapath into a more complete single-cycle MIPS processor.

The implementation focuses on integrating instruction fetching, decoding, execution, memory access, and write-back functionality.

## Academic Information

| | |
|---|---|
| **Course** | Computer Architecture |
| **Project** | MIPS Design Using VHDL |
| **Institution** | Faculty of Engineering, Ain Shams University |
| **Phase** | Phase II |
| **Architecture** | 32-bit Single-Cycle MIPS Processor |

---

**MIPS Processor Design and Verification — Phase II**