module Data_Memory(clk, reset, MemWrite, MemRead, read_address, Write_data, MemData_out);
    input clk, reset, MemWrite, MemRead;
    input [31:0] read_address, Write_data;
    output [31:0] MemData_out;

    reg [31:0] D_Memory[63:0];
    integer k;

    assign MemData_out = (MemRead) ? D_Memory[read_address] : 32'b00;

    initial begin
        D_Memory[27] = 32'd56; 
        D_Memory[17] = 32'd56; 
        D_Memory[15] = 32'd65;
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for(k = 0; k < 64; k = k + 1) begin
                D_Memory[k] <= 32'b00;
            end
        end
        else if (MemWrite) begin
            D_Memory[read_address] <= Write_data;
        end
    end

endmodule
        
    
