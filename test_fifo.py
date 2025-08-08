import cocotb
from cocotb.triggers import RisingEdge
from cocotb.clock import Clock
import random

@cocotb.test()
async def fifo_basic_test(dut):
    clock = Clock(dut.clk, 10, units="ns")
    cocotb.start_soon(clock.start())

    # Reset
    dut.rst.value = 1
    dut.wr_en.value = 0
    dut.rd_en.value = 0
    dut.din.value = 0
    await RisingEdge(dut.clk)
    dut.rst.value = 0
    await RisingEdge(dut.clk)

    # Write values
    for i in range(4):
        dut.din.value = i + 10
        dut.wr_en.value = 1
        await RisingEdge(dut.clk)
    dut.wr_en.value = 0

    # Read values
    for i in range(4):
        dut.rd_en.value = 1
        await RisingEdge(dut.clk)
        dut._log.info(f"Read value: {dut.dout.value}")
    dut.rd_en.value = 0