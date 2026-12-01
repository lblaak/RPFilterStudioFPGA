`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 11:18:14 AM
// Design Name: 
// Module Name: CoefficientBus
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


module CoefficientBus#
(
)

(
    input wire clk,
    
    input wire write_clk,
    input wire s_rel_clk,
    
    input wire rst_n,
    
    input wire [31:0] wdata_m,
    input wire [7:0] waddress_m,
    
    output wire [31:0] f0_b0,
    output wire [31:0] f0_b1,
    output wire [31:0] f0_b2,
    output wire [31:0] f0_a1,
    output wire [31:0] f0_a2,

    output wire [31:0] f1_b0,
    output wire [31:0] f1_b1,
    output wire [31:0] f1_b2,
    output wire [31:0] f1_a1,
    output wire [31:0] f1_a2,
    
    output wire [31:0] f2_b0,
    output wire [31:0] f2_b1,
    output wire [31:0] f2_b2,
    output wire [31:0] f2_a1,
    output wire [31:0] f2_a2,
    
    output wire [31:0] f3_b0,
    output wire [31:0] f3_b1,
    output wire [31:0] f3_b2,
    output wire [31:0] f3_a1,
    output wire [31:0] f3_a2
);

    reg [31:0] memory [19:0];
    reg [31:0] shadow_buf [19:0];
    
    
    (* ASYNC_REG = "TRUE" *) reg s_rel_sync1;
    (* ASYNC_REG = "TRUE" *) reg s_rel_sync2;
    reg s_rel_prev;
    
    wire s_rel_pulse = s_rel_sync2 & ~s_rel_prev;
    
    always @(posedge clk) begin
        if (~rst_n) begin
            s_rel_sync1 <= 1'b0;
            s_rel_sync2 <= 1'b0;
            s_rel_prev  <= 1'b0;
        end
        else begin
            s_rel_sync1 <= s_rel_clk;
            s_rel_sync2 <= s_rel_sync1;
            s_rel_prev  <= s_rel_sync2;
        end
    end
    
    (* ASYNC_REG = "TRUE" *) reg write_sync1;
    (* ASYNC_REG = "TRUE" *) reg write_sync2;
    reg write_prev;
    
    wire write_pulse = write_sync2 & ~write_prev;
    
    always @(posedge clk) begin
        if (~rst_n) begin
            write_sync1 <= 1'b0;
            write_sync2 <= 1'b0;
            write_prev  <= 1'b0;
        end
        else begin
            write_sync1 <= write_clk;
            write_sync2 <= write_sync1;
            write_prev  <= write_sync2;
        end
    end
    
    
    integer i;
    
    always @(posedge clk) begin
        
        //copy shadow buffer into memory
        if (s_rel_pulse) begin
            for (i = 0; i < 20; i = i + 1)
                memory[i] <= shadow_buf[i];
        end
        
        //write data into shadow buffer
        if (write_pulse) begin
            shadow_buf[waddress_m] <= wdata_m;    
        end
    end
    
    assign f0_b0 = memory[0];
    assign f0_b1 = memory[1];
    assign f0_b2 = memory[2];
    assign f0_a1 = memory[3];
    assign f0_a2 = memory[4];
    
    assign f1_b0 = memory[5];
    assign f1_b1 = memory[6];
    assign f1_b2 = memory[7];
    assign f1_a1 = memory[8];
    assign f1_a2 = memory[9];
    
    assign f2_b0 = memory[10];
    assign f2_b1 = memory[11];
    assign f2_b2 = memory[12];
    assign f2_a1 = memory[13];
    assign f2_a2 = memory[14];
    
    assign f3_b0 = memory[15];
    assign f3_b1 = memory[16];
    assign f3_b2 = memory[17];
    assign f3_a1 = memory[18];
    assign f3_a2 = memory[19];

endmodule
