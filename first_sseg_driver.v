`timescale 1ns / 1ps
module first_sseg_driver (
    input  wire [2:0] active_digit, // 3-bit digit selector
    input  wire [3:0] num,          // 4-bit value to display
    input  wire       DP_ctrl,      // Decimal point control (0: ON, 1: OFF)
    output wire [6:0] sseg,         // Seven-segment output
    output wire [7:0] AN,           // Anode outputs
    output wire       DP            // Decimal point output
);

    // Step 1: Decode active_digit into active-low Anode pattern using decoder
    // 3-to-8 decoder output inverted for active-low anode selection
    wire [7:0] dec_out;
    
    decoder_generic #(
        .N(3)
    ) dec_inst (
        .in(active_digit),
        .out(dec_out)
    );

    // Anodes are active-low (0 turns ON a digit)
    assign AN = ~dec_out;

    // Step 2: Convert 4-bit number to 7-segment active-low pattern
    hex2sseg hex_inst (
        .hex(num),
        .sseg(sseg)
    );

    // Step 3: Pass DP control directly to output
    assign DP = DP_ctrl;

endmodule
