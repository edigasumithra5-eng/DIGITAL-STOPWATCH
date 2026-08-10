# ⏱️ Digital Stopwatch Using Verilog HDL

## 📌 Project Description

This project implements a Digital Stopwatch using Verilog HDL.

The stopwatch measures elapsed time in minutes and seconds.
It provides Start, Stop and Reset functionality.

The design can be simulated using ModelSim, QuestaSim,
Vivado Simulator or Icarus Verilog.

The design can also be implemented on an FPGA board using
push buttons and seven-segment displays.

## 🎯 Objectives

- Design a digital stopwatch using Verilog HDL.
- Implement seconds and minutes counters.
- Implement Start/Stop functionality.
- Implement Reset functionality.
- Generate a timing reference using a clock divider.
- Verify the design using a testbench.
- Analyze the design using simulation waveforms.

## ⭐ Features

- Start function
- Stop function
- Reset function
- Seconds counter
- Minutes counter
- 00–59 seconds
- 00–59 minutes
- RTL design
- Verilog testbench
- Simulation
- FPGA compatible

## 🔌 Inputs

| Signal | Description |
|--------|-------------|
| clk | FPGA/system clock |
| reset | Reset stopwatch |
| start_stop | Start/stop control |

## 📤 Outputs

| Signal | Description |
|--------|-------------|
| seconds | Seconds counter |
| minutes | Minutes counter |
| running | Stopwatch running status |

## ⚙️ Working Principle

The FPGA clock is divided to generate a slower timing signal.

For a real FPGA implementation, the divider produces a 1 Hz
tick.

The seconds counter increments once every second.

When seconds reach 59:

    Seconds → 00

    Minutes → Minutes + 1

When minutes reach 59:

    Minutes → 00

The Start/Stop input toggles the running state.

The Reset input clears the stopwatch:

    Minutes = 00
    Seconds = 00

## 📊 Stopwatch Operation

    RESET
      ↓
    00:00
      ↓
    START
      ↓
    00:01
      ↓
    00:02
      ↓
    00:03
      ↓
    STOP
      ↓
    Hold current time
      ↓
    START
      ↓
    Continue counting

## 📁 Project Structure

    digital-stopwatch/
    │
    ├── README.md
    │
    ├── rtl/
    │   └── digital_stopwatch.v
    │
    ├── testbench/
    │   └── digital_stopwatch_tb.v
    │
    ├── simulation/
    │   └── waveform.png
    │
    ├── docs/
    │   ├── block_diagram.png
    │   └── timing_diagram.png
    │
    └── constraints/
        └── pins.xdc

## 🧪 Simulation

The project can be simulated using:

- ModelSim
- QuestaSim
- Vivado Simulator
- Icarus Verilog
- EDA Playground

### ModelSim

Compile the RTL:

    vlog rtl/digital_stopwatch.v

Compile the testbench:

    vlog testbench/digital_stopwatch_tb.v

Start simulation:

    vsim digital_stopwatch_tb

Add signals:

    add wave *

Run simulation:

    run 1500ns

## 🧪 Test Cases

### Test 1 — Reset

Expected:

    Minutes = 00
    Seconds = 00

### Test 2 — Start

Expected:

    Stopwatch begins counting.

### Test 3 — Stop

Expected:

    Stopwatch stops and holds the current time.

### Test 4 — Start Again

Expected:

    Stopwatch continues counting.

### Test 5 — Reset

Expected:

    Stopwatch returns to 00:00.

## 🚀 FPGA Implementation

The project can be implemented on FPGA boards such as:

- Xilinx Artix-7
- Basys 3
- Nexys A7
- Spartan-6
- Intel/Altera FPGA boards

The FPGA clock should be connected to `clk`.

Push buttons can be connected to:

    reset
    start_stop

Seven-segment displays can be used to display:

    MM:SS

## 🔧 Hardware Components

For a physical implementation:

- FPGA development board
- Seven-segment display
- Push buttons
- LEDs
- Jumper wires

## 🚀 Future Improvements

The project can be extended with:

- Millisecond counter
- Lap timer
- Multiple lap storage
- Seven-segment display driver
- Debouncing circuit
- Buzzer
- Countdown timer
- Alarm function
- 24-hour timer
- UART output

## 🎓 Educational Topics

This project demonstrates:

- Digital counters
- Clock division
- Sequential logic
- Finite-state/control logic
- Verilog HDL
- RTL design
- Testbench development
- Functional simulation
- FPGA implementation

## ⚠️ Note

For physical FPGA implementation, mechanical push buttons should
use a debouncing circuit to prevent multiple unintended Start/Stop
transitions.

## License

MIT License