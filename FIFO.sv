module FIFO  
#(
    parameter SIZE = 16,
    parameter DATA_BITS = 32
) 
(
    input logic clk,
    input logic rst
);
    localparam SIZE_BITS = $clog2(SIZE);
    logic [SIZE_BITS-1:0][DATA_BITS-1:0] buffer;



endmodule