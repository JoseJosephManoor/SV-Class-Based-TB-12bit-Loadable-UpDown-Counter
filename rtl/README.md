# rtl

`load_count.v` is the design under test: a loadable up/down counter that counts 0 to 11 and wraps in both directions.

- `rst` (async, active high) clears `out` to 0.
- `load` with `in` <= 11 loads `in` on the clock edge; larger values are ignored.
- `up` = 1 counts up (11 wraps to 0), `up` = 0 counts down (0 wraps to 11).

`out` and `in` are 4 bits wide because the values 0 to 11 fit in 4 bits.
