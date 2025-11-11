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

    /* svlint off unpacked_array */
    (* ram_style = "block" *)
    logic[WIDTH - 1:0] memory[DEPTH - 1:0];
    /* svlint on unpacked_array */

    initial $readmemh(MEMORY_FILE, memory);

    always_ff @(posedge i_clock)
        o_read_data <= memory[i_read_address];

    always_ff @(posedge i_clock)
        /* svlint off explicit_if_else */
        if (i_write_enable) memory[i_write_address] <= i_write_data;
        /* svlint on explicit_if_else */

endmodule
