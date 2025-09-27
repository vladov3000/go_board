/*
 * Convert binary to a hex digit on a seven segment display. The output segments
 * are 0 when they should be bright and 1 when they should be dim.
 *
 * The segments are arranged as follows:
 *     ┌───────────┐
 *     │     0     │
 * ┌───┼───────────┼───┐
 * │   │           │   │
 * │ 5 │           │ 1 │
 * │   │           │   │
 * └───┼───────────┼───┘
 *     │     6     │
 * ┌───┼───────────┼───┐
 * │   │           │   │
 * │ 4 │           │ 2 │
 * │   │           │   │
 * └───┼───────────┼───┘
 *     │     3     │
 *     └───────────┘
 */

module SegmentDisplay
    ( input  logic      i_clock
    , input  logic[3:0] i_binary
    , output logic[6:0] o_segments
    );

    // Only output on rising edges to remove glitches.
    always_ff @(posedge i_clock)
        case (i_binary)
            'h0:     o_segments <= 'b1000000;
            'h1:     o_segments <= 'b1111001;
            'h2:     o_segments <= 'b0100100;
            'h3:     o_segments <= 'b0110000;
            'h4:     o_segments <= 'b0011001;
            'h5:     o_segments <= 'b0010010;
            'h6:     o_segments <= 'b0000010;
            'h7:     o_segments <= 'b1111000;
            'h8:     o_segments <= 'b0000000;
            'h9:     o_segments <= 'b0011000;
            'hA:     o_segments <= 'b0001000;
            'hB:     o_segments <= 'b0000011;
            'hC:     o_segments <= 'b1000110;
            'hD:     o_segments <= 'b0100001;
            'hE:     o_segments <= 'b0000110;
            'hF:     o_segments <= 'b0001110;
            default: o_segments <= 'b1111111;
        endcase

endmodule
