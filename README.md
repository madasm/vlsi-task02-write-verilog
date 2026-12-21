# VLSI Design Internship – Task 02: Write Verilog

Simulated digital controller project. All inputs are synthetic.

## Files
- practice-data.csv - 16 synthetic records
- data-dictionary.csv - field meanings
- small_logic.v - synthesizable Verilog source
- tb_small_logic.v - testbench
- validation-template.csv - filled validation results
- validation-evidence.log - simulation output

## Tools
Icarus Verilog (iverilog / vvp).

## Reproduce
    iverilog -g2012 -o sim.out small_logic.v tb_small_logic.v
    vvp sim.out | tee validation-evidence.log

## Logic
output_y = reset ? 0 : enable ? (input_a & input_b) : 0

## Assumptions
- 1-bit inputs; reset active-high and dominant; enable=0 forces 0.
- case_id and expected_output are validation-only, not DUT ports.
- Missing values are X in simulation, not silently replaced.

## Limitations
Combinational module only; no sequential logic or timing analysis.
