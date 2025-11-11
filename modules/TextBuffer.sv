module TextBuffer #
    ( parameter int COLUMNS = 80
    , parameter int ROWS    = 60
    )
    ( input  logic                        i_clock
    , input  logic                        i_reset
    , input  logic[$clog2(COLUMNS) - 1:0] i_read_column
    , input  logic[$clog2(ROWS   ) - 1:0] i_read_row
    , output logic[7:0]                   o_read_character
    , input  logic                        i_write_enable
    , input  logic[7:0]                   i_write_character
    );

    logic[$clog2(COLUMNS * ROWS) - 1:0] read_address;
    assign read_address = COLUMNS * i_read_row + i_read_column;

    logic[$clog2(COLUMNS * ROWS) - 1:0] cursor;
    always_ff @(posedge i_clock)
        if (i_reset)             cursor <= 0;
        else if (i_write_enable) cursor <= cursor + 1;
        else                     cursor <= cursor;

    Ram #
        ( .DEPTH(COLUMNS * ROWS)
        , .WIDTH(8)
        ) ram
        ( .i_clock        (i_clock)
        , .i_read_address (read_address)
        , .o_read_data    (o_read_character)
        , .i_write_enable (i_write_enable)
        , .i_write_address(cursor)
        , .i_write_data   (i_write_character)
        );

endmodule
