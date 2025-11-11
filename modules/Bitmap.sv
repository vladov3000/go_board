module Bitmap
    ( input  logic      i_clock
    , input  logic[6:0] i_index
    , input  logic[2:0] i_column
    , input  logic[2:0] i_row
    , output logic      o_bit
    );

    logic[63:0] read_data;
    Ram #
        ( .DEPTH(128)
        , .WIDTH(64)
        , .MEMORY_FILE("output/bitmap.mem")
        ) ram
        ( .i_clock        (i_clock)
        , .i_read_address (i_index)
        , .o_read_data    (read_data)
        , .i_write_enable (1'h0)
        , .i_write_address(7'h0)
        , .i_write_data   (64'h0)
        );

    assign o_bit = read_data[8 * i_row + i_column];

endmodule
