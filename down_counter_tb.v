`timescale 1ns / 1ps

module down_counter_tb;

    // Inputs to the Unit Under Test (UUT)
    reg clk;
    reg rst;

    // Outputs from the Unit Under Test (UUT)
    wire [3:0] count;

    // Instantiate the Unit Under Test (UUT)
    down_counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    // --- Clock Generation ---
    // Generates a 50MHz clock frequency (Period = 20ns)
    // The clock toggles every 10ns continuously
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // --- Stimulus Processing Block ---
    initial begin
        // Monitor console formatting
        $display("Time\t Reset\t Count (Decimal)\t Count (Binary)");
        $display("---------------------------------------------------------");
        $monitor("%0nt\t%b\t%d\t%b", $time, rst, count, count);
        $dumpfile("down_counter");
        $dumpvars(0, down_counter_tb);

        // Assert reset initially to force a known starting state
        rst = 1;
        #25; // Hold reset through the first positive edge
        
        // Deassert reset to begin down-counting cycle
        rst = 0;
        
        // Let the counter run for 20 clock cycles to observe the underflow 
        // transition (0 -> 15) and continue decrementing down.
        #400;

        // Briefly trigger reset mid-count to show synchronous functionality
        rst = 1;
        #20;
        rst = 0;
        
        #60; // Allow a few more steps before exiting
        
        $display("Simulation complete.");
        $finish; // Terminate execution
    end

endmodule
