# Assignment 2 — Register Analyzer

## 1. Project Overview

This project demonstrates fundamental x86-64 assembly language concepts using NASM.

The main purpose of the program is to explore processor registers, memory addressing modes, processor flags, and bitwise operations.

All implemented operations were verified using the SASM debugger and GDB commands.

## 2. Register Organization

### General-Purpose Registers

General-purpose registers are used to store data, perform arithmetic operations, and access memory.

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

Smaller registers represent different parts of the same 64-bit register.

Writing to an 8-bit or 16-bit register preserves the remaining bits. However, writing to a 32-bit register automatically clears the upper 32 bits of the corresponding 64-bit register.

This behavior simplifies processor operations by removing dependencies on the previous upper bits.

### Register Experiment Results

| Instruction | RAX Value |
|---|---|
| `mov rax, 0x123456789ABCDEF0` | `0x123456789ABCDEF0` |
| `mov al, 0x55` | `0x123456789ABCDE55` |
| `mov ax, 0x1122` | `0x123456789ABC1122` |
| `mov eax, 0xAABBCCDD` | `0x00000000AABBCCDD` |

### Special-Purpose Registers

| Register | Description |
|---|---|
| RIP | Stores the address of the next instruction |
| RSP | Points to the top of the stack |
| RBP | Commonly used as a base pointer for stack frames |
| RFLAGS | Stores processor status and control flags |
| CS | Code Segment register |
| DS | Data Segment register |
| SS | Stack Segment register |
| ES | Extra Segment register |

Special-purpose registers help control program execution.

RIP changes automatically during instruction execution. During sequential execution, it advances according to the size of each machine instruction.

RSP tracks the top of the stack, while RBP can provide a stable reference point for accessing stack data.

In 64-bit mode, the segmentation functions of CS, DS, SS, and ES are limited compared with older x86 modes.

## 3. Addressing Modes

Addressing modes determine how the processor accesses instruction operands.

### Register Addressing

Copies a value from one register to another.

```nasm
mov rax, rbx
```

### Immediate Addressing

Loads a constant directly into a register.

```nasm
mov rcx, 100
mov rdx, 0x1234
```

### Direct Memory Addressing

Accesses a value in memory using its label.

```nasm
mov rax, [numbers]
```

### Register Indirect Addressing

Uses a memory address stored inside a register.

```nasm
lea rbx, [numbers]
mov rax, [rbx]
```

LEA loads the effective address, while MOV with square brackets retrieves the value stored at that address.

### Based-Indexed Addressing

Uses a base address, an index, and a scale.

```nasm
mov rcx, 2
mov rax, [rbx + rcx*8]
```

### Displacement Addressing

Adds a constant offset to a base address.

```nasm
mov rax, [rbx + 8]
```

The effective address can be calculated using:

`Base + Index * Scale + Displacement`

- Base: starting memory address.
- Index: element position.
- Scale: multiplier applied to the index.
- Displacement: additional constant byte offset.

Each element of the declared array occupies 8 bytes because the `dq` directive is used.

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

Processor flags provide information about arithmetic results and processor state.

| Flag | Name | Description |
|---|---|---|
| ZF | Zero Flag | Set when the result is zero |
| CF | Carry Flag | Indicates an unsigned carry or borrow |
| SF | Sign Flag | Reflects the most significant bit |
| OF | Overflow Flag | Indicates signed arithmetic overflow |

### Flag Experiment Results

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

The first operation sets ZF because its result is zero.

The second operation sets CF because an unsigned borrow occurs, and SF because the most significant bit of the result is 1.

The third operation sets OF because 128 cannot be represented as a positive signed 8-bit integer. SF is also set because the resulting most significant bit is 1.

CF represents unsigned carry or borrow, while OF represents signed overflow.

## 5. Bitwise Operations

Bitwise operations work with individual bits of integer values.

- AND returns 1 when both corresponding bits are 1.
- OR returns 1 when at least one corresponding bit is 1.
- XOR returns 1 when the corresponding bits are different.
- NOT inverts every bit of the operand.

### Truth Table

| A | B | AND | OR | XOR |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 | 0 |

### Hexadecimal Results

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

Bitwise operations can be used for bit masking, setting and clearing individual bits, and manipulating binary data.

## 6. Compilation and Execution

### Development Environment

- Windows
- SASM IDE
- NASM assembler
- x86-64 architecture
- GDB debugger

### Instructions

1. Open `src/register_analyzer.asm` in SASM.
2. Select NASM as the assembler.
3. Select the x64 architecture.
4. Build the program.
5. Run the program or start debugging.
6. Use breakpoints to inspect registers and memory.

### Debugging Commands

| Command | Purpose |
|---|---|
| `info registers` | Displays register values |
| `si` | Executes one machine instruction |
| `continue` | Continues program execution |
| `break` | Creates a breakpoint |
| `disable` | Disables existing breakpoints |
| `x/i $rip` | Displays the next instruction |
| `x/gd` | Examines an 8-byte decimal value |
| `x/xb` | Examines a byte in hexadecimal format |

## 7. Program Verification

The register, memory addressing, processor flag, and bitwise operation experiments were verified using the SASM debugger.

The observed results matched the expected results.

Debugger screenshots are available in the [src directory](./src/).

## 8. Reflection

During this assignment, I learned how different register sizes are connected and how writing to smaller registers affects larger registers. I also improved my understanding of memory addresses and how array elements can be accessed using an index and byte offset.

I learned how processor flags represent arithmetic results and the difference between signed overflow and unsigned carry. Bitwise operations helped me understand how individual bits can be manipulated. One challenge was managing breakpoints during debugging, which I resolved by disabling unnecessary breakpoints and using labels.
