`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// Luuk Blaak
// Create Date: 11/25/2026 11:32:49 AM
// Design Name: 
// Module Name: axis_limiter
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


module axis_limiter #
(
    parameter AXIS_TDATA_WIDTH = 14
)
(
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input   wire [AXIS_TDATA_WIDTH-1:0] s_axis_tdata,
    input   wire                        s_axis_tvalid,
    output  wire                        s_axis_tready,

    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output  wire[AXIS_TDATA_WIDTH-1:0]  m_axis_tdata,
    output  wire                        m_axis_tvalid,
    input   wire                        m_axis_tready,
    
    output  wire                        sign_bit
    );
    
    assign sign_bit = s_axis_tdata[AXIS_TDATA_WIDTH-1];

    assign m_axis_tdata = (sign_bit == 1'b1) ? {(AXIS_TDATA_WIDTH){1'b0}} : s_axis_tdata; // Set negative inputs to zero

    assign m_axis_tvalid = s_axis_tvalid;
    assign s_axis_tready = m_axis_tready;
    
endmodule
