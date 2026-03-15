module sync_ram (
    input clk,
    input we,                 // write enable
    input [3:0] addr,         // address (16 locations)
    input [7:0] data_in,      // input data
    output reg [7:0] data_out // output data
);

reg [7:0] mem [15:0];        // 16 x 8 RAM

always @(posedge clk)
begin
    if (we)
        mem[addr] <= data_in;   // write operation
    else
        data_out <= mem[addr];  // read operation
end

endmodule