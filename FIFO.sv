module FIFO  
#(
    parameter BUFFER_SIZE = 16,
    parameter DATA_BITS = 32
) 
(
    input   logic clk,
    input   logic rst,

    input   logic wr_en,
    input   logic rd_en,

    input   logic [DATA_BITS-1:0] wr_data,
    output  logic [DATA_BITS-1:0] rd_data,
    output  logic ready,
    output  logic empty
);
    localparam SIZE_BITS = $clog2(BUFFER_SIZE);

    logic [BUFFER_SIZE-1:0][DATA_BITS-1:0] buffer;
    logic [SIZE_BITS:0] head_ptr, head_ptr_next;
    logic [SIZE_BITS:0] tail_ptr, tail_ptr_next;

    assign head_ptr_next = rd_en ? head_ptr + 1 : head_ptr;
    assign tail_ptr_next = wr_en ? tail_ptr + 1 : tail_ptr;
    assign ready = head_ptr[SIZE_BITS] == tail_ptr[SIZE_BITS] 
                    || head_ptr[SIZE_BITS-1:0] != tail_ptr[SIZE_BITS-1:0];
    assign empty = head_ptr == tail_ptr;

    always_ff @(posedge clk) begin
        if (rst) begin
            head_ptr <= '0;
            tail_ptr <= '0;
            buffer <= '0;

        end else begin
            if (wr_en) begin
                buffer[tail_ptr[SIZE_BITS-1:0]] <= wr_data;
            end

            if (rd_en) begin
                rd_data <= buffer[head_ptr[SIZE_BITS-1:0]];
            end

            head_ptr <= head_ptr_next;
            tail_ptr <= tail_ptr_next;
        
        end
    end




endmodule