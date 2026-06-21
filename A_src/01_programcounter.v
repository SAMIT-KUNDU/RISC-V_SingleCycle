module Program_Counter(clk,reset,PC_in,PC_out);
input clk,reset;
input [31:0]PC_in;
output reg[31:0]PC_out;
always@(posedge clk or posedge reset)
begin
    if(reset)
        PC_out<=32'b00;
    else   
        PC_out<=PC_in;              
end
endmodule 
 
 //PC+4(in bytes)for pointing towards next instruction address
 module PCplus4(fromPC,NextoPC);
 input[31:0]fromPC;
 output[31:0]NextoPC;
 assign NextoPC=4+fromPC;
 endmodule