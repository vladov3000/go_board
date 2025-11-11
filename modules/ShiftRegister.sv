module ShiftRegister #
    ( parameter int WIDTH = 32
    , parameter int DEPTH = 2
    )
    ( input  logic                           i_clock
    , input  logic[WIDTH - 1:0]              i_data
    , output logic[DEPTH - 1:0][WIDTH - 1:0] o_data
    );

    logic[DEPTH - 1:0][WIDTH - 1:0] stages;

    always_ff @(posedge i_clock)
        stages[0] <= i_data;

    for (genvar i = 1; i <= DEPTH - 1; i = i + 1)
        always_ff @(posedge i_clock)
            stages[i] <= stages[i - 1];

    assign o_data = stages;

endmodule
