# Traffic Light Controller

A traffic light controller designed step by step, from a high-level
C model to tested Verilog RTL.

## How it works

The light waits in IDLE until `start` is pressed, then runs by itself.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> GREEN: start
    GREEN --> YELLOW: 50 s
    YELLOW --> RED: 20 s
    RED --> GREEN: 20 s
```

## Architecture

| Module | Job |
|---|---|
| `tick_generator.v` | One pulse per second from a 1 MHz clock |
| `counter.v` | Counts seconds, signals when a state is done |
| `fsm.v` | Moore FSM, controls the lamps |
| `top.v` | Connects the three blocks |

One counter (0 to 89) is shared by all states and restarts after RED.

## Design notes

[FSM, K-maps and datapath (PDF)](docs/traffic_light_fsm_notes.pdf)

## Run the simulation

Requires Icarus Verilog and GTKWave.

```
cd verilog
iverilog -g2012 -Wall -o top_sim tick_generator.v counter.v fsm.v top.v top_tb.v
vvp top_sim
gtkwave top.vcd
```

The testbench uses small limits, so one round takes 450 ns:

```
t=45000 state=01 y=001     GREEN
t=295000 state=10 y=010    YELLOW
t=395000 state=11 y=100    RED
t=495000 state=01 y=001    GREEN
```

## C model

```
cd c_model
gcc -Wall -Wextra traffic_light.c -o traffic_light
./traffic_light
```

The C model has the same light times, but starts in RED, has no IDLE
state, and resets its counter at every state change.

## Status

- [x] C model
- [x] FSM, K-maps and datapath
- [x] Verilog RTL
- [x] Testbench for each module and for the full system
- [ ] Comparison with the C model
- [ ] VHDL version