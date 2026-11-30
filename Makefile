GHDL ?= $(or $(wildcard .tools/ghdl/usr/bin/ghdl),ghdl)
GTKWAVE ?= gtkwave
TOP ?= tb_mux_4to1
MUX2_SOURCES := es01/mux2to1_structural.vhd es01/mux2to1_behavioral.vhd
MUX4_SOURCES := es01/mux2to1_structural.vhd es01/mux4to1_structural.vhd es01/mux4to1_behavioral.vhd
SOURCES_tb_mux_2to1 := $(MUX2_SOURCES) es01/tb.vhd
SOURCES_tb_mux_4to1 := $(MUX4_SOURCES) es01/tb_mux_4to1.vhd
SOURCES ?= $(or $(SOURCES_$(TOP)),$(wildcard rtl/*.vhd) sim/$(TOP).vhd)
BUILD_DIR := build
WAVE_FILE := $(BUILD_DIR)/$(TOP).vcd
WAVE_SETUP ?= $(firstword $(wildcard es01/$(TOP).gtkw sim/$(TOP).gtkw))
GHDL_FLAGS := --std=08 --workdir=$(BUILD_DIR)

.PHONY: sim wave es01

sim:
	mkdir -p "$(BUILD_DIR)"
	$(GHDL) -a $(GHDL_FLAGS) $(SOURCES)
	$(GHDL) --elab-run $(GHDL_FLAGS) $(TOP) --assert-level=error --vcd="$(WAVE_FILE)"

wave: sim
	$(GTKWAVE) "$(WAVE_FILE)" $(WAVE_SETUP)

es01:
	$(MAKE) sim TOP=tb_mux_2to1
	$(MAKE) sim TOP=tb_mux_4to1
