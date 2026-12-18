module interrupt_generator(sys_clk, sys_rst, int_en, int_clr, sig_in, int_out);
    input wire sys_clk, sys_rst, int_en, int_clr, sig_in;
    output reg int_out = 0;
    reg sig_in_prev = 0;

    always@(posedge sys_clk) begin
        sig_in_prev <= sig_in;
        if (int_clr) begin
            int_out <= 0;
        end
        if (sys_rst) begin
            int_out <= 0;
        end else if (int_en == 1 && sig_in == 1 && sig_in_prev == 0) begin
            int_out <= 1;
        end
    end

endmodule