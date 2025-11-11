module UartDeserialize
    // Clock Frequency / UART Frequency = floor(25 MHz / 115200 Hz)
    #(parameter int CLOCKS_PER_BIT = 217)
    ( input  logic      i_clock
    , input  logic      i_uart_rx
    , output logic      o_byte_valid
    , output logic[7:0] o_byte
    );

    // Buffer to account for metastability.
    logic rx_buffer;
    always_ff @(posedge i_clock)
        rx_buffer <= i_uart_rx;

    logic rx_bit;
    always_ff @(posedge i_clock)
        rx_bit <= rx_buffer;

    logic [$clog2(CLOCKS_PER_BIT) - 1:0] count;
    logic count_half_done = count == CLOCKS_PER_BIT / 2;
    logic count_done      = count == CLOCKS_PER_BIT - 1;

    logic start_signal = ~rx_bit;

    typedef enum logic[1:0] { IDLE, START, DATA, STOP } State;

    State      state;
    logic[2:0] index;
    always_ff @(posedge i_clock)
        case (state)
            IDLE   : state <= start_signal ? START : IDLE;
            START  : state <=
                count_half_done ? (start_signal ? DATA : IDLE) : START;
            DATA   : state <= count_done & (index == 7) ? STOP : DATA;
            STOP   : state <= count_done ? IDLE : STOP;
            default: state <= IDLE;
        endcase

    assign o_byte_valid = (state == STOP) & count_done;

    always_ff @(posedge i_clock)
        if ((state == IDLE) | count_done) count <= 0;
        else                              count <= count + 1;

    always_ff @(posedge i_clock)
        if (state == START)  index <= 0;
        else if (count_done) index <= index + 1;
        else                 index <= index;

    always_ff @(posedge i_clock)
        if (state == DATA) o_byte[index] <= rx_bit;
        else               o_byte[index] <= o_byte[index];

endmodule
