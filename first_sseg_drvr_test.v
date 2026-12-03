`timescale 1ns / 1ps
module first_sseg_drvr_test (
    input  wire [2:0] X,       // SW2 - SW0 connected to input X
    output wire [6:0] sseg,    // Seven-segment display
    output wire [7:0] AN,      // Anodes
    output wire       DP       // Decimal point
);

    // Connect input X to both active_digit and num
    first_sseg_driver driver_inst (
        .active_digit(X),
        .num({1'b0, X}),       // Zero-extend 3-bit X to 4-bit num
        .DP_ctrl(1'b1),        // Turn off decimal point
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule