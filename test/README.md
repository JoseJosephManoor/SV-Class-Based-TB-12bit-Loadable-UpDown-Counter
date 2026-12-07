# test

| File | Contents |
|------|----------|
| `pkg.sv` | Package `pkg`: sets `transactions` (number of random items, default 200) and includes all testbench classes |
| `test.sv` | `test` class: builds the environment, waits until every transaction is checked, then prints the pass/fail and coverage report |
| `top.sv` | Top module: generates the clock (period 10), instantiates `count_if` and the DUT, and starts the test |

Compile `pkg.sv` before `top.sv`, with `+incdir+env_lib +incdir+env +incdir+test`.
