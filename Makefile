GHDL ?= $(or $(wildcard .tools/ghdl/usr/bin/ghdl),ghdl)
GTKWAVE ?= gtkwave
TOP ?= tb_and_gate
SOURCES ?= $(wildcard rtl/*.vhd) sim/$(TOP).vhd
BUILD_DIR := build
WAVE_FILE := $(BUILD_DIR)/$(TOP).vcd
WAVE_SETUP ?= $(wildcard sim/$(TOP).gtkw)
GHDL_FLAGS := --std=08 --workdir=$(BUILD_DIR)

.PHONY: sim wave

sim:
	mkdir -p "$(BUILD_DIR)"
	$(GHDL) -a $(GHDL_FLAGS) $(SOURCES)
	$(GHDL) --elab-run $(GHDL_FLAGS) $(TOP) --assert-level=error --vcd="$(WAVE_FILE)"

wave: sim
	$(GTKWAVE) "$(WAVE_FILE)" $(WAVE_SETUP)
