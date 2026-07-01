# 🚀 32-bit Single Cycle RISC-V Processor in Verilog HDL

A modular implementation of a 32-bit Single Cycle RISC-V Processor designed in Verilog HDL, simulated using Icarus Verilog and GTKWave, and developed in Visual Studio Code.
## 📌 Project Overview

This project presents the design and implementation of a 32-bit Single Cycle RISC-V Processor using Verilog HDL.

The processor executes an instruction completely within a single clock cycle by integrating instruction fetch, decode, execute, memory access, and write-back operations into one datapath.

The processor is developed as a modular hardware design consisting of independent Verilog modules for the Program Counter, Instruction Memory, Register File, Immediate Generator, Control Unit, ALU, Data Memory, Multiplexers, and Branch Logic.

Simulation and functional verification have been performed using Icarus Verilog and GTKWave.


### Objectives

• Learn RTL hardware design

• Understand RISC-V ISA fundamentals

• Practice modular Verilog coding

• Verify processor functionality through simulation

---

## ⭐ Features


✔ 32-bit RISC-V Architecture

✔ Single Cycle Datapath

✔ Modular RTL Design

✔ Instruction Fetch Unit

✔ Instruction Decode Unit

✔ Register File

✔ Immediate Generator

✔ ALU Control

✔ Branch Decision Logic

✔ Data Memory

✔ Write Back Path

✔ Verified using GTKWave

---

## Supported Instructions


### R-Type

- ADD
- SUB
- AND
- OR


### I-Type

- LW


### S-Type

- SW


### B-Type

- BEQ

---

## Project Structure


```text
RISC-V_SINGLECYCLE/

├── A_src
│    ├── 01_programcounter.v
│    ├── 02_InstructionMemory.v
│    ├── ...
│    └── 11_Processor.v


├── B_testbench
│    └── testbench.v


├── C_output_file


├── D_simulation
│    └── waveform.png


├── E_docs
│    ├── datapath.png
│    ├── control.png
│    ├── instruction.png
│    └── ALU_action.png


└── README.md

```
---

## 1. Program Counter (`01_programcounter.v`)

**Purpose**

Maintains the address of the instruction currently being executed and determines the next instruction fetch location.

**Functionality**

- Updates the Program Counter on every positive clock edge.
- Increments the PC by four bytes during sequential execution.
- Accepts branch target addresses for control transfer instructions.
- Supplies instruction addresses to the Instruction Memory module.

---

## 2. Instruction Memory (`02_instructionMemory.v`)

**Purpose**

Stores machine instructions and provides a continuous stream of instructions to the processor datapath.

**Functionality**

- Receives the Program Counter as an address input.
- Outputs a corresponding 32-bit instruction.
- Behaves as a read-only memory during execution.
- Supports initialization using predefined instruction values.

---

## 3. Register File (`03_RegisterFile.v`)

**Purpose**

Implements thirty-two general-purpose 32-bit registers as specified by the RISC-V ISA.

**Functionality**

- Supports two simultaneous read operations.
- Supports one synchronous write operation.
- Supplies operands to the ALU.
- Stores arithmetic, logical, and memory access results.

---

## 4. Immediate Generator (`04_immediate_gen.v`)

**Purpose**

Extracts and sign-extends immediate values from supported instruction formats.

**Functionality**

- Supports I-Type instructions.
- Supports S-Type instructions.
- Supports B-Type instructions.
- Produces properly formatted 32-bit immediate values.
- Separates immediate extraction from execution logic.

---

## 5. Control Unit (`05_controlunit.v`)

**Purpose**

Generates control signals required to coordinate datapath operations.

**Functionality**

- Decodes instruction opcodes.
- Generates RegWrite signals.
- Generates MemRead and MemWrite signals.
- Produces ALUSrc selection signals.
- Controls branch execution.
- Generates ALUOp signals.

---

## 6. Arithmetic Logic Unit (`06_alu.v`)

**Purpose**

Performs arithmetic, logical and comparison operations required during instruction execution.

**Functionality**

- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Zero flag generation
- Branch comparison operations

---

## 7. Multiplexers (`07_multiplexers.v`)

**Purpose**

Select datapath inputs according to processor control signals.

**Functionality**

- Select ALU operands.
- Select write-back data.
- Support multiple instruction formats.
- Enable efficient resource sharing.

---

## 8. Branch Address Adder (`08_adder.v`)

**Purpose**

Calculates target addresses for branch instructions.

**Functionality**

- Accepts current PC value.
- Accepts branch immediate offset.
- Produces branch destination address.
- Interfaces with PC selection logic.

---

## 9. Branch Logic (`09_ANDlogic.v`)

**Purpose**

Determines whether a conditional branch should be taken.

**Functionality**

- Receives Branch control signal.
- Receives ALU Zero flag.
- Performs logical AND operation.
- Produces BranchTaken signal.

---

## 10. Data Memory (`10_dataMemory.v`)

**Purpose**

Provides memory access capability for load and store instructions.

**Functionality**

- Supports memory read operations.
- Supports memory write operations.
- Interfaces with the ALU generated address.
- Transfers data to the write-back stage.

---

## 11. Top-Level Processor Module (`11_Processor.v`)

**Purpose**

Integrates all processor submodules into a complete single-cycle architecture.

**Functionality**

- Instantiates all functional blocks.
- Establishes datapath connections.
- Coordinates instruction execution.
- Performs fetch-to-writeback operations within a single clock cycle.

---




## Instruction Flow Analysis

---

## 1. R-Type Instructions

### Supported Instructions
```
ADD
SUB
AND
OR
```

### Datapath Activity
```
PC
│
▼
Instruction Memory
│
▼
Register File
(rs1 , rs2)
│
▼
ALU Control
(ALUOp = 10)
│
▼
MUX (ALUSrc = 0)
│
▼
ALU
(ADD / SUB / AND / OR)
│
▼
MUX (MemtoReg = 0)
│
▼
Register File
(rd)

```

### Active Control Signals
```
RegWrite = 1
ALUSrc   = 0
MemRead  = 0
MemWrite = 0
MemtoReg = 0
Branch   = 0
ALUOp    = 10
```

---
## 2. I-Type Instructions

### Supported Instructions

LW


### Datapath Activity

```text
PC
│
▼
Instruction Memory
│
▼
Register File
(rs1)
│
▼
Immediate Generator
(I-Type Immediate)
│
▼
MUX
(ALUSrc = 1)
│
▼
ALU
(Address Calculation)
│
▼
Data Memory
(Read)
│
▼
MUX
(MemtoReg = 1)
│
▼
Register File
(rd)
```

### Active Control Signals

```text
RegWrite : 1
ALUSrc   : 1
MemRead  : 1
MemWrite : 0
MemtoReg : 1
Branch   : 0
ALUOp    : 00
```

## 3. S-Type Instructions

### Supported Instructions

SW


### Datapath Activity

```text
PC
│
▼
Instruction Memory
│
▼
Register File
(rs1 , rs2)
│
▼
Immediate Generator
(S-Type Immediate)
│
▼
MUX
(ALUSrc = 1)
│
▼
ALU
(Address Calculation)
│
▼
Data Memory
(Write)
│
▼
Memory Address
← rs2
```

### Active Control Signals

```text
RegWrite : 0
ALUSrc   : 1
MemRead  : 0
MemWrite : 1
MemtoReg : X
Branch   : 0
ALUOp    : 00
```

## 4. B-Type Instructions

### Supported Instructions

BEQ


### Datapath Activity

```text
PC
|
▼
Instruction Memory
|
▼
Register File
(rs1 , rs2)
|
▼
Immediate Generator
(B-Type Immediate)
|
├──────────────► Branch Adder
│                    ▲
│                    │
▼                    │
ALU                  │
(Compare)            │
│                    │
▼                    │
Zero Flag ───────────┘
|
▼
AND Logic
(Branch & Zero)
|
▼
MUX
(Next PC Selection)
|
▼
Program Counter
```

### Active Control Signals

```text
RegWrite = 0

ALUSrc  = 0

MemRead = 0

MemWrite = 0

MemtoReg = X

Branch = 1

ALUOp = 01
```

---
# Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Git
- GitHub

---

# Future Improvements

- Support additional RISC-V instructions
- Five-stage pipelined processor
- Hazard Detection Unit
- Forwarding Unit
- Branch Prediction
- Cache Memory
- FPGA implementation

---
---

## Author

**Samit Kundu**

**B.Tech in Electronics and Telecommunication Engineering**

**Indian Institute of Engineering Science and Technology (IIEST), Shibpur**

**Email:** **samitkundu659@gmail.com**

---
