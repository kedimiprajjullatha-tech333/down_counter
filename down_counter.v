// 4-Bit Synchronous Down Counter Module
module down_counter (
    input  wire       clk,   // Master system clock input
    input  wire       rst,   // Active-high synchronous reset
    output reg  [3:0] count  // 4-bit register output track 
);

    // Trigger logic on the positive edge of the system clock
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset clears the counter register
            count <= 4'b0000;
        end else begin
            // Non-blocking assignment decrements the register value
            count <= count - 1'b1;
        end
    end

endmodule
