`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 01:25:02 PM
// Design Name: 
// Module Name: channel_switcher
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module channel_switcher(
    input wire [31:0] n_biquads,
    output wire b0,
    output wire b1,
    output wire b2,
    output wire b3,
    output wire b4,
    output wire b5,
    output wire b6,
    output wire b7,
    output wire b8
    );
    
    wire [8:0] out = 1'b1 << n_biquads;
    assign { b8, b7, b6, b5, b4, b3, b2, b1, b0 } = out;
    
endmodule
