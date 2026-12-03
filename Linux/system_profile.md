# System Profile

## Hardware and OS Specifications

<!-- SPECS-START -->
| Component | Specification |
|-----------|---------------|
| CPU Model Name | _to be collected_ |
| CPU Cores | _to be collected_ |
| Total RAM | _to be collected_ |
| Available RAM | _to be collected_ |
| Primary Storage Size | _to be collected_ |
| Primary Storage Type | _to be collected_ |
| Operating System | _to be collected_ |
| Kernel Version | _to be collected_ |
<!-- SPECS-END -->

Commands used: `lscpu`, `free -h`, `lsblk`, `uname -a`

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**

### Binary 110101 to Decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = 53, so **110101 (binary) = 53 (decimal)**

### Why Computers Use Binary

Computers use binary because their electronic circuits can reliably distinguish two states (on/off, or high/low voltage), which map directly to 1 and 0.
