`timescale 1ns / 1ps

module tb_simple_calc_first_sseg;
    reg [3:0] SW_X;
    reg [3:0] SW_Y;
    reg [1:0] SW_digit;
    reg [1:0] op_sel;
    
    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;
    wire c_out;
    wire overflow;

    // Instantiate UUT
    simple_calc_first_sseg uut (
        .SW_X(SW_X),
        .SW_Y(SW_Y),
        .SW_digit(SW_digit),
        .op_sel(op_sel),
        .sseg(sseg),
        .AN(AN),
        .DP(DP),
        .c_out(c_out),
        .overflow(overflow)
    );

    initial begin
        // Setup initial inputs
        SW_X = 4'd9;
        SW_Y = 4'd8;
        op_sel = 2'b1x;    // Multiplication: 9 * 8 = 72 (BCD = 072)[cite: 3]
        
        // Cycle through BCD digits 4, 5, 6 to verify output[cite: 3, 4]
        SW_digit = 2'b00; #20; // Select Digit 4 (Ones place -> displays 2)
        SW_digit = 2'b01; #20; // Select Digit 5 (Tens place -> displays 7)
        SW_digit = 2'b10; #20; // Select Digit 6 (Hundreds place -> displays 0)

        // Addition test: 15 + 1 = 16 (BCD = 016)
        SW_X = 4'd15;
        SW_Y = 4'd1;
        op_sel = 2'b00;    // Add[cite: 3]
        
        SW_digit = 2'b00; #20; // Digit 4 -> displays 6
        SW_digit = 2'b01; #20; // Digit 5 -> displays 1

        $finish;
    end
endmodule