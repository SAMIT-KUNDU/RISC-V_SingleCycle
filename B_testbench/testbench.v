module tb_top;
reg clk,reset;
top uut(.clk(clk),.reset(reset));

initial begin
    clk=0;
    reset=1;
    #12;
    reset=0;
    #400;
end
always begin
   #5 clk=~clk;
end
initial begin
    $dumpfile("processor.vcd");
    $dumpvars(0,tb_top);
    #600$finish;
end
endmodule
