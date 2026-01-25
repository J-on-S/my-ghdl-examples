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
WAVEFORMS = $(patsubst $(SOURCE_DIR)/%.vhd,$(BUILD_DIR)/%.ghw,$(VHDL_TB_FILES))
OBJECTS ::= $(patsubst $(SOURCE_DIR)/%.vhd,$(BUILD_DIR)/%.o,$(VHDL_SOURCE_FILES))
OBJECTS += $(patsubst $(SOURCE_DIR)/%.vhd,$(BUILD_DIR)/e~%.o,$(VHDL_TB_FILES))
EXECUTABLES = $(patsubst $(SOURCE_DIR)/%.vhd,$(BUILD_DIR)/%,$(VHDL_TB_FILES))
VHDL_STD = 93
INDEX = $(BUILD_DIR)/work-obj$(VHDL_STD).cf

### FLAGS ###
GHDLFLAGS = --std=$(VHDL_STD) --ieee=standard -frelaxed --workdir=$(BUILD_DIR)
SIMFLAGS = --read-wave-opt=$(WAVE_OPT)

.PHONY: all
all: $(WAVEFORMS)

%.ghw: $(INDEX)
	# ghdl -m <unit> : Makes the unit
	$(GHDL) -m $(GHDLFLAGS) $(notdir $(basename $@))
	mkdir -p $(dir $@)
	# ghdl -r <unit> : Elaborates and runs the unit
	$(GHDL) -r $(GHDLFLAGS) $(notdir $(basename $@)) \
		$(SIMFLAGS) --wave=$@

$(INDEX): $(VHDL_SOURCE_FILES)
	mkdir -p $(BUILD_DIR)
	# ghdl -i <sources> : Indexes the VHDL source files
	$(GHDL) -i $(GHDLFLAGS) $(VHDL_SOURCE_FILES)

.PHONY: clean
clean:
	-rm $(WAVEFORMS) $(OBJECTS) $(EXECUTABLES) $(INDEX)

