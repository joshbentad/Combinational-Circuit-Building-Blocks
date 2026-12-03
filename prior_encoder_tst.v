`timescale 1ns / 1ps
module prior_encoder_test (
    input  wire [15:0] SW,      // 16 switches (SW15 highest priority)
    output wire [6:0]  sseg,    // Seven-segment LED display segments
    output wire [7:0]  AN,      // Anode enable signals for digits
    output wire        DP       // Decimal point control
);

    wire [3:0] enc_out;

    // Instantiate 16-to-4 priority encoder from starter code
    priority_encoder_generic #(
        .N(16)
    ) pe_inst (
        .in(SW),
        .out(enc_out)
    );

    // Instantiate Hexadecimal to Seven-Segment Decoder from starter code
    hex2sseg hex_inst (
        .hex(enc_out),
        .sseg(sseg)
    );

    // Turn ON digit 0 (AN0 active low), turn off all other anodes
    assign AN = 8'b1111_1110;

    // Turn off decimal point (active-low)
    assign DP = 1'b1;

endmodule