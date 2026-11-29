# Traffic-Light Controller in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-traffic-light-controller/)

Educational six-phase controller with synchronous reset, a latched east–west request and an all-red interval before either direction turns green. Output encodings are 0 red, 1 amber, and 2 green.

## Reproduce

Run from this project directory. Fixtures contain 58 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench produces trace.vcd and trace.tsv. Run the simulator first, then run `node build.cjs` and open `dist/index.html` to view the lab with its recorded RTL samples. Opening `lab.html` directly enables the browser model for local use.
