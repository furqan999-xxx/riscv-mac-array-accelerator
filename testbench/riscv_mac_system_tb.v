
`timescale 1ns / 1ps

module riscv_mac_system_tb;

    reg clk = 0;
    reg resetn = 0;
    reg [1:0] board_mode = 2'b00;

    integer failures = 0;

    riscv_mac_system uut (
        .clk(clk),
        .resetn(resetn),
        .board_mode(board_mode)
    );

    always #5 clk = ~clk;

    // Run the processor and accelerator in the selected mode
    task run_mode;
        input [1:0] mode;
        input [31:0] expected0;
        input [31:0] expected1;
        input [31:0] expected2;
        input [31:0] expected3;

        begin
            // Hold the system in reset
            @(negedge clk);
            resetn = 0;
            board_mode = mode;

            repeat (5) @(negedge clk);

            // Release reset and execute the RISC-V program
            resetn = 1;

            repeat (200) @(posedge clk);
            #1;

            $display("");
            $display("================================");
            $display("TESTING MODE: %b", mode);
            $display("================================");

            $display("MAC 0 = %d (Expected %d)",
                     $signed(uut.memory[64]), $signed(expected0));

            $display("MAC 1 = %d (Expected %d)",
                     $signed(uut.memory[65]), $signed(expected1));

            $display("MAC 2 = %d (Expected %d)",
                     $signed(uut.memory[66]), $signed(expected2));

            $display("MAC 3 = %d (Expected %d)",
                     $signed(uut.memory[67]), $signed(expected3));

            if (uut.memory[64] === expected0 &&
                uut.memory[65] === expected1 &&
                uut.memory[66] === expected2 &&
                uut.memory[67] === expected3 &&
                uut.trap === 1'b0) begin

                $display("MODE %b: PASS", mode);

            end
            else begin

                $display("MODE %b: FAIL", mode);
                failures = failures + 1;

            end

        end
    endtask

    initial begin

        $dumpfile("riscv_mac_all_modes.vcd");
        $dumpvars(0, riscv_mac_system_tb);

        $display("================================");
        $display("RISC-V MAC ACCELERATOR TEST");
        $display("TESTING ALL OPERATING MODES");
        $display("================================");

        // LOW MODE: MAC 0 enabled
        run_mode(
            2'b00,
            30, 0, 0, 0
        );

        // MEDIUM MODE: MAC 0 and MAC 1 enabled
        run_mode(
            2'b01,
            30, 14, 0, 0
        );

        // HIGH MODE: All four MAC outputs enabled
        run_mode(
            2'b10,
            30, 14, 10, 105
        );

        $display("");
        $display("================================");

        if (failures == 0)
            $display("SUCCESS: ALL THREE MODES PASSED!");
        else
            $display("FAILURE: %0d MODE TEST(S) FAILED", failures);

        $display("================================");

        $finish;

    end

endmodule
