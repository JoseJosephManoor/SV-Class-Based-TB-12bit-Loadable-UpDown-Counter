# env_lib

Interface and building blocks of the class-based testbench.

| File | Contents |
|------|----------|
| `count_if.sv` | Interface to the DUT, with driver and monitor clocking blocks and modports |
| `tran.sv` | `transaction` class: random stimulus fields, constraints, and a `display` method |
| `gen.sv` | `gen`: randomizes transactions and sends them to the driver |
| `drv.sv` | `drv`: drives transactions onto the DUT inputs |
| `mon.sv` | `mon`: samples the DUT and sends copies to the reference model and scoreboard |
| `rf.sv` | `rf`: reference model that predicts the expected output |
| `sb.sv` | `sb`: compares actual and expected output, counts pass/fail, and holds the covergroup |

These files are pulled in through `include` statements in `test/pkg.sv`, so compile with `+incdir+env_lib`. Only `count_if.sv` is compiled directly.
