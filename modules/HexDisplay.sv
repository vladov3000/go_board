// Displays an unsigned integer on two segment displays.

module HexDisplay
    ( input  logic      i_clock
    , input  logic[7:0] i_binary
    , output logic[6:0] o_right_segments
    , output logic[6:0] o_left_segments
    );

    SegmentDisplay right
        ( .i_clock
        , .i_binary(i_binary[3:0])
        , .o_segments(o_right_segments)
        );

    SegmentDisplay left
        ( .i_clock
        , .i_binary(i_binary[7:4])
        , .o_segments(o_left_segments)
        );

endmodule