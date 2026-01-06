module Ram #
    ( parameter int DEPTH = 256
    , parameter int WIDTH = 16
    // Yosys does not support string parameters.
    , parameter MEMORY_FILE = "../output/default.mem"
    )
    ( input  logic                      i_clock
    , input  logic[$clog2(DEPTH) - 1:0] i_read_address
    , output logic[WIDTH - 1:0]         o_read_data
    , input  logic                      i_write_enable
    , input  logic[$clog2(DEPTH) - 1:0] i_write_address
    , input  logic[WIDTH - 1:0]         i_write_data
    );

    (* ram_style = "block" *)
    logic[WIDTH - 1:0] memory[DEPTH - 1:0];

    initial $readmemh(MEMORY_FILE, memory);

    always_ff @(posedge i_clock) begin
        if (i_write_enable) memory[i_write_address] <= i_write_data;
        o_read_data <= memory[i_read_address];
    end

endmodule
