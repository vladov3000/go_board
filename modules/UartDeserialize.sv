module UartDeserialize
    // floor(Clock Frequency / UART Frequency) = floor(25 MHz / 115200 Hz) = 217
    #(parameter int CLOCKS_PER_BIT = 217)
    ( input  logic      i_clock
    , input  logic      i_uart_rx
    , output logic      o_byte_valid
    , output logic[7:0] o_byte
    );

    typedef enum logic[1:0] { IDLE, START, DATA, STOP } State;

    State                                state;
    logic [$clog2(CLOCKS_PER_BIT) - 1:0] count;
    logic[2:0]                           index;

    logic counted_half = count == (CLOCKS_PER_BIT - 1) / 2;
    logic count_done   = count == CLOCKS_PER_BIT - 1;

    State next_start_state = i_uart_rx ? IDLE : DATA;

    State next_state;
    always_comb
        case (state)
            IDLE   : next_state = i_uart_rx ? IDLE : START;
            START  : next_state = counted_half ? next_start_state : START;
            DATA   : next_state = count_done & (index == 7) ? STOP : DATA;
            STOP   : next_state = count_done ? IDLE : STOP;
            default: next_state = IDLE;
        endcase

    always_ff @(posedge i_clock)
        state <= next_state;

    always_ff @(posedge i_clock)
        if (((state == START) & counted_half) | count_done) count <= 0;
        else                                                count <= count + 1;

    always_ff @(posedge i_clock)
        if (state == IDLE)                     index <= 0;
        else if ((state == DATA) & count_done) index <= index + 1;
        else                                   index <= index;

    always_ff @(posedge i_clock)
        o_byte_valid <= (state == STOP) & count_done;

    always_ff @(posedge i_clock)
        if ((state == DATA) & count_done) o_byte[index] <= i_uart_rx;
        else                              o_byte[index] <= o_byte[index];

endmodule
