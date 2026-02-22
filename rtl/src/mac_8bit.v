`timescale 1ns / 1ps
// STARK INDUSTRIES - NPU CORE v1.0

module mac_8bit (
    input  wire                 clk,
    input  wire                 rst_n,
    input  wire                 en,
    input  wire signed [7:0]    act_in,     // Horizontal data in
    input  wire signed [7:0]    weight_in,  // Vertical data in
    
    output reg  signed [7:0]    act_out,    // Relay to next MAC (Right)
    output reg  signed [7:0]    weight_out, // Relay to next MAC (Down)
    output reg  signed [31:0]   acc_out     // The "Thought" (Accumulator)
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acc_out    <= 32'sd0;
            act_out    <= 8'sd0;
            weight_out <= 8'sd0;
        end else if (en) begin
            // The Math: Multiply-Accumulate
            acc_out    <= acc_out + (act_in * weight_in);
            
            // The Relay: Passing data to the neighbors on the next pulse
            act_out    <= act_in;
            weight_out <= weight_in;
        end
    end
endmodule