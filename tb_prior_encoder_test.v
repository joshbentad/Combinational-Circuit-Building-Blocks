`timescale 1ns / 1ps

module tb_prior_encoder_test;
    reg [15:0] SW;
    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    // Instantiate Top-level Unit Under Test (UUT)
    prior_encoder_test uut (
        .SW(SW),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    initial begin
        // Initialize Inputs
        SW = 16'h0000;
        #10;
        
        // Test single inputs
        SW = 16'b0000_0000_0000_0001; #10; // SW0 active -> displays 0
        SW = 16'b0000_0000_0000_1000; #10; // SW3 active -> displays 3
        
        // Test priority (multiple switches active, highest bit takes precedence)
        SW = 16'b0000_0000_0000_0101; #10; // SW2 & SW0 active -> displays 2
        SW = 16'b1000_0000_0000_0001; #10; // SW15 & SW0 active -> displays F (15)
        SW = 16'b0000_0000_1010_0000; #10; // SW7 & SW5 active -> displays 7
        
        $finish;
    end
endmodule
