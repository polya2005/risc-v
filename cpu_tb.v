`timescale 1ns/1ps

module cpu_tb;
    reg clk = 0;
    reg rst = 1;
    cpu dut (
        .clk(clk),
        .rst(rst)
    );

    integer i;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, cpu_tb);
        
        for (i = 0; i < 32; i = i + 1) begin
            $dumpvars(0, dut.regs[i]);
        end

        // Reset the CPU
        #5 rst = 0;
        #5 rst = 1;

        #2000 $finish;
    end

    always #5 clk = ~clk;
endmodule