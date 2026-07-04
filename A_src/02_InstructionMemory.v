module Instruction_Memory(
    input clk,
    input reset,
    input [31:0] read_address,
    output [31:0] instructions_out
);

reg [31:0] IMemory [63:0];

// Read instruction
assign instructions_out = IMemory[read_address];

// Initialize instruction memory
initial begin

    // R-type
    IMemory[0]  = 32'b00000000000000000000000000000000;      // no operation
    IMemory[4]  = 32'b0000000_11001_10000_000_01101_0110011; // add x13,x16,x25
    IMemory[8]  = 32'b0100000_00011_01000_000_00101_0110011; // sub x5,x8,x3
    IMemory[12] = 32'b0000000_00011_00010_111_00001_0110011; // and x1,x2,x3
    IMemory[16] = 32'b0000000_00101_00011_110_00100_0110011; // or x4,x3,x5

    // I-type
    IMemory[20] = 32'b000000000011_10101_000_10110_0010011; // addi x22,x21,3
    IMemory[24] = 32'b000000000001_01000_110_01001_0010011; // ori x9,x8,1

    // L-type
    IMemory[28] = 32'b000000000111_00101_010_01000_0000011; // lw x8,7(x5)
    IMemory[32] = 32'b000000000011_00011_010_01001_0000011; // lw x9,3(x3)

    // S-type
    IMemory[36] = 32'b0000000_01111_00101_010_01100_0100011; // sw x12,12(x5)
    IMemory[40] = 32'b0000000_01110_00110_010_01010_0100011; // sw x14,14(x6)

    // SB-type
    IMemory[44] = 32'h00948663; // beq x9,x9,12

end

endmodule
