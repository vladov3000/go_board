module Ram #(parameter int DEPTH = 256)
    ( input  logic       i_clock
    , input  logic[31:0] i_read_address
    , output logic[31:0] o_read_data
    , input  logic       i_write_enable
    , input  logic[31:0] i_write_address
    , input  logic[31:0] i_write_data
    );

    // Memory needs to be unpacked to be synthesized to block RAM.
    /* svlint off unpacked_array */
    logic[31:0] memory[DEPTH - 1:0];
    /* svlint on unpacked_array */

    always_ff @(posedge i_clock)
        o_read_data <= memory[i_read_address];

    always_ff @(posedge i_clock)
        /* svlint off explicit_if_else */
        if (i_write_enable) memory[i_write_address] <= i_write_data;
        /* svlint on explicit_if_else */

endmodule
