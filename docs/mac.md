# MAC unit

On every clock where `en` is high, `rtl/mac.sv` multiplies `a` by `b` and adds the product to `acc`.

## Ports

| Port | Direction | Width | Purpose |
|---|---|---|---|
| `clk` | in | 1 | Clock |
| `reset` | in | 1 | Synchronous reset, highest priority |
| `en` | in | 1 | Use `a * b` on this clock |
| `clear` | in | 1 | Start a new sum |
| `a`, `b` | in | 8, signed | Input value and weight |
| `acc` | out | 32, signed | Running sum |

## Behaviour at each rising clock edge

| `reset` | `clear` | `en` | Next `acc` |
|---|---|---|---|
| 1 | any | any | 0 |
| 0 | 0 | 0 | keeps its value |
| 0 | 0 | 1 | `acc + a * b` |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | `a * b` |

## Constraints

1. `reset` is synchronous and is checked first.
2. The product is a separate 16-bit signed signal, calculated with `assign`.
3. `acc` is updated in one `always_ff` block using `<=`.
4. The result appears one clock after its inputs.
5. No overflow handling: 784 products of at most 16,384 fit easily in 32 bits.
6. It compiles with `iverilog -g2012 -Wall` and no warnings.

## Expected sequence

| `reset` | `clear` | `en` | `a` | `b` | `acc` after the clock |
|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 3 | 4 | 12 |
| 0 | 0 | 1 | -2 | 5 | 2 |
| 0 | 0 | 0 | 100 | 100 | 2 |
| 0 | 0 | 1 | -128 | -128 | 16386 |
| 0 | 0 | 1 | -128 | 127 | 130 |
| 0 | 1 | 1 | -1 | 1 | -1 |
| 0 | 1 | 0 | 7 | 7 | 0 |

The testbench must also cover:

- reset while `en` is high
- 784 x (-128 x -128) = 12,845,056
- 1,000 random inputs against a sum kept in the testbench
