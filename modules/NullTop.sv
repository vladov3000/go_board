module NullTop
    ( input  logic i_clock

    , output logic o_led0
    , output logic o_led1
    , output logic o_led2
    , output logic o_led3

    , input  logic i_switch0
    , input  logic i_switch1
    , input  logic i_switch2
    , input  logic i_switch3

    , output logic o_segment_0a
    , output logic o_segment_0b
    , output logic o_segment_0c
    , output logic o_segment_0d
    , output logic o_segment_0e
    , output logic o_segment_0f
    , output logic o_segment_0g

    , output logic o_segment_1a
    , output logic o_segment_1b
    , output logic o_segment_1c
    , output logic o_segment_1d
    , output logic o_segment_1e
    , output logic o_segment_1f
    , output logic o_segment_1g

    , input  logic i_uart_rx
    , output logic o_uart_tx

    , output logic o_vga_hsync
    , output logic o_vga_vsync
    , output logic o_vga_red_0
    , output logic o_vga_red_1
    , output logic o_vga_red_2
    , output logic o_vga_green_0
    , output logic o_vga_green_1
    , output logic o_vga_green_2
    , output logic o_vga_blue_0
    , output logic o_vga_blue_1
    , output logic o_vga_blue_2

    , inout tri b_pmod_1
    , inout tri b_pmod_2
    , inout tri b_pmod_3
    , inout tri b_pmod_4
    , inout tri b_pmod_7
    , inout tri b_pmod_8
    , inout tri b_pmod_9
    , inout tri b_pmod_10
    );

    assign o_led0        = 0;
    assign o_led1        = 0;
    assign o_led2        = 0;
    assign o_led3        = 0;

    assign o_uart_tx     = 1;

    assign o_vga_hsync   = 0;
    assign o_vga_vsync   = 0;

    assign o_vga_red_0   = 0;
    assign o_vga_red_1   = 0;
    assign o_vga_red_2   = 0;
    assign o_vga_green_0 = 0;
    assign o_vga_green_1 = 0;
    assign o_vga_green_2 = 0;
    assign o_vga_blue_0  = 0;
    assign o_vga_blue_1  = 0;
    assign o_vga_blue_2  = 0;

    assign o_segment_0a = 1;
    assign o_segment_0b = 1;
    assign o_segment_0c = 1;
    assign o_segment_0d = 1;
    assign o_segment_0e = 1;
    assign o_segment_0f = 1;
    assign o_segment_0g = 1;
    assign o_segment_1a = 1;
    assign o_segment_1b = 1;
    assign o_segment_1c = 1;
    assign o_segment_1d = 1;
    assign o_segment_1e = 1;
    assign o_segment_1f = 1;
    assign o_segment_1g = 1;

endmodule
