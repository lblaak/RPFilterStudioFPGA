`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// Luuk Blaak
// Create Date: 11/25/2026 11:32:49 AM
// Design Name: 
// Module Name: axis_switch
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


module axis_switch #
(
  parameter integer AXIS_TDATA_WIDTH = 16
)
(
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input   wire [AXIS_TDATA_WIDTH-1:0]   s_axis_a_tdata,
    input   wire                          s_axis_a_tvalid,
    output  wire                         s_axis_a_tready,
    
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input   wire [AXIS_TDATA_WIDTH-1:0]   s_axis_b_tdata,
    input   wire                          s_axis_b_tvalid,
    output  wire                         s_axis_b_tready,

    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output  wire[AXIS_TDATA_WIDTH-1:0]   m_axis_a_tdata,
    output  wire                         m_axis_a_tvalid,
    input   wire                          m_axis_a_tready,

    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output  wire [AXIS_TDATA_WIDTH-1:0]  m_axis_b_tdata,
    output  wire                         m_axis_b_tvalid,
    input   wire                          m_axis_b_tready,
    
    input switch_enable
    );
    
    assign m_axis_a_tdata = (switch_enable) ? s_axis_b_tdata : s_axis_a_tdata;
    assign m_axis_b_tdata = (switch_enable) ? s_axis_a_tdata : s_axis_b_tdata;

    assign m_axis_a_tvalid = (switch_enable) ? s_axis_b_tvalid : s_axis_a_tvalid;
    assign m_axis_b_tvalid = (switch_enable) ? s_axis_a_tvalid : s_axis_b_tvalid;

    assign s_axis_a_tready = (switch_enable) ? m_axis_b_tready : m_axis_a_tready;
    assign s_axis_b_tready = (switch_enable) ? m_axis_a_tready : m_axis_b_tready;
    
endmodule
