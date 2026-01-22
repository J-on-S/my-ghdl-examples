# My GHDL Examples (my-ghdl-examples)

This directory contains VHDL source examples, VS Code tasks and an **optional** Makefile,
all designed for a fluid VHDL writing experience.

## Installing Tools

### Installing GHDL

GHDL is used for analyzing and simulating VHDL. 

Here is a guide for installing
[ghdl](https://github.com/ghdl/ghdl?tab=readme-ov-file#getting-ghdl).

### Installing VS Code

Check out [VS Code](https://code.visualstudio.com/download)'s Download Page.

### Acquiring WaveTrace

WaveTrace is a VS Code extension for viewing VCD waveform files.
![WaveTrace VS Code Extension](./doc/wavetrace-page.png "WaveTrace: View VCD waveforms the easy way")
Open the Extensions tab (`CTRL`/`CMD` + `SHIFT` + `TAB`) to install it.

### Installing GTKWave

This is an **optional** tool for viewing VCD waveform files.

If you use VS Code, you are recommened to use the **WaveTrace** extension **instead**.

Otherwise, see [GTKWave](https://gtkwave.sourceforge.net/)'s homepage for installation directions.

## Get Started

Clone this repository with
```sh
git clone https://github.com/J-on-S/my-ghdl-examples.git
```
or
```sh
git clone git@github.com:J-on-S/my-ghdl-examples.git
```
then follow the relevant guide for [VS Code](#vs-code),
[`make`](#make), or [Terminal](#terminal) users.

### VS Code

1. In the editor, open a testbench file (often ending in `_tb.vhd`).
2. Hit `CTRL`/`CMD` + `SHIFT` + `B`.
3. Add the signals you want to see.
4. Hit the full screen icon between the magnifying glasses to zoom in properly.
5. Enjoy!
![Waveform for OR gate on WaveTrace](./doc/wavetrace-showcase.png)
6. Fix any errors in VS Code and try again.
![Errors are highlighted in the editor.](./doc/ghdl-showcase.png)

Under the hood, `ghdl` simulates the currently open testbench file,
displaying compilation and simulation errors in the editor.

### Make

Follow the [terminal guide](#terminal) if using `make` **fails**.

Simulate all testbenches with
```sh
make
```

however, if the command **fails**, follow the [terminal guide](#terminal) instead.

The rest of this guide assumes you have `make` properly configured.

You may simulate and save the waveform of a particular testbench.
For example, if you are interested in the waveform of `or_gate_tb.vhd`,
you may follow these steps.
1. Create the waveform file `or_gate_tb.vcd`.
```sh
make or_gate_tb.vcd
```
2. View it.
```sh
gtkwave or_gate_tb.vcd
```
3. If you run into issues, try cleaning and starting over.
```sh
make clean
```

### Terminal

For systems without `make`, this is the recommended option.

The following steps involve three components:
- `or_gate_tb.vhd` and `or_gate_tb.vhd`: files to index before simulating.
- `or_gate_tb`: testbench unit to run
- `or_gate_tb.vcd`: waveform file available after simulationg

1. Index all VHDL source files
```sh
# ghdl -i <sources> : Indexes the VHDL source files
ghdl -i --std=93 --ieee=standard -frelaxed --workdir=. ./or_gate_tb.vhd ./or_gate.vhd
```

2. Make the testbench unit
```sh
# ghdl -m <unit> : Makes the unit
ghdl -m --std=93 --ieee=standard -frelaxed --workdir=. or_gate_tb
```

3. Run the testbench unit while saving the waveform
```sh
# ghdl -r <unit> : Elaborates and runs the unit
ghdl -r --std=93 --ieee=standard -frelaxed --workdir=. or_gate_tb --read-wave-opt=.ghdl-wave-opt --vcd=or_gate_tb.vcd
```

4. Open the waveform file in gtkwave or any other utility.
```sh
gtkwave or_gate_tb.vcd
```

## Limitations

As is, this project does not support exporting binary files for programming hardware.
Create a project using the relevant tools if that is your goal.
