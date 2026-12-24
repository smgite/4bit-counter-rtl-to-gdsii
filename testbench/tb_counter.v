`timescale 1ns/1ps

module tb_counter;

    reg clk;
    reg rst;
    wire [3:0] count;

    integer i;
    reg [3:0] expected;

    // Instantiate the counter
    counter dut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        // Generate waveform file
        $dumpfile("simulation/counter.vcd");
        $dumpvars(0, tb_counter);

        // Test reset
        rst = 1;
        expected = 0;

        repeat (2) @(posedge clk);
        #1;

        if (count !== 4'b0000)
            $fatal(1, "RESET FAILED");

        // Release reset
        @(negedge clk);
        rst = 0;

        // Test 20 clock cycles
        for (i = 0; i < 20; i = i + 1) begin

            @(posedge clk);
            expected = expected + 1;
            #1;

            $display("Time=%0t Count=%0d Expected=%0d",
                     $time, count, expected);

            if (count !== expected)
                $fatal(1, "COUNTER FAILED");

        end

        $display("ALL TESTS PASSED");
        $finish;

    end

endmodule
