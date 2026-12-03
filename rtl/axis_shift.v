`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/04/2026 12:12:19 PM
// Design Name: 
// Module Name: axis_shift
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


module axis_shift #
(
    parameter integer S_AXIS_TDATA_WIDTH = 32,
    parameter integer M_AXIS_TDATA_WIDTH = 16,
    parameter integer SHIFT = 24
)
(
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input   wire [S_AXIS_TDATA_WIDTH - 1:0] axis_s_tdata,
    input   wire                                    axis_s_tvalid,
    output  wire                                    axis_s_tready,
    
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output  wire [M_AXIS_TDATA_WIDTH - 1:0] axis_m_tdata,
    output  wire                            axis_m_tvalid,
    input   wire                            axis_m_tready
 );
 
    assign axis_m_tdata = (axis_s_tdata + (1 <<< (SHIFT - 1))) >>> SHIFT;  // rounding by adding 0.5 before shifting
    assign axis_m_tvalid = axis_s_tvalid;
    assign axis_s_tready = axis_m_tready;
 
endmodule
