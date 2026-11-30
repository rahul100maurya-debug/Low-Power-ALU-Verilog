# Low-Power-ALU-Verilog

A parameterized *16-bit Low-Power Arithmetic Logic Unit (ALU)* designed in Verilog HDL with a focus on reducing dynamic switching power through *operand isolation* and *datapath sharing*.

## Key Features
- *Parameterized Bit-Width:* Defaults to 16-bit (WIDTH = 16) and can be scaled easily.
- *Operand Isolation:* Gates arithmetic operands (a_iso, b_iso) to zero during non-arithmetic operations (AND, OR, XOR, SLL, SRL) to cut unnecessary switching activity in the adder/subtractor path.
- *Shared Adder/Subtractor:* Reuses a single adder structure for addition, two's-complement subtraction, and signed less-than (SLT) comparison.
- *Status Flags:* Generates carry_out, zero, and signed overflow flags.

## Opcode Map
| Opcode | Operation | Description |
| :--- | :--- | :--- |
| 3'b000 | ADD | Unsigned/signed addition (a + b) |
| 3'b001 | SUB | Subtraction (a - b) |
| 3'b010 | AND | Bitwise AND (a & b) |
| 3'b011 | OR | Bitwise OR (a \| b) |
| 3'b100 | XOR | Bitwise XOR (a ^ b) |
| 3'b101 | SLL | Logical shift left (a << b[3:0]) |
| 3'b110 | SRL | Logical shift right (a >> b[3:0]) |
| 3'b111 | SLT | Set less than (signed a < b) |

## Repository Structure
- rtl/alu_low_power.v — Synthesizable low-power ALU RTL with operand isolation
- tb/alu_tb.v — Directed testbench covering arithmetic, logic, shift, and comparison operations

