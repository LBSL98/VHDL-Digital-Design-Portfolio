### Arithmetic Circuit (PR1)

[cite_start]This project implements the arithmetic expression `(b^2 + 3*a + 10) / 7` in VHDL. [cite: 5, 57] [cite_start]It was developed as the practical test (PR1) for the Reconfigurable Logic course. [cite: 2]

[cite_start]The circuit takes two 2-bit signed vectors as input and calculates the quotient (`q`) and remainder (`r`) of the division. [cite: 6, 7]

#### Ports

| Port | Direction | Width | Description |
|---|---|---|---|
| `a` | `in` | 2-bit | First signed input vector. |
| `b` | `in` | 2-bit | Second signed input vector. |
| `q` | `out` | 3-bit | Quotient of the division. |
| `r` | `out` | 3-bit | Remainder of the division. |

#### Functionality & Constraints

[cite_start]The design was implemented using only concurrent statements, without `process` blocks, as required by the assignment rules.  [cite_start]The testbench (`..._tb.vhd`) verifies all 16 possible input combinations using nested `for` loops to ensure correctness. [cite: 32]

#### Simulation Waveform

*(Add a screenshot of your final simulation waveform here to prove it works)*