# System Profile

## Hardware and OS Specifications

<!-- SPECS-START -->
| Component | Specification |
|-----------|---------------|
| CPU Model Name | Intel(R) Core(TM) i5-5300U CPU @ 2.30GHz |
| CPU Cores | 4 |
| Total RAM | 1.9Gi |
| Available RAM | 347Mi |
| Primary Storage Size | 81G (/dev/sda) |
| Primary Storage Type | HDD |
| Operating System | Kali GNU/Linux Rolling |
| Kernel Version | 6.16.8+kali-amd64 |
<!-- SPECS-END -->

Note: collected on Kali Linux running in a VMware virtual machine.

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
