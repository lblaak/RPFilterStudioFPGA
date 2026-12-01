`timescale 1ns / 1ps

module zipSignal #(
    parameter inwidth = 16,
    parameter outwidth = 32
)(
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input wire [inwidth-1:0]    s_axis_a_tdata,
    input wire                  s_axis_a_tvalid,
    output wire                 s_axis_a_tready,
    
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input wire [inwidth-1:0]    s_axis_b_tdata,
    input wire                  s_axis_b_tvalid,
    output wire                 s_axis_b_tready,
    
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    output wire[outwidth-1:0]   m_axis_tdata,
    output wire                 m_axis_tvalid,
    input wire                  m_axis_tready
);

    localparam PADDING = (outwidth / 2) - inwidth;

    assign m_axis_tdata = {{(PADDING+1){s_axis_b_tdata[inwidth-1]}}, s_axis_b_tdata[inwidth-2:0], {(PADDING+1){s_axis_a_tdata[inwidth-1]}}, s_axis_a_tdata[inwidth-2:0]};

    assign m_axis_tvalid = s_axis_a_tvalid || s_axis_b_tvalid;

    assign s_axis_a_tready = m_axis_tready;
    assign s_axis_b_tready = m_axis_tready;
    
endmodule