
`timescale 1ns / 1ps

module mac_peripheral_tb;

    reg clk = 0;
    reg resetn = 0;

    reg mem_valid = 0;
    reg [31:0] mem_addr = 0;
    reg [31:0] mem_wdata = 0;
    reg [3:0] mem_wstrb = 0;

    wire mem_ready;
    wire [31:0] mem_rdata;

    mac_peripheral uut (
        .clk(clk),
        .resetn(resetn),

        .board_mode(2'b00),
        .board_mode_enable(1'b0),

        .mem_valid(mem_valid),
        .mem_addr(mem_addr),
        .mem_wdata(mem_wdata),
        .mem_wstrb(mem_wstrb),

        .mem_ready(mem_ready),
        .mem_rdata(mem_rdata)
    );

    always #5 clk = ~clk;

    // Write data into a peripheral register
    task write_reg;
        input [31:0] addr;
        input [31:0] data;
        begin
            @(negedge clk);
            mem_valid = 1;
            mem_addr = addr;
            mem_wdata = data;
            mem_wstrb = 4'b1111;

            @(posedge clk);
            #1;

            @(negedge clk);
            mem_valid = 0;
            mem_wstrb = 0;
        end
    endtask

    // Read data from a peripheral register
    task read_reg;
        input [31:0] addr;
        begin
            @(negedge clk);
            mem_valid = 1;
            mem_addr = addr;
            mem_wstrb = 0;

            // Allow the registered read response to become available
            @(posedge clk);
            #1;

            $display("Address %h : Result %d",
                     addr, $signed(mem_rdata));

            @(negedge clk);
            mem_valid = 0;
        end
    endtask

    initial begin

        $display("--------------------------------");
        $display("MAC PERIPHERAL TEST");
        $display("--------------------------------");

        #20;
        resetn = 1;

        // Select HIGH mode
        write_reg(32'h10000000, 2);

        // MAC 0: 5*4+10 = 30
        write_reg(32'h10000004, 5);
        write_reg(32'h10000008, 4);
        write_reg(32'h1000000C, 10);

        // MAC 1: 3*6+2 = 20
        write_reg(32'h10000010, 3);
        write_reg(32'h10000014, 6);
        write_reg(32'h10000018, 2);

        // MAC 2: 10*10+50 = 150
        write_reg(32'h1000001C, 10);
        write_reg(32'h10000020, 10);
        write_reg(32'h10000024, 50);

        // MAC 3: -4*5+20 = 0
        write_reg(32'h10000028, -4);
        write_reg(32'h1000002C, 5);
        write_reg(32'h10000030, 20);

        $display("");
        $display("EXPECTED MAC RESULTS:");
        $display("MAC 0 = 30");
        $display("MAC 1 = 20");
        $display("MAC 2 = 150");
        $display("MAC 3 = 0");
        $display("");

        $display("ACTUAL MAC RESULTS:");

        read_reg(32'h10000040);
        read_reg(32'h10000044);
        read_reg(32'h10000048);
        read_reg(32'h1000004C);

        $display("");
        $display("PERIPHERAL TEST COMPLETED");
        $display("--------------------------------");

        $finish;

    end

endmodule
