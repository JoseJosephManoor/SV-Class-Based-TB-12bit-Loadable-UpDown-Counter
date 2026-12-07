# SV-Class-Based-TB-12bit-Loadable-UpDown-Counter

SystemVerilog class-based verification testbench for a loadable up/down counter, with functional coverage.

The DUT is a synchronous **modulo-12 counter** (counts 0 to 11, held in a 4-bit register) with an asynchronous reset, a synchronous load, and up/down control. The testbench is a layered, class-based environment (generator, driver, monitor, reference model, scoreboard) built without UVM, using mailboxes for communication.

## Design under test

`rtl/load_count.v`

| Port  | Dir | Width | Description |
|-------|-----|-------|-------------|
| `clk` | in  | 1 | Clock, rising edge |
| `rst` | in  | 1 | Asynchronous reset, active high. Output goes to 0 |
| `load`| in  | 1 | Synchronous load enable |
| `up`  | in  | 1 | 1 = count up, 0 = count down |
| `in`  | in  | 4 | Load value |
| `out` | out | 4 | Counter value (0 to 11) |

Behaviour, in priority order, on each rising clock edge:

1. `rst` = 1: `out` = 0 (asynchronous, does not wait for the clock).
2. `load` = 1 and `in` <= 11: `out` = `in`.
3. `up` = 1: `out` + 1, wrapping from 11 to 0.
4. `up` = 0: `out` - 1, wrapping from 0 to 11.

A load with `in` > 11 is ignored, and the counter keeps counting in the direction set by `up`.

## Testbench architecture

```mermaid
flowchart LR
    G[gen] -- gen2drv --> D[drv]
    D -- virtual interface --> DUT[load_count]
    DUT -- virtual interface --> M[mon]
    M -- mon2rf --> R[rf: reference model]
    M -- mon2sb --> S[sb: scoreboard + coverage]
    R -- rf2sb --> S
```

| Class | File | Role |
|-------|------|------|
| `transaction` | `env_lib/tran.sv` | Randomized stimulus item (`rst`, `load`, `up`, `in`) plus the observed `out` |
| `gen` | `env_lib/gen.sv` | Creates and randomizes `transactions` items and sends them to the driver |
| `drv` | `env_lib/drv.sv` | Drives each item onto the DUT inputs through the driver clocking block |
| `mon` | `env_lib/mon.sv` | Samples inputs and `out` every clock and forwards copies to the reference model and scoreboard |
| `rf` | `env_lib/rf.sv` | Reference model: predicts the expected `out` for each sampled item |
| `sb` | `env_lib/sb.sv` | Compares actual and expected `out`, counts pass/fail, and holds the covergroup |
| `env` | `env/env.sv` | Creates the components and mailboxes and starts every component |
| `test` | `test/test.sv` | Runs the environment until all transactions are checked, then prints the report |
| `pkg` | `test/pkg.sv` | Package that includes all classes and sets `transactions` (default 200) |
| `top` | `test/top.sv` | Clock generation, interface and DUT instantiation, test start |

The interface `count_if` (`env_lib/count_if.sv`) has separate clocking blocks and modports for the driver and the monitor.

### How checking works

The monitor samples the inputs and `out` at each rising edge. The reference model compares against its predicted count *before* applying that cycle's inputs, then updates its count, so the check matches the DUT's registered behaviour. The scoreboard stops the simulation (`$finish`) on the first mismatch and prints the actual and expected values.

### Stimulus

Randomization constraints (`env_lib/tran.sv`):

- `rst`: 1 about 1 time in 17 (weights 1:16)
- `load`: 1 about 1 time in 17 (weights 1:16)
- `in` < 13, so values 0 to 12 are generated. The value 12 exercises the "ignored load" case.
- `up`: unconstrained (about 50/50)

## Functional coverage

Defined in the `sb` class (`cg`) and sampled for every checked transaction:

| Coverpoint | Bins |
|------------|------|
| `rst` | reset, none |
| `load` | on, off |
| `up` | go (up), down |
| `in` | 0-3, 4-7, 8-11 |
| `out` | 0-3, 4-7, 8-11 |

Cross: `up_down` x `loaded` x `reset`.

## Directory structure

```
rtl/       DUT (load_count.v)
env_lib/   interface and testbench component classes
env/       environment class
test/      package, test class, top module


-----------Functional Coverage------------
Coverage = 100.00 %
Pass  = 200
Fail  = 0
Total = 200
```

To change the number of random transactions, edit `transactions` in `test/pkg.sv`.

