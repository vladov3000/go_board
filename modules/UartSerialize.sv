module UartSerialize
    // Clock Frequency / UART Frequency = floor(25 MHz / 115200 Hz)
    #(parameter int CLOCKS_PER_BIT = 217)
    ( input  logic      i_clock
    , input  logic      i_byte_valid
    , input  logic[7:0] i_byte
    , output logic      o_active
    , output logic      o_done
    , output logic      o_uart_tx
    );

    logic[$clog2(CLOCKS_PER_BIT) - 1:0] count;
    logic count_done = count == CLOCKS_PER_BIT - 1;

    typedef enum logic[1:0] { IDLE, START, DATA, STOP } State;

    State      state;
    logic[7:0] data_byte;
    logic[2:0] index;

    always_ff @(posedge i_clock)
        case (state)
            IDLE:    state <= i_byte_valid ? START : IDLE;
            START:   state <= count_done ? DATA : START;
            DATA:    state <= count_done & (index == 7) ? STOP : DATA;
            STOP:    state <= count_done ? IDLE : STOP;
            default: state <= IDLE;
        endcase

    always_ff @(posedge i_clock)
        if (state == IDLE) data_byte <= i_byte;
        else               data_byte <= data_byte;

    always_ff @(posedge i_clock)
        if ((state == IDLE) | count_done) count <= 0;
        else                              count <= count + 1;

    always_ff @(posedge i_clock)
        if (state == START)  index <= 0;
        else if (count_done) index <= index + 1;
        else                 index <= index;

    assign o_active = (state == START) | (state == DATA) | (state == STOP);
    assign o_done   = (state == STOP) & count_done;

    always_ff @(posedge i_clock)
        if (state == START)     o_uart_tx <= 0;
        else if (state == DATA) o_uart_tx <= data_byte[index];
        else                    o_uart_tx <= 1;

endmodule
