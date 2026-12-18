`timescale 1 ns/100 ps
`define CLK_PERIOD 20 //ns
module tb_interrupt_generator();
    reg sys_clk = 0, sys_rst = 0, int_en = 0, int_clr = 0, sig_in = 0;
    wire int_out;
    interrupt_generator interrupt_generator_inst(sys_clk, sys_rst, int_en, int_clr, sig_in, int_out);
    initial begin
        forever begin
            #(`CLK_PERIOD/2) sys_clk = ~sys_clk;
        end
    end

    initial begin
        sys_rst = 1;
        #(`CLK_PERIOD * 5);
        #1; //ns
        sys_rst = 0;


        int_en = 1;
        sig_in = 1;
        #(`CLK_PERIOD * 5);
        int_clr = 1;
        sig_in = 0;
        #(`CLK_PERIOD);
        int_clr = 0;
        

        int_en = 0;
        sig_in = 1;
        #(`CLK_PERIOD * 5);
        $finish;
    end
endmodule