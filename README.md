SWYNEX VLSI Internship – Task 2

Digital Controller using Verilog

1. Project Overview

This project implements a simulated digital controller using Verilog HDL as part of the SWYNEX VLSI Design Internship.

2. Objective

To design and verify a small synthesizable digital logic module using the supplied practice dataset.

3. Tools Used

- EDA Playground
- Icarus Verilog Simulator
- Verilog HDL

4. Input and Output Signals

- reset – Reset control input
- enable – Enable control input
- input_a – First data input
- input_b – Second data input
- output_y – Controller output

5. Logic Implementation

The digital controller follows this Boolean expression:

Y = (~reset) & enable & input_a & input_b

The output becomes HIGH only when reset is LOW and enable, input_a and input_b are HIGH.

6. Verification

The design was simulated using a Verilog testbench.

Four test cases were checked:

1. Normal operation – Expected 1, Observed 1.
2. Unknown input (X) – Expected X, Observed X.
3. High-impedance input (Z) – Expected X, Observed X.
4. Active reset – Expected 0, Observed 0.

All four observed results matched the expected results in the simulation.

7. Assumptions and Limitations

- This is a fictional practice project.
- Synthetic X and Z test cases were added for simulation.
- The design is combinational and does not use a clock.
- The supplied CSV values are represented manually in the testbench.
- No automatic CSV-to-Verilog testbench conversion was implemented.

8. Conclusion

The digital controller was successfully implemented using Verilog HDL and verified through simulation using Icarus Verilog.

The simulation results matched the expected outputs for all four test cases.