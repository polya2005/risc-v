module cpu (input clk, input rst);
  reg [31:0] pc;
  wire [31:0] instr;
  
  // instruction memory
  imem imem0 (
    .pc(pc),
    .instr(instr)
  );

  wire [6:0] opcode = instr[6:0];
  wire [4:0] rd = instr[11:7];
  wire [2:0] funct3 = instr[14:12];
  wire [4:0] rs1 = instr[19:15];
  wire [4:0] rs2 = instr[24:20];
  wire [6:0] funct7 = instr[31:25];

  wire signed [31:0] imm_i = {{20{instr[31]}}, instr[31:20]}; // I-type
  wire [31:0] imm_i_unsigned = imm_i;
  wire [4:0] uimm5 = instr[24:20];

  // registers
  reg signed [31:0] regs [0:31];
  wire [31:0] regs_unsigned [0:31];
  genvar i;
  generate
    for (i = 0; i < 32; i = i + 1) begin: reg_unsigned
      assign regs_unsigned[i] = regs[i];
    end
  endgenerate

  initial begin
    regs[0] <= 0;
  end

  // reset
  always @(negedge rst) begin
    pc <= 0;
  end

  // program counter
  always @(posedge clk) begin
    if (rst) begin
      case (opcode)
        7'b0010011: // I-type
          case (funct3)
            3'b000: begin // addi
              if (rd != 0) regs[rd] <= regs[rs1] + imm_i;
              pc <= pc + 4;
            end
            3'b001: begin // slli
              if (rd != 0) regs[rd] <= regs[rs1] << uimm5;
              pc <= pc + 4;
            end
            3'b010: begin // slti
              if (rd != 0) regs[rd] <= (regs[rs1] < imm_i) ? 1 : 0;
              pc <= pc + 4;
            end
          endcase
      endcase
    end
  end
endmodule