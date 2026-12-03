`timescale 1ns / 1ps

module first_sseg_drvr (
    input  wire [2:0] active_digit, // 3-bit digit selector
    input  wire [3:0] num,          // 4-bit value to display
    input  wire       DP_ctrl,      // Decimal point control (0: ON, 1: OFF)
    output wire [6:0] ssseg,        // Seven-segment output (matching your top module)
    output wire [7:0] AN,           // Anode outputs
    output wire       DP            // Decimal point output
);

    wire [7:0] dec_out;

    // 3-to-8 decoder instance using .w and .y
    decoder_generic #(
        .N(3)
    ) dec_inst (
        .w(active_digit),   // Connected to input 'w'
        .y(dec_out)         // Connected to output 'y'
    );

    // Anodes are active-low, so invert the decoder output
    assign AN = ~dec_out;

    // Convert 4-bit number to 7-segment display output using .sseg or .ssseg
    hex2sseg hex_inst (
        .hex(num),
        .sseg(ssseg)        // Change to .ssseg(ssseg) if hex2sseg.v uses ssseg
    );

    // Pass decimal point control to output
    assign DP = DP_ctrl;

endmodule

