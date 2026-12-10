# Chapter 3 – Behavioral Description (VHDL)

VHDL versions of the 20 examples from Chapter 3, written at the same level as the book (only `ieee.std_logic_1164`, plain style). Design files only, no testbenches.

| File | Example | Description |
|------|---------|-------------|
| `ex3_01_if_else.vhd` | 3.1 | if/else in a process: output is s1 when clk = '1', otherwise s2 (combinational). |
| `ex3_02_if_latch.vhd` | 3.2 | if without else: output follows s1 while clk = '1' and holds otherwise (latch). |
| `ex3_03_elsif_form.vhd` | 3.3 | General if / elsif / else demo with two conditions and three outcomes. |
| `ex3_04_elsif_mux.vhd` | 3.4 | Priority select: s1 if sig1 = '1', else s2 if sig2 = '1', else s3. |
| `ex3_05_d_latch_var_sig.vhd` | 3.5 | D-latch with two architectures: variables (correct) and signals (wrong on purpose, qn uses old q). |
| `ex3_06_mux2_tristate.vhd` | 3.6 | 2x1 mux with active-low enable and 'Z' output, written with nested if and with elsif. |
| `ex3_07_case_select.vhd` | 3.7 | 4-to-1 selection with a case statement and `when others`. |
| `ex3_08_jk_flipflop.vhd` | 3.8 | Rising-edge JK flip-flop using case on j & k (hold, reset, set, toggle). |
| `ex3_09_counter_sync_clear.vhd` | 3.9 | 3-bit up counter (0–7) using a case look-up table, with active-high synchronous clear. |
| `ex3_10a_blood_type_bits.vhd` | 3.10A | Blood type from two 2-bit alleles to a 3-bit phenotype, with report messages. |
| `ex3_10b_blood_type_chars.vhd` | 3.10B | Same blood-type logic using characters and 2-character strings. |
| `ex3_11_priority_encoder.vhd` | 3.11 | 4-bit priority encoder (bit 0 highest) using an if/elsif chain in place of Verilog casex. |
| `ex3_12_for_loop_bin2int.vhd` | 3.12 | for loop that converts a 3-bit vector to an integer 0–7. |
| `ex3_13_while_loop.vhd` | 3.13 | while loop that multiplies z by i while i < x. |
| `ex3_14_repeat_equiv.vhd` | 3.14 | Simulation-only for loop that replaces Verilog repeat(32), counting 0–31 every 100 ns. |
| `ex3_15_next_exit.vhd` | 3.15 | Loop over i = 0..2 using `next when` and `exit when`, counting passes that finished. |
| `ex3_16_loop_counter.vhd` | 3.16 | 4-bit synchronous up counter with synchronous clear, built with loops instead of "+". |
| `ex3_17_loop_counter_hold.vhd` | 3.17 | The 3.16 counter plus a synchronous hold input that uses `exit`. |
| `ex3_18_shift_register_loops.vhd` | 3.18 | 8-bit logical shift register that shifts n times left or right using nested loops. |
| `ex3_19_factorial.vhd` | 3.19 | Factorial of n with a while loop and the natural type. |

## Checking

Each file was analyzed and elaborated with GHDL (it also works with `--std=93`):

```
ghdl -a --std=08 <file>.vhd
ghdl -e --std=08 <entity>
```

Files 3.5 and 3.6 hold two architectures for the same entity. Choose one with
`ghdl -e --std=08 <entity> <architecture>`.
