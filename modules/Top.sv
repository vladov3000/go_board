module Top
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

    logic      rx_byte_valid;
    logic[7:0] rx_byte;

    UartDeserialize uart_deserialize
        ( .i_clock
        , .i_uart_rx
        , .o_byte_valid(rx_byte_valid)
        , .o_byte(rx_byte)
        );

    HexDisplay hex_display
        ( .i_clock
        , .i_binary(rx_byte)
        , .o_right_segments
            ({ o_segment_1g
            ,  o_segment_1f
            ,  o_segment_1e
            ,  o_segment_1d
            ,  o_segment_1c
            ,  o_segment_1b
            ,  o_segment_1a
            })
        , .o_left_segments
            ({ o_segment_0g
            ,  o_segment_0f
            ,  o_segment_0e
            ,  o_segment_0d
            ,  o_segment_0c
            ,  o_segment_0b
            ,  o_segment_0a
            })
        );

    UartSerialize uart_serialize
        ( .i_clock
        , .i_byte_valid(rx_byte_valid)
        , .i_byte(rx_byte)
        , .o_uart_tx
        );

    assign o_led0        = 0;
    assign o_led1        = 0;
    assign o_led2        = 0;
    assign o_led3        = 0;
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

endmodule
