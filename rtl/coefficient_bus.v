`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 11:18:14 AM
// Design Name: 
// Module Name: Coefficient_bus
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


module coefficient_bus#
(
    parameter gpio_width = 32,
    parameter number_of_mappings = 45
)
(
    input wire clk,
    
    input wire write_clk,
    input wire s_rel_clk,
    
    input wire rst_n,
    
    input wire [gpio_width - 1:0] wdata_m,
    input wire [7:0] waddress_m,
    
    output wire [gpio_width * 5 - 1 : 0] misc_data,
    output wire [gpio_width * 5 - 1 : 0] f0_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f1_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f2_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f3_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f4_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f5_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f6_coeffs,
    output wire [gpio_width * 5 - 1 : 0] f7_coeffs
);

    reg [gpio_width - 1:0] memory [number_of_mappings-1:0];
    reg [gpio_width - 1:0] shadow_buf [number_of_mappings-1:0];
    
    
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
            for (i = 0; i < number_of_mappings; i = i + 1)
                memory[i] <= shadow_buf[i];
        end
        
        //write data into shadow buffer
        if (write_pulse) begin
            shadow_buf[waddress_m] <= wdata_m;    
        end
    end

    assign misc_data = {memory[0], memory[1], memory[2], memory[3], memory[4]};
    assign f0_coeffs = {memory[5], memory[6], memory[7], memory[8], memory[9]};
    assign f1_coeffs = {memory[10], memory[11], memory[12], memory[13], memory[14]};
    assign f2_coeffs = {memory[15], memory[16], memory[17], memory[18], memory[19]};
    assign f3_coeffs = {memory[20], memory[21], memory[22], memory[23], memory[24]};
    assign f4_coeffs = {memory[25], memory[26], memory[27], memory[28], memory[29]};
    assign f5_coeffs = {memory[30], memory[31], memory[32], memory[33], memory[34]};
    assign f6_coeffs = {memory[35], memory[36], memory[37], memory[38], memory[39]};
    assign f7_coeffs = {memory[40], memory[41], memory[42], memory[43], memory[44]};

endmodule
