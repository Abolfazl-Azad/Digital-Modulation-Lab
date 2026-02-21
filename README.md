# FPGA Digital Modulation Lab (ASK/FSK + DDS + PWM)

Verilog implementation of a digital modulation system for **Digital Logic Laboratory (Experiment 4)** at the University of Tehran.

The project builds a complete transmitter chain with:
- **Direct Digital Synthesis (DDS)** for sinusoidal carrier generation
- **Frequency division** for selectable carrier rates
- **Morse-code style message processing** (tag + payload)
- **ASK / FSK modulation modes**
- **PWM-based DAC interface** for analog observation through an external RC low-pass filter

Assignment sheet: `DLDLAB_4_Fall_1404.pdf`  
Implementation report: `Report/Report4.pdf`

## Project Overview

The design transmits a 5-bit message as a serialized bitstream (with a 4-bit preamble/tag `0101`) and modulates a DDS carrier signal.

- **FSK path:** message bit selects high/low divided clock for DDS
- **ASK path:** DDS output is amplitude-gated by message/mode logic
- **PWM path:** 8-bit digital modulated output is converted to duty-cycle signal for RC filtering

## Repository Structure

```text
DLD_LAB_DM/
|-- Codes/
|   |-- modulator.v                      # Main digital modulator (DDS + divider + message processor)
|   |-- modulator_with_pwm.v             # Top-level with PWM output
|   |-- DDS.v                            # DDS datapath
|   |-- Phase_acc.v                      # Phase accumulator FSM + 6-bit counter
|   |-- sinrom.v                         # 64x8 ROM reader (sine.mem)
|   |-- sine.mem                         # ROM initialization data
|   |-- freq_divide.v                    # Programmable 9-bit divider
|   |-- Massage_processor.v              # Message datapath
|   |-- Massage_processor_controller.v   # Message controller FSM
|   |-- shiftreg.v                       # 9-bit serializer shift register
|   |-- PWM.v                            # 8-bit PWM DAC block
|   |-- counter.v / counter_4bit.v       # Generic and control counters
|   |-- MUX.v / 2scomp.v / 2scompsign.v  # Utility modules
|   `-- *_tb.v                           # Testbenches
|-- Modelsim/
|   |-- lab4.mpf
|   |-- transcript
|   `-- vsim.wlf
|-- Report/
|   `-- Report4.pdf
`-- DLDLAB_4_Fall_1404.pdf
```

## Top Modules

- `Codes/modulator.v`: main modulation core, output `out_modulator[7:0]`
- `Codes/modulator_with_pwm.v`: wraps modulator + PWM, output `pwm`

## Core Design Blocks

1. **DDS (`Codes/DDS.v`)**
- Uses one-quarter sine LUT (`Codes/sine.mem`, 64 entries)
- Reconstructs full waveform using phase quadrant signals (`sign`, `phase_pos`)
- Includes 2's complement address/sign handling

2. **Frequency Divider (`Codes/freq_divide.v`)**
- 9-bit counter-based divider with parallel load value
- Two instances are used in `modulator.v` for high/low FSK clocks

3. **Message Processor (`Codes/Massage_processor.v`)**
- Packs input as `{msg[4:0], 4'b0101}`
- Serializes bits with `shiftreg`
- Uses controller + counters to hold each bit for fixed timing

4. **PWM DAC (`Codes/PWM.v`)**
- Fixed period: 256 clocks (8-bit counter)
- Input `t[7:0]` controls high-time duty cycle
- Intended for external RC filter (as required by lab)

## Simulation (ModelSim/Questa)

Run from repository root:

```tcl
vlib work
vlog Codes/*.v
```

### DDS test
```tcl
vsim work.dds_tb
add wave sim:/dds_tb/*
run -all
```

### Message processor test
```tcl
vsim work.massage_pr_tb
add wave sim:/massage_pr_tb/*
run -all
```

### Modulator test
```tcl
vsim work.modulator_tb
add wave sim:/modulator_tb/*
run -all
```

### Modulator + PWM test
```tcl
vsim work.pwm_tb
add wave sim:/pwm_tb/*
run -all
```

Note: `Codes/sinrom.v` uses `$readmemb("sine.mem", ...)`, so run simulation with working directory set such that `sine.mem` is accessible.

## Hardware Integration Notes (Quartus)

Based on the lab statement (`DLDLAB_4_Fall_1404.pdf`):
- `clk`: 50 MHz board clock
- `rst`: switch input
- `mode`: modulation select (ASK/FSK)
- `msg[4:0]`: message input
- `send`: transmission trigger
- `init`: frequency divider load trigger
- `pwm`: connect to RC filter (`R = 1 kOhm`, `C = 10 nF`) then observe on oscilloscope

Implementation note: in the current `Codes/modulator.v`, both divider `SW` inputs are tied to `3'b000`. For runtime frequency selection from board switches, expose these bits at top-level and pass them into both divider instances.

## Verification Artifacts

- Waveforms and implementation discussion: `Report/Report4.pdf`
- Previous ModelSim session log: `Modelsim/transcript`

## Authors

- Abolfazl Azad
- Mohammad Taha Banddar

## Acknowledgment

This project is based on the University of Tehran Digital Logic Lab manual for Experiment 4 (Digital Modulation).
