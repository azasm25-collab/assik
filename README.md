## Project Overview
The main goal of this project was to take a look how we work with cpu memory
In part A I declared seven variables and defined one constant
In B part i use sams with nasm assembler in x64
.data store variables.
.bss memory reservation
.text contains executable instructions.
global main make main visible 
main markthe begining of the function
In part C I invate a basic arithmetic operations
In part D I verified the result using the gdb debugger
In part E:
1. Install SASM using the installer.
2. Open Settings and select NASM as the assembler.
3. Set the architecture to x64.
4. Open `assik.asm` using Ctrl + O.
5. Build and run the program using the green Run button.
6. Use the GDB debugger to inspect registers and memory values.
Part F 
it was fun, but i prefer Python but using assembly it was a new somethink new in a last two mounth  
1 the main difference is their base and the set of digits
2 42 in decimal = 0b00101010 in binary = 0x2A in hexadecimal.
3 - Byte — 8 bits
- Word — 16 bits
- Doubleword — 32 bits
- Quadword — 64 bits
4 Signed integers can represent negative numbers, positive numbers and zero, while unsigned integers can only represent zero and positive numbers.
5 To represent a negative integer using two's complement, we invert all bits of its positive representation and then add 1.
6 x86-64 uses little-endian byte ordering for backward compatibility with earlier x86 processors. It also allows access to the least significant bytes of a number using the same memory address.
For example, qword_value = 0x1122334455667788 is stored in memory in the following order:
88 77 66 55 44 33 22 11
7 cpu register is a small, fast storage location inside the processor, while a memory location stores data in ram and is accessed using an address.
8 fills the remaining upper bits with zeros
9 mov copies data with the same siza, movzx copies value into a large register and fils with zeros
10 rip stores the address of the next instruction to execute, general temporarily store the data, addresses and the calculation
add performs addition.
sub performs subtraction.
imul performs signed integer multiplication.
div performs unsigned integer division, storing the quotient in rax and the remainder in rdx for 64-bit operands.
| Operation | Expected result | Actual result |
|---|---:|---:|
| Addition (125 + 8) | 133 | 133 |
| Subtraction (125 - 8) | 117 | 117 |
| Multiplication (125 × 8) | 1000 | 1000 |
| Division (125 / 8) | 15 | 15 |
| Remainder (125 % 8) | 5 | 5 |
| Signed addition (-37 + 8) | -29 | -29 |
