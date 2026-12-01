
`timescale 1ns / 1ps

module mac_tb;

    reg signed [15:0] A;
    reg signed [15:0] B;
    reg signed [31:0] C;

    wire signed [31:0] Y;

    mac_unit uut (
        .A(A),
        .B(B),
        .C(C),
        .Y(Y)
    );

    initial begin

        $display("Starting MAC Unit Testing");

        // Test 1
        A = 5; B = 4; C = 10;
        #10;
        if (Y !== 32'sd30)
            $display("FAIL: Test 1, Y = %d", Y);
        else
            $display("PASS: Test 1, Y = %d", Y);

        // Test 2: Negative number
        A = -3; B = 7; C = 5;
        #10;
        if (Y !== -32'sd16)
            $display("FAIL: Test 2, Y = %d", Y);
        else
            $display("PASS: Test 2, Y = %d", Y);

        // Test 3: Two negative numbers
        A = -4; B = -6; C = -2;
        #10;
        if (Y !== 32'sd22)
            $display("FAIL: Test 3, Y = %d", Y);
        else
            $display("PASS: Test 3, Y = %d", Y);

        // Test 4: Zero multiplication
        A = 0; B = 123; C = 99;
        #10;
        if (Y !== 32'sd99)
            $display("FAIL: Test 4, Y = %d", Y);
        else
            $display("PASS: Test 4, Y = %d", Y);

        // Test 5
        A = 100; B = 100; C = 123;
        #10;
        if (Y !== 32'sd10123)
            $display("FAIL: Test 5, Y = %d", Y);
        else
            $display("PASS: Test 5, Y = %d", Y);

        $display("MAC Testing Completed");
        $finish;

    end

endmodule
