`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/03/2026 10:38:18 AM
// Design Name: 
// Module Name: spliceSignal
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


module spliceSignal #(
    parameter inwidth = 32,
    parameter outwidth = 14
)(
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input wire [inwidth-1:0]   s_axis_tdata,
    input wire          s_axis_tvalid,
    output wire         s_axis_tready,

    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output wire[outwidth-1:0]   m_axis_a_tdata,
    output wire         m_axis_a_tvalid,
    input wire          m_axis_a_tready,

    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output wire [outwidth-1:0]   m_axis_b_tdata,
    output wire         m_axis_b_tvalid,
    input wire          m_axis_b_tready
);

    localparam PADDING = inwidth/2 - outwidth;

    assign m_axis_b_tdata = s_axis_tdata[inwidth-PADDING-1:inwidth/2];
    assign m_axis_b_tvalid = s_axis_tvalid;

    assign m_axis_a_tdata = s_axis_tdata[outwidth-1:0];
    assign m_axis_a_tvalid = s_axis_tvalid;

    assign s_axis_tready = m_axis_a_tready || m_axis_b_tready; 

endmodule
