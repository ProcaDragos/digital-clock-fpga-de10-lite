module bram #(parameter ADDR_WIDTH=12,
		parameter DATA_WIDTH=5
)
(
input clk,we
input [ADDR_WIDTH-1:0] addr_in,
input [DATA_WIDTH-1:0] data_in,
output reg [DATA_WIDTH-1:0] data_out
);
reg [DATA_WIDTH-1:0] ram [2**ADDR_WIDTH-1:0];

always @(posedge clk)
begin
if(we)
ram[addr_in] <=data_in;
data_out<=ram[addr_in];
end
endmodule
