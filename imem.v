module imem(input [31:0] pc, output [31:0] instr);
    reg [31:0] mem [0:65535];
    initial begin
        $readmemh("program/program.hex", mem);
    end
    assign instr = mem[pc[17:2]];
endmodule