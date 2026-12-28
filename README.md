# verilog_winter_2026

Learning digital logic the hard way: all 177 [HDLBits](https://hdlbits.01xz.net/)
problems over winter 2026. I post the interesting ones as
[@chinchilla.fpga](https://www.tiktok.com/@chinchilla.fpga).

**74 / 177 solved**

### Start here

- [`mealy_010_detector.v`](mealy_010_detector.v) — 3-state Mealy FSM that detects `010`,
  with a [self-checking testbench](tb_top_module.v)
- [K-map → circuit](03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit/) — simplify by hand, then in Verilog

### Everything else

Folders follow HDLBits' sections, one `.v` per problem, numbered as on the site.
Header-only files I haven't gotten to yet.

### Running locally

Solutions are checked by pasting them into the problem page on HDLBits. To
simulate here instead, use [Icarus Verilog](https://steveicarus.github.io/iverilog/):

```sh
iverilog -o sim <file>.v <testbench>.v && vvp sim
```
