
`timescale 1ns / 1ps

module mac_array_tb;

    reg signed [15:0] A0,A1,A2,A3;
    reg signed [15:0] B0,B1,B2,B3;
    reg signed [31:0] C0,C1,C2,C3;

    wire signed [31:0] Y0,Y1,Y2,Y3;

    mac_array uut (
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

        #10;

        $display("MAC 0 = %d",Y0);
        $display("MAC 1 = %d",Y1);
        $display("MAC 2 = %d",Y2);
        $display("MAC 3 = %d",Y3);

        if (Y0==30 && Y1==20 && Y2==150 && Y3==0)
            $display("ALL 4 MAC UNITS PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule
