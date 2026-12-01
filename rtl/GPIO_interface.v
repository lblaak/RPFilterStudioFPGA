`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/13/2026 02:11:51 PM
// Design Name: 
// Module Name: GPIO_interface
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


module GPIO_interface(
    input wire [31:0] data_0,
    input wire [31:0] data_1,
    
    output wire user_rst,
    output wire m_write,
    output wire m_s_rel,
    output wire [7:0] m_adress,
    output wire [31:0] m_data
    );
    
    assign user_rst = data_0[0:0];
    
    assign m_write = data_0[1:1];
    assign m_s_rel = data_0[2:2];
    assign m_adress[7:0] = data_0[15:8];
    
    assign m_data[31:0] = data_1[31:0];
    
endmodule
