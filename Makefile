#!/usr/bin/make -f

### PROGRAMS ###
SHELL = /bin/sh
GHDL = /usr/bin/ghdl

### PROJECT STRUCTURE ###
SOURCE_DIR = .
BUILD_DIR = .
VHDL_SOURCE_FILES ::= $(wildcard $(SOURCE_DIR)/*.vhd)
VHDL_SOURCE_FILES +=  $(wildcard $(SOURCE_DIR)/**/*.vhd)
VHDL_TB_FILES = $(filter %_tb.vhd,$(VHDL_SOURCE_FILES))
WAVE_OPT = .ghdl-wave-opt
WAVEFORMS = $(patsubst $(SOURCE_DIR)/%.vhd,$(BUILD_DIR)/%.vcd,$(VHDL_TB_FILES))
VHDL_STD = 93
INDEX = $(BUILD_DIR)/work-obj$(VHDL_STD).cf
TIME_RESOLUTION = fs

### FLAGS ###
GHDLFLAGS = --std=$(VHDL_STD) --ieee=standard -frelaxed --workdir=$(BUILD_DIR)
SIMFLAGS = --read-wave-opt=$(WAVE_OPT)

.PHONY: all
all: $(WAVEFORMS)

%.vcd: $(INDEX)
	# ghdl -m <unit> : Makes the unit
	$(GHDL) -m $(GHDLFLAGS) --time-resolution=$(TIME_RESOLUTION) $(notdir $(basename $@))
	mkdir -p $(dir $@)
	# ghdl -r <unit> : Elaborates and runs the unit
	$(GHDL) -r $(GHDLFLAGS) --time-resolution=$(TIME_RESOLUTION) $(notdir $(basename $@)) \
		$(SIMFLAGS) --vcd=$@

$(INDEX): $(VHDL_SOURCE_FILES)
	mkdir -p $(BUILD_DIR)
	# ghdl -i <sources> : Indexes the VHDL source files
	$(GHDL) -i $(GHDLFLAGS) $(VHDL_SOURCE_FILES)

.PHONY: clean
clean:
	-rm $(WAVEFORMS) $(INDEX)

