TOPLEVEL_LANG = verilog
VERILOG_SOURCES = $(PWD)/fifo.v
TOPLEVEL = fifo
MODULE = test_fifo

SIM = icarus
WAVES = 1
EXTRA_ARGS += -D__ICARUS__

include $(shell cocotb-config --makefiles)/Makefile.sim