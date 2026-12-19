# Interrupt_Generator_Lab5_SG
# Overview
    This project is about coding a module in Verilog that generates an interrupt on the rising edge of an input signal, and then connecting that interrupt to the processor on a FPGA board.
    The board chosen in my specific implementation is the Zybo Z7-20. The language used is Verilog, and the tool used is Vivado 2023.2.
    The project is split into two parts. Part 1 (HDL) is the interrupt generator module and its testbench. Part 2 (SoC) is a Vivado block design that connects the interrupt generator, packaged as an AXI peripheral IP, to the Zynq processing system.
# Design Summary
    Part 1 - HDL
    The interrupt generator module (interrupt_generator.v) takes sys_clk, sys_rst, int_en, int_clr, and sig_in as inputs and outputs int_out. Every clock cycle, the module saves the last value of sig_in in a register called sig_in_prev. It uses that register to detect a rising edge, which is when sig_in is 1 and sig_in_prev is 0. When a rising edge is detected and int_en is 1, int_out is set to 1. int_out is latched, so it stays high even after sig_in goes back low, until int_clr or sys_rst clears it back to 0. When int_en is 0, rising edges of sig_in are ignored and int_out does not assert. sys_rst is active high and synchronous.

    Part 2 - SoC
    The block design (int_gen_bd_sg) has four main blocks. The Zynq processing system (processing_system7_0) provides the clock (FCLK_CLK0), the reset, and the M_AXI_GP0 master port. The AXI interconnect (ps7_0_axi_periph) connects M_AXI_GP0 to the S00_AXI port of the interrupt generator IP (Interrupt_Generator_0), which has a 6-bit address. The processor system reset block (rst_ps7_0_50M) creates the active low peripheral reset for the interconnect and the IP from FCLK_RESET0_N, using the 50 MHz fabric clock. The int_out signal of the IP is connected to the IRQ_F2P input of the processing system, so the processor receives it as a fabric to processor interrupt. The top level is int_gen_bd_sg_wrapper.v, which Vivado generated, and it only forwards the DDR and FIXED_IO pins of the processing system.
# Verification and Results
    I created one testbench for the interrupt generator module, tb_interrupt_generator.v. It uses a 20 ns clock (50 MHz) and is split into three steps. The waveform for each step is saved as a screenshot with comments in ".\Part_1_HDL\Interrupt_Generator\step1.png", "step2.png", and "step3.png", and the waveform configuration is saved in "tb_interrupt_generator_behav.wcfg".

    For step 1, sys_rst is held high for 5 rising edges to check that int_out stays at zero while the module is in reset.

    For step 2, int_en and sig_in are both set to 1 and held for 5 rising edges. This checks that int_out detects the rising edge of sig_in and stays high, since int_clr has not been asserted yet.

    For step 3, int_clr is asserted for one clock cycle while sig_in goes low, which checks that int_out clears. Then int_en is set to 0 and sig_in is set back to 1 for 5 rising edges. This checks that int_out does NOT assert on a rising edge of sig_in when int_en is low.

    All the tests eventually passed.

# Known Issues or Limitations
    --empty
# References
    --empty
