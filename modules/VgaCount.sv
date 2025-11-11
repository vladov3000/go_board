module VgaCount #
    ( parameter int COLUMNS = 800
    , parameter int ROWS    = 525
    )
    ( input  logic                        i_clock
    , output logic[$clog2(COLUMNS) - 1:0] o_column
    , output logic[$clog2(ROWS   ) - 1:0] o_row
    );

    logic[$clog2(COLUMNS) - 1:0] column;
    logic[$clog2(ROWS   ) - 1:0] row;

    logic last_column = column == COLUMNS - 1;
    logic last_row    = row    == ROWS    - 1;

    always_ff @(posedge i_clock)
        if (last_column) column <= 0;
        else             column <= column + 1;

    always_ff @(posedge i_clock)
        if (last_column) row <= last_row ? 0 : row + 1;
        else             row <= row;

    assign o_column = column;
    assign o_row    = row;

endmodule
