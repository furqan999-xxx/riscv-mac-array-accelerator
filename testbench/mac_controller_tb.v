
`timescale 1ns / 1ps

module mac_controller_tb;

    reg [1:0] mode;

    reg signed [15:0] A0,A1,A2,A3;
    reg signed [15:0] B0,B1,B2,B3;
    reg signed [31:0] C0,C1,C2,C3;

    wire signed [31:0] Y0,Y1,Y2,Y3;

    mac_controller uut (
        .mode(mode),
        .A0(A0),.A1(A1),.A2(A2),.A3(A3),
        .B0(B0),.B1(B1),.B2(B2),.B3(B3),
        .C0(C0),.C1(C1),.C2(C2),.C3(C3),
        .Y0(Y0),.Y1(Y1),.Y2(Y2),.Y3(Y3)
    );

    initial begin

        A0=5;  B0=4;  C0=10;
        A1=3;  B1=6;  C1=2;
        A2=10; B2=10; C2=50;
        A3=-4; B3=5;  C3=20;

        // Mode 00: One MAC
        mode=2'b00;
        #10;
        if (Y0==30 && Y1==0 && Y2==0 && Y3==0)
            $display("PASS: Mode 00");
        else
            $display("FAIL: Mode 00");

        // Mode 01: Two MACs
        mode=2'b01;
        #10;
        if (Y0==30 && Y1==20 && Y2==0 && Y3==0)
            $display("PASS: Mode 01");
        else
            $display("FAIL: Mode 01");

        // Mode 10: Four MACs
        mode=2'b10;
        #10;
        if (Y0==30 && Y1==20 && Y2==150 && Y3==0)
            $display("PASS: Mode 10");
        else
            $display("FAIL: Mode 10");

        // Mode 11: Two MAC outputs
        mode=2'b11;
        #10;
        if (Y0==30 && Y1==20 && Y2==0 && Y3==0)
            $display("PASS: Mode 11");
        else
            $display("FAIL: Mode 11");

        $display("CONTROLLER TESTING COMPLETED");
        $finish;

    end

endmodule
