`timescale 1ns / 1ps
module simple_calc_first_ssseg (
    input  wire [3:0] SW_X,      // SW3 - SW0 for Input X
    input  wire [3:0] SW_Y,      // SW7 - SW4 for Input Y
    input  wire [1:0] SW_digit,  // SW9 - SW8 for active digit selection (4, 5, 6, 7)
    input  wire [1:0] op_sel,    // SW15 - SW14 for operator select
    output wire [6:0] sseg,      // Seven-segment outputs
    output wire [7:0] AN,        // Anode outputs
    output wire       DP,        // Decimal point
    output wire       c_out,     // LED14: Carry Out
    output wire       overflow   // LED15: Overflow
);

    wire [7:0] calc_result;
    wire [11:0] bcd_result;
    wire [3:0] bcd_d0, bcd_d1, bcd_d2;
    wire [3:0] mux_bcd_out;
    wire [2:0] digit_sel_3bit;

 // Inside simple_calc_first_sseg.v
    simple_calc calc_inst (
        .x(SW_X),
        .y(SW_Y),
        .op_sel(op_sel),
        .result(calc_result),
        .carry_out(c_out),  // Changed .c_out to .carry_out
        .overflow(overflow)
    );

    // 2. Binary to BCD Converter
    bin2bcd bcd_inst (
        .bin(calc_result),
        .bcd(bcd_result)
    );

    // Split 12-bit BCD into digits
    assign bcd_d0 = bcd_result[3:0];   // Ones place (Digit 4)
    assign bcd_d1 = bcd_result[7:4];   // Tens place (Digit 5)
    assign bcd_d2 = bcd_result[11:8];  // Hundreds place (Digit 6)

   // 3. MUX instance
    mux_4x1_nbit #(
        .N(4)
    ) mux_inst (
        .w0(bcd_d0),     // Connected to w0
        .w1(bcd_d1),     // Connected to w1
        .w2(bcd_d2),     // Connected to w2
        .w3(4'b0000),    // Connected to w3
        .s(SW_digit),    // Connected to s
        .f(mux_bcd_out)  // Connected output to f
    );

    // Map SW9:SW8 selector to digits 4, 5, 6, 7
    assign digit_sel_3bit = {1'b1, SW_digit}; 

   
    // 4. Seven-Segment Display Driver Instance (Updated module name)
    // Inside simple_calc_first_sseg.v
   wire [7:0] driver_anodes;
    first_sseg_drvr driver_inst (
        .active_digit(digit_sel_3bit),
        .num(mux_bcd_out),
        .DP_ctrl(1'b1),
        .ssseg(sseg),        // Changed .sseg to .ssseg to match first_sseg_drvr.v
        .AN(AN),
        .DP(DP)
    );
assign AN[7:4] = 4'b1111; 
    assign AN[3:0] = driver_anodes[3:0];

endmodule

