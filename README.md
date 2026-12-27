# Neural Network Accelerator for Handwritten Digits

An 8-bit neural network accelerator in SystemVerilog for the Tang Nano 20K FPGA (Gowin GW2AR-18). The goal: draw a digit, let the FPGA recognise it, and show the answer with the time it took.

**Status:** in progress, started December 2026. Everything below describes the plan until its box is ticked.

## Planned design

| Item | Plan |
|---|---|
| Network | 784 inputs (28 x 28 image), 32 hidden neurons with ReLU, 10 outputs |
| Numbers | 8-bit signed weights and inputs, 32-bit signed sums |
| Compute | One row of 16 MAC units, with each input passed from unit to unit |
| Weight storage | About 25 KB, in on-chip block RAM |
| Expected time | About 1,600 clocks per digit (roughly 60 us at 27 MHz) |

Every hardware result is checked against a Python model of the same 8-bit network.

## Progress

**Month 1: model and building blocks**
- [ ] MAC unit (`rtl/mac.sv`) and testbench
- [ ] Train the network in Python
- [ ] Convert to 8-bit and export the weights
- [ ] Row of 16 MAC units

**Month 2: complete accelerator**
- [ ] Weight and image memories
- [ ] ReLU, rescaling to 8 bits, picking the largest output
- [ ] Controller state machine
- [ ] 100+ test images matching the Python model

**Month 3: hardware and demo**
- [ ] Running on the Tang Nano 20K over UART
- [ ] Browser demo, speed and area measurements
- [ ] SPI touchscreen
- [ ] Report and demo video

## Folders

| Folder | Contents |
|---|---|
| `rtl/` | SystemVerilog design files |
| `tb/` | Testbenches |
| `sim/` | Simulation output (not committed) |
| `model/` | Python training and 8-bit reference model |
| `weights/` | Exported weights as hex files |
| `constraints/` | FPGA pin and timing constraints |
| `docs/` | Diagrams, reports and notes |

## Running a simulation

From the project folder, using Icarus Verilog (example for the MAC unit):

```powershell
iverilog -g2012 -Wall -o sim/mac.vvp rtl/mac.sv tb/mac_tb.sv
vvp sim/mac.vvp
```

## License

MIT, see [LICENSE](LICENSE).
