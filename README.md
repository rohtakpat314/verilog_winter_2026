# verilog_winter_2026

My solutions to the [HDLBits](https://hdlbits.01xz.net/) Verilog problem set, worked through over winter 2026.

## Layout

Folders follow the HDLBits problem sets in order:

```
01_getting_started/
02_verilog_language/
    01_basics/  02_vectors/  03_modules_hierarchy/
    04_procedures/  05_more_verilog_features/
03_circuits/
    01_combinational_logic/   (gates, muxes, arithmetic, K-maps)
    02_sequential_logic/      (flip-flops, counters, shift registers, FSMs)
    03_building_larger_circuits/
04_verification_reading_simulations/
05_verification_writing_testbenches/
```

Each problem is one `.v` file, numbered in HDLBits order. Every file starts with a header:

```verilog
// HDLBits: <problem name>
// Section: <folder path>
// Author: Rohtak Patwardhan
```

Files that contain only the header are problems I haven't solved yet.

## Running a solution

Paste the module into the problem's page on HDLBits, which simulates it and checks it against the reference. For local simulation you can use [Icarus Verilog](https://steveicarus.github.io/iverilog/):

```sh
iverilog -o sim <file>.v <testbench>.v && vvp sim
```

## Progress

- [x] Getting Started
- [ ] Verilog Language (40/41 files have code)
- [ ] Circuits
- [ ] Verification: Reading Simulations
- [ ] Verification: Writing Testbenches
