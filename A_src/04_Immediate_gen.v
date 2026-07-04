

module ImmGen(opcode, instruction, ImmExt);
    input [6:0] opcode;
    input [31:0] instruction;
    output reg [31:0] ImmExt;

    always@(*)
    begin
        case(opcode)
            // Load / I-type (20 + 12 = 32 bits)
            7'b0000011 : ImmExt <= {{20{instruction[31]}}, instruction[31:20]};

            // I-type arithmetic
            7'b0010011 : ImmExt <= {{20{instruction[31]}}, instruction[31:20]};
            
            // Store / S-type (20 + 7 + 5 = 32 bits)
            7'b0100011 : ImmExt <= {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
            
            // Branch / B-type (19 sign bits + 1 + 1 + 6 + 4 + 1 zero bit = 32 bits)
            7'b1100011 : ImmExt <= {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};
            
            default: ImmExt <= 32'b0;
        endcase
    end
endmodule
