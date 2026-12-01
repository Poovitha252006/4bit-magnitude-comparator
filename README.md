# 4-Bit Magnitude Comparator — Verilog Mini Project

A combinational 4-bit magnitude comparator implemented in Verilog HDL.

## Function

The circuit compares two unsigned 4-bit inputs, `A[3:0]` and `B[3:0]`, and generates three mutually exclusive outputs:

| Output | Meaning |
|---|---|
| `A_gt_B` | HIGH when A > B |
| `A_eq_B` | HIGH when A = B |
| `A_lt_B` | HIGH when A < B |

For each input pair, exactly one output is HIGH.

## Project contents

- `design.sv` — synthesizable comparator design
- `testbench.sv` — self-checking testbench, checks all 256 input pairs
- `simulation/comparator4bit.vcd` — waveform data for all 256 tests
- `images/original_circuit.png` — circuit image supplied for this project
- `images/comparator_schematic.png` — clean block-level schematic
- `images/test_vectors_waveform.png` — readable waveform for representative vectors
- `simulation/test_results.txt` — expected test summary
- `run_iverilog.sh` — compile and run using Icarus Verilog

## Run with Icarus Verilog

Install Icarus Verilog, then run from this repository directory:

```bash
iverilog -g2012 -Wall -o comparator_sim design.sv testbench.sv
vvp comparator_sim
```

The testbench writes `comparator4bit.vcd` in the current directory. Open it with GTKWave:

```bash
gtkwave comparator4bit.vcd
```

## Run on EDA Playground

1. Select **Icarus Verilog** as simulator.
2. Paste `design.sv` into the Design pane.
3. Paste `testbench.sv` into the Testbench pane.
4. Click **Run**.
5. Open EPWave and select `A`, `B`, `A_gt_B`, `A_eq_B`, and `A_lt_B`.

Expected console summary:

`All 256 test cases passed!`

## Sample checks

| A | B | A_gt_B | A_eq_B | A_lt_B |
|---|---|---:|---:|---:|
| 0000 | 0000 | 0 | 1 | 0 |
| 0011 | 0010 | 1 | 0 | 0 |
| 0101 | 0110 | 0 | 0 | 1 |
| 1111 | 1111 | 0 | 1 | 0 |

## Result

The combinational 4-bit comparator is verified against all 16 × 16 = 256 possible unsigned input combinations.
