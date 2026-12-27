# Traffic Light Controller

A traffic light controller designed step by step, from a high-level
C model to RTL. The C model is written first so that the hardware
design can be checked against it later.

## How it works

One pass of the loop represents one clock cycle. A single counter is
shared by all states and resets at every state change.

```mermaid
stateDiagram-v2
    [*] --> RED
    RED --> GREEN: 20 cycles
    GREEN --> YELLOW: 50 cycles
    YELLOW --> RED: 20 cycles
```

## C model to hardware

| C code | Hardware |
|---|---|
| `current_state` | State register |
| `count_time_run` | Counter register |
| `limit` switch | Multiplexer |
| `if` on the limit | Comparator |
| Next-state switch | Next-state logic |

## Design notes

[FSM, K-maps and datapath (PDF)](docs/traffic_light_fsm_notes.pdf)

First draft: the counter limits and mux control signals on pages 1 and 10
are still being updated.

## Build and run

```
gcc -Wall -Wextra traffic_light.c -o traffic_light
./traffic_light
```

## Example output

States: 0 = RED, 1 = GREEN, 2 = YELLOW

```
cycle 18  state 0  count 18  limit 20
cycle 19  state 0  count 19  limit 20
cycle 20  state 1  count 0  limit 50
```

## Status

- [x] C model
- [x] FSM and K-maps
- [x] Datapath drawing, first draft
- [ ] Datapath drawing, final version
- [ ] RTL design
- [ ] Testbench and comparison with the C model