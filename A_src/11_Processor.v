//all modules instantiate here...
module top(clk,reset) ;
input clk,reset;
wire[31:0] PC_top,instruction_top,Rd1_top,Rd2_top,ImmExt_top,mux1_top,Sum_out_top,NextoPC_top,PCin_top,address_top,Memdata_top,Writeback_top;
wire RegWrite_top,ALUsrc_top,zero_top,branch_top,sel2_top,MemtoReg_top,MemWrite_top,MemRead_top;
wire[1:0]ALUOp_top;
wire[3:0]control_top;


//Program Counter 
 Program_Counter PC(.clk(clk),.reset(reset),.PC_in(PCin_top),.PC_out(PC_top));

//PC Adder
 PCplus4 PC_Adder(.fromPC(PC_top),.NextoPC(NextoPC_top));

 //instruction memory
Instruction_Memory Inst_Memory(.clk(clk),.reset(reset),.read_address(PC_top),.instructions_out(instruction_top));

//Register File
Reg_File Reg_File (.clk(clk),.reset(reset),.RegWrite( RegWrite_top),.Rs1(instruction_top[19:15]),.Rs2(instruction_top[24:20]),.Rd(instruction_top[11:7]),.write_data(Writeback_top),.read_data1(Rd1_top),.read_data2(Rd2_top));

//Immediate Generator
ImmGen ImmGen(.opcode(instruction_top[6:0]),.instruction(instruction_top),.ImmExt(ImmExt_top));

//Control Unit
Control_Unit Control_Unit(.instruction(instruction_top[6:0]),.Branch(branch_top),.MemWrite(MemWrite_top),.MemRead(MemRead_top),.MemtoReg(MemtoReg_top),.ALUOp(ALUOp_top),.ALUSrc(ALUsrc_top),.RegWrite(RegWrite_top));

//ALU CONTROL
ALU_Control ALU_Control(.ALUOp(ALUOp_top),.fun7(instruction_top[30]),.fun3(instruction_top[14:12]),.Control_out(control_top));

//ALU
ALU_unit ALU(.A(Rd1_top),.B(mux1_top), .Control_in(control_top),.ALU_Result(address_top),.zero(zero_top));

//ALU MUX
Mux1 ALU_mux(.sel1(ALUsrc_top),.A1(Rd2_top),.B1(ImmExt_top),.Mux1_out(mux1_top));

//Adder
Adder Adder(.in_1(PC_top),.in_2(ImmExt_top) ,.Sum_out(Sum_out_top));


//AND gate
AND_logic AND(.branch(branch_top),.zero(zero_top),.and_out(sel2_top));

//Adder Mux
Mux2 Adder_mux(.sel2(sel2_top),.A2(NextoPC_top),.B2(Sum_out_top),.Mux2_out(PCin_top));

//Data Memory
Data_Memory Data_mem(.clk(clk),.reset(reset),.MemWrite(MemWrite_top),.MemRead(MemRead_top),.read_address(address_top),.Write_data(Rd2_top),.MemData_out(Memdata_top));

//Memory Mux
Mux3 Memory_mux (.sel3(MemtoReg_top),.A3(address_top),.B3(Memdata_top),.Mux3_out(Writeback_top));
  
endmodule
