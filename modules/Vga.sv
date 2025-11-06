module Vga #
    ( parameter int TOTAL_COLUMNS          = 800
    , parameter int TOTAL_ROWS             = 525
    , parameter int ACTIVE_COLUMNS         = 640
    , parameter int ACTIVE_ROWS            = 480
    , parameter int FRONT_PORCH_HORIZONTAL = 18
    , parameter int BACK_PORCH_HORIZONTAL  = 50
    , parameter int FRONT_PORCH_VERTICAL   = 10
    , parameter int BACK_PORCH_VERTICAL    = 33
    )
    ( input  logic                              i_clock
    , input  logic[2:0]                         i_red
    , input  logic[2:0]                         i_green
    , input  logic[2:0]                         i_blue
    , output logic[$clog2(TOTAL_COLUMNS - 1):0] o_column
    , output logic[$clog2(TOTAL_ROWS    - 1):0] o_row
    , output logic                              o_vga_hsync
    , output logic                              o_vga_vsync
    , output logic[2:0]                         o_red
    , output logic[2:0]                         o_green
    , output logic[2:0]                         o_blue
    );

    logic[$clog2(TOTAL_COLUMNS - 1):0] column;
    logic[$clog2(TOTAL_ROWS    - 1):0] row;

    logic last_column = column == TOTAL_COLUMNS - 1;
    logic last_row    = row    == TOTAL_ROWS    - 1;

    always_ff @(posedge i_clock)
        if (last_column) column <= 0;
        else             column <= column + 1;

    always_ff @(posedge i_clock)
        if (last_column) row <= last_row ? 0 : row + 1;
        else             row <= row;

    assign o_column = column;
    assign o_row    = row;

    logic left  = column < FRONT_PORCH_HORIZONTAL + ACTIVE_COLUMNS;
    logic right = column > TOTAL_COLUMNS - BACK_PORCH_HORIZONTAL - 1;

    always_ff @(posedge i_clock)
        if (left | right) o_vga_hsync <= 1;
        else              o_vga_hsync <= 0;

    logic top    = row < FRONT_PORCH_VERTICAL + ACTIVE_ROWS;
    logic bottom = row > TOTAL_ROWS - BACK_PORCH_VERTICAL - 1;

    always_ff @(posedge i_clock)
        if (top | bottom) o_vga_vsync <= 1;
        else              o_vga_vsync <= 0;

    logic visible = (column < ACTIVE_COLUMNS) & (row < ACTIVE_ROWS);

    always_ff @(posedge i_clock) o_red   <= visible ? i_red   : 0;
    always_ff @(posedge i_clock) o_green <= visible ? i_green : 0;
    always_ff @(posedge i_clock) o_blue  <= visible ? i_blue  : 0;

endmodule
