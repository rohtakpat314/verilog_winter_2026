# Verilog Winter 2026 - HDL Bits Solutions

Learning digital logic the hard way: all 177 [HDLBits](https://hdlbits.01xz.net/)
problems over winter 2026. I post the interesting ones as
[@chinchilla.fpga](https://www.tiktok.com/@chinchilla.fpga).

**102 / 177 solved**

### The problem set

Folders follow HDLBits' sections, one `.v` per problem, numbered as on the site.
Header-only files I haven't gotten to yet.

| Section | Solved |
| --- | --- |
| Getting started | 1 / 1 |
| Verilog language | 41 / 41 |
| Circuits | 60 / 115 |
| Verification: reading simulations | 0 / 15 |
| Verification: writing testbenches | 0 / 5 |

### Beyond the problem set

- [`mealy_010_detector.v`](mealy_010_detector.v) — 3-state Mealy FSM that detects
  `010`, written from scratch rather than from a prompt, with a
  [self-checking testbench](tb_top_module.v)

### Running locally

Solutions are checked by pasting them into the problem page on HDLBits. To
simulate here instead, use [Icarus Verilog](https://steveicarus.github.io/iverilog/):

```sh
iverilog -o sim <file>.v <testbench>.v && vvp sim
```
