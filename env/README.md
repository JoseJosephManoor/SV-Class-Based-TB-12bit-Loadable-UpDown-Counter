# env

`env.sv` holds the `env` class. It creates the generator, driver, monitor, reference model and scoreboard, creates the four mailboxes that connect them (`gen2drv`, `mon2rf`, `mon2sb`, `rf2sb`), and starts all components in parallel with `fork ... join_none`.

Included through `test/pkg.sv`, so compile with `+incdir+env`.
