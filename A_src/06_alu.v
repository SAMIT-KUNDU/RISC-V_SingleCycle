module ALU_unit(A,B,Control_in,ALU_Result,zero);
input[31:0]A,B;
input [3:0] Control_in;
output reg zero;
output reg[31:0]ALU_Result;
always@(Control_in or A or B)
begin
    case(Control_in)
    4'b0000: begin zero<=0;ALU_Result<=A & B;end
    4'b0001: begin zero<=0;ALU_Result<=A|B ;end
    4'b0010: begin zero<=0;ALU_Result<=A+B;end
    4'b0110: begin if(A==B)zero<=1;else zero<=0;ALU_Result<=A-B;end
    endcase
end
endmodule


 //ALU CONTROL
module ALU_Control(ALUOp,fun7,fun3,Control_out);
input fun7;
input[2:0]fun3;
input[1:0]ALUOp;
output reg[3:0]Control_out;
always@(*)
begin
    case ({ALUOp,fun7,fun3})    //   6bits
    6'b00_0_000: Control_out<=4'b0010;
    6'b01_0_000: Control_out<=4'b0110;
    6'b10_0_000: Control_out<=4'b0010;
    6'b10_1_000: Control_out<=4'b0110;
    6'b10_0_111: Control_out<=4'b0000;
    6'b10_0_110: Control_out<=4'b0001;
    endcase
end
endmodule

