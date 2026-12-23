# Assignment 2 — Register Analyzer

## 1. Project Overview

This project demonstrates fundamental x86-64 assembly
language concepts using NASM and SASM.

The program covers register organization, addressing modes,
processor flags, and bitwise operations. The results were
verified using the SASM debugger.

## 2. Register Organization

General-purpose registers are used to store data, perform
calculations, and access memory.

### Register Sizes

| Register | Size |
|---|---|
| RAX | 64 bits |
| EAX | 32 bits |
| AX | 16 bits |
| AH | 8 bits |
| AL | 8 bits |

AL represents the lowest 8 bits of RAX.
AH represents bits 8–15, while AX represents the lowest
16 bits and EAX represents the lowest 32 bits.

Writing to AL or AX preserves the remaining bits.
Writing to EAX automatically clears the upper 32 bits
of RAX, eliminating dependencies on their previous values.

The same relationships apply to RBX, RCX, and RDX
and their smaller subregisters.

### Register Experiment Results

| Instruction | RAX Value |
|---|---|
| mov rax, 0x123456789ABCDEF0 | 0x123456789ABCDEF0 |
| mov al, 0x55 | 0x123456789ABCDE55 |
| mov ax, 0x1122 | 0x123456789ABC1122 |
| mov eax, 0xAABBCCDD | 0x00000000AABBCCDD |

### Special-Purpose Registers

| Register | Purpose |
|---|---|
| RIP | Address of the next instruction |
| RSP | Stack pointer |
| RBP | Base pointer, commonly used for stack frames |
| RFLAGS | Stores processor status and control flags |
| CS | Code segment |
| DS | Data segment |
| SS | Stack segment |
| ES | Extra segment |

RIP changes automatically as instructions are executed.
During sequential execution, it advances by the size
of the current machine instruction.

## 3. Addressing Modes

The program demonstrates the following addressing modes:

- Register addressing: copies data between registers.
- Immediate addressing: uses a constant value.
- Direct memory addressing: accesses memory using a label.
- Register indirect addressing: uses an address stored
  in a register.
- Based-indexed addressing: combines a base address
  with an index and scale.
- Displacement addressing: adds a constant byte offset
  to an address.

The effective address is calculated as:

Base + Index * Scale + Displacement

The array contains five 64-bit integers.
Each element occupies 8 bytes, so the index must
be multiplied by 8.

### Memory Access Results

| Operation | Result |
|---|---|
| Direct memory access | 10 |
| Register indirect access | 10 |
| Based-indexed access | 30 |
| Second element | 20 |
| Third element | 30 |
| Fifth element | 50 |

## 4. Processor Flags

The RFLAGS register contains flags that reflect
the processor's state and arithmetic results.

- ZF (Zero Flag): set when the result is zero.
- CF (Carry Flag): indicates an unsigned carry or borrow.
- SF (Sign Flag): reflects the most significant result bit.
- OF (Overflow Flag): indicates signed arithmetic overflow.

### Experiment Results

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 | 0x80 | 0 | 0 | 1 | 1 |

CF detects unsigned carry or borrow, while OF detects
when a signed result exceeds its representable range.

## 5. Bitwise Operations

Bitwise instructions operate on individual bits.

- AND: returns 1 when both bits are 1.
- OR: returns 1 when at least one bit is 1.
- XOR: returns 1 when the bits are different.
- NOT: inverts every bit.

### Experiment Results

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 0x3C | 0x0F | 0x0C |
| OR | 0x3C | 0x0F | 0x3F |
| XOR | 0x3C | 0x0F | 0x33 |
| NOT | 0x3C | — | 0xC3 |

### Binary Representation

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 |
| OR | 00111100 | 00001111 | 00111111 |
| XOR | 00111100 | 00001111 | 00110011 |
| NOT | 00111100 | — | 11000011 |

The NOT instruction does not modify processor flags.

## 6. Compilation and Execution

### Environment

- Windows
- SASM IDE
- NASM assembler
- x86-64 architecture
- GDB debugger

### Instructions

1. Open src/register_analyzer.asm in SASM.
2. Select NASM and x64 in the settings.
3. Build the program.
4. Run the program.
5. Use the debugger and breakpoints to inspect
   registers, memory, and processor flags.

## 7. Reflection

During this assignment, I learned how different
register sizes are related and how modifying smaller
registers affects larger ones. I also learned how
addressing modes provide access to array elements
by calculating memory addresses.

I gained a better understanding of processor flags,
signed overflow, unsigned carry, and bitwise operations.
One challenge was managing breakpoints in the debugger.
I resolved this by using labels and disabling
unnecessary breakpoints.
