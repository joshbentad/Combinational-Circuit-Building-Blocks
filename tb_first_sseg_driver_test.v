`timescale 1ns / 1ps

module tb_first_sseg_driver_test;
    reg [2:0] X;
    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    // Instantiate UUT
    first_sseg_driver_test uut (
        .X(X),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    integer i;

    initial begin
        X = 3'b000;
        #10;
        
        // Cycle through X from 0 to 7 to demonstrate digit activation sequence[cite: 2]
        for (i = 0; i < 8; i = i + 1) begin
            X = i;
            #20;
        end
        
        $finish;
    end
endmodule