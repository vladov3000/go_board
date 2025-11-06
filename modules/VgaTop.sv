module VgaTop #
    ( parameter int TOTAL_COLUMNS          = 800
    , parameter int TOTAL_ROWS             = 525
    , parameter int ACTIVE_COLUMNS         = 640
    , parameter int ACTIVE_ROWS            = 480
    , parameter int FRONT_PORCH_HORIZONTAL = 18
    , parameter int BACK_PORCH_HORIZONTAL  = 50
    , parameter int FRONT_PORCH_VERTICAL   = 10
    , parameter int BACK_PORCH_VERTICAL    = 33
    )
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

    assign o_led0    = 0;
    assign o_led1    = 0;
    assign o_led2    = 0;
    assign o_led3    = 0;

    assign o_uart_tx = 1;

    Vga #
        ( .TOTAL_COLUMNS         (TOTAL_COLUMNS)
        , .TOTAL_ROWS            (TOTAL_ROWS)
        , .ACTIVE_COLUMNS        (ACTIVE_COLUMNS)
        , .ACTIVE_ROWS           (ACTIVE_ROWS)
        , .FRONT_PORCH_HORIZONTAL(FRONT_PORCH_HORIZONTAL)
        , .BACK_PORCH_HORIZONTAL (BACK_PORCH_HORIZONTAL)
        , .FRONT_PORCH_VERTICAL  (FRONT_PORCH_VERTICAL)
        , .BACK_PORCH_VERTICAL   (BACK_PORCH_VERTICAL)
        ) vga_porch
        ( .i_clock
        , .i_red  (3'b000)
        , .i_green(3'b000)
        , .i_blue (3'b111)
        , .o_vga_hsync
        , .o_vga_vsync
        , .o_red  ({   o_vga_red_2,   o_vga_red_1,   o_vga_red_0 })
        , .o_green({ o_vga_green_2, o_vga_green_1, o_vga_green_0 })
        , .o_blue ({  o_vga_blue_2,  o_vga_blue_1,  o_vga_blue_0 })
        );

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
