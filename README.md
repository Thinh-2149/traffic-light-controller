# Traffic-Light Controller in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-traffic-light-controller/)

Educational six-phase controller with synchronous reset, a latched east–west request and an all-red interval before either direction turns green. Output encodings are 0 red, 1 amber, and 2 green.

## Block diagram

```mermaid
flowchart LR
  A["East–west request"] --> B["Pending request register"]
  B --> C["Phase FSM and timer"]
  C --> D["North–south signal"]
  C --> E["East–west signal"]
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Advances the phase timer and samples requests on the rising edge. |
| `reset` | In | 1 | Synchronous active-high reset. Starts at north–south green with four clocks left and clears the request latch. |
| `side_request` | In | 1 | East–west service request. |
| `phase` | Out | 3 | Phase number 0–5 in the order north–south green, north–south amber, all red, east–west green, east–west amber, all red. |
| `clocks_left` | Out | 3 | Rising edges left in the timed phase. North–south green can wait for a request after the minimum interval. |
| `pending` | Out | 1 | Latched east–west request. Clears when the FSM enters east–west green. |
| `north_south`, `east_west` | Out | 2 each | Signal codes for each direction. 0 = red, 1 = amber, 2 = green. |

## Try the lab

1. After **Reset**, press **Clock ↑** without a request. North–south stays green as its timer counts down.
2. Press **Request east–west** and advance through the phase sequence. North–south amber and all red precede east–west green.
3. Run **Run side-road case**. The demo reaches east–west green and clears the pending request.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 58 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/systemverilog-traffic-light-controller/actions/runs/46259015386).
