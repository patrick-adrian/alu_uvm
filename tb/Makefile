XVLOG = xvlog
XELAB = xelab
XSIM  = xsim

# Runtime test selection. Override with: make simulate TEST=my_test
TEST ?= alu_test

# Optional random seed for xsim.
SEED ?=

TOP      := tb_top
SNAPSHOT := sim

DUT_SV := ../dut/alu.sv
TB_SV  := alu_if.sv alu_tb_pkg.sv tb_top.sv
SRC_SV := $(DUT_SV) $(TB_SV)

INCLUDES := .
UVM_VERSION := 1.2

.PHONY: all compile elab run simulate waves clean help

all: simulate

compile:
	$(XVLOG) --sv --uvm_version $(UVM_VERSION) -L uvm $(SRC_SV) $(addprefix -i ,$(INCLUDES))

elab:
	$(XELAB) $(TOP) -s $(SNAPSHOT) --uvm_version $(UVM_VERSION) -L uvm --timescale 1ns/1ps --debug typical

run:
	$(XSIM) $(SNAPSHOT) -runall -testplusarg UVM_TESTNAME=$(TEST) $(if $(SEED),-sv_seed $(SEED),)

simulate: compile elab run

waves:
	$(XSIM) $(SNAPSHOT) -gui

clean:
	rm -rf xsim.dir *.jou *.log *.pb *.wdb *.wcfg

help:
	@echo "Usage: make [target] TEST=<test> [SEED=<n>]"
	@echo "  TEST = runtime UVM test name (default: alu_test)"
	@echo "  SEED = optional random seed passed to xsim (-sv_seed SEED)"
	@echo ""
	@echo "Examples:"
	@echo "  make simulate"
	@echo "  make simulate TEST=alu_test SEED=1234"
