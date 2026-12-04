`timescale 1ns / 1ps

module axis_iir_biquad_df1 #(
    parameter gpio_width = 32,
    parameter coeff_width  = 32,     // coefficient bit width
    parameter data_width  = 14,     // input and output data width
    parameter AXIS_TDATA_WIDTH = 16,
    parameter scale_factor = 30,     // multiplying coefficients by 2^14
  
    parameter padding = 3
)(
    input wire [gpio_width * 5 - 1 : 0] coeffs,
    
    input clk,
    input rst_n,
    input user_rst_p,
      
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
    input  s_axis_tvalid,
    input  m_axis_tready,  // upstream device ready
    input  signed [AXIS_TDATA_WIDTH-1:0] s_axis_tdata,
    output signed [AXIS_TDATA_WIDTH-1:0] m_axis_tdata,
    output m_axis_tvalid,
    output s_axis_tready // module ready (signal to downstream slave)
);
        
    // input register
    reg signed [data_width-1:0] r_x = 0;
    
    // output registers
    reg r_m_axis_tvalid = 1'b0; 
    reg r_s_axis_tready = 1'b0;
    reg signed [data_width-1:0] r_m_axis_tdata = 0;
    
    // delay registers
    reg signed [data_width -1:0] r_x_z1 = 0;
    reg signed [data_width -1:0] r_x_z2 = 0;
    
    reg signed [data_width + coeff_width + padding - 1:0] r_y_z1 = 0;
    reg signed [data_width + coeff_width + padding - 1:0] r_y_z2 = 0;
    
    reg signed [coeff_width-1:0] r_b0;
    reg signed [coeff_width-1:0] r_b1;
    reg signed [coeff_width-1:0] r_b2;
    reg signed [coeff_width-1:0] r_a1;
    reg signed [coeff_width-1:0] r_a2;
    
    // multiplication
    wire signed [data_width + coeff_width - 1:0]                           w_product_b0;
    wire signed [data_width + coeff_width - 1:0]                           w_product_b1;
    wire signed [data_width + coeff_width - 1:0]                           w_product_b2;
    wire signed [data_width + coeff_width + coeff_width + padding - 1:0]   w_product_a1;
    wire signed [data_width + coeff_width + coeff_width + padding - 1:0]   w_product_a2;
    
<<<<<<< HEAD
//    // pipeline mult registers
//    reg signed [inout_width + coeff_width - 1:0]                           r_product_b0_z1;
//    reg signed [inout_width + coeff_width - 1:0]                           r_product_b1_z1;
//    reg signed [inout_width + coeff_width - 1:0]                           r_product_b2_z1;
//    reg signed [inout_width + coeff_width + coeff_width + padding - 1:0]   r_product_a1_z1;
//    reg signed [inout_width + coeff_width + coeff_width + padding - 1:0]   r_product_a2_z1;
=======
    // pipeline mult registers
    reg signed [data_width + coeff_width - 1:0]                           r_product_b0_z1;
    reg signed [data_width + coeff_width - 1:0]                           r_product_b1_z1;
    reg signed [data_width + coeff_width - 1:0]                           r_product_b2_z1;
    reg signed [data_width + coeff_width + coeff_width + padding - 1:0]   r_product_a1_z1;
    reg signed [data_width + coeff_width + coeff_width + padding - 1:0]   r_product_a2_z1;
>>>>>>> 4c74f079a2cae0ddc57f076fced73d2e045f6e3a
    
    // acummulate wire
    wire signed [data_width + coeff_width + padding - 1:0] w_sum; 

    // states
    localparam READY = 1'b0;
    localparam BUSY  = 1'b1;
    
    // state registers
    reg r_current_state = READY;
    reg r_next_state    = BUSY; 
    
    // control signals
    reg r_iir_en = 1'b0;  // enables iir filter
    
    // next state logic
    always @ (*) begin 
        case (r_current_state)
        READY : begin 
            if (s_axis_tvalid & s_axis_tready) // axis handshake. Incoming data not valid unless BOTH valid and ready are high
              r_next_state = BUSY;
            else 
              r_next_state = r_current_state;
        end 

        BUSY : begin 
            if (m_axis_tvalid == 1'b1)
                r_next_state = READY;
            else 
                r_next_state = r_current_state;
        end

        default : r_next_state = READY;
        endcase
    end
    
    // output logic
    always @ (*) begin 
        if (r_current_state == READY) begin 
            r_m_axis_tvalid = 1'b0;  // data not valid
            r_s_axis_tready = 1'b1;  // set ready signal 
            r_iir_en        = 1'b0;  // dont enable iir filter in this state (downstream data not valid yet)
        end 
        else if (r_current_state == BUSY) begin 
            r_m_axis_tvalid = 1'b1;  // data valid
            r_s_axis_tready = 1'b0;  // disable ready signal 
            r_iir_en        = 1'b1;  // iir filter enabled (MAC happens in one clock cycle)
        end 
        else begin 
            r_m_axis_tvalid = 1'b0;  
            r_s_axis_tready = 1'b0;  
            r_iir_en        = 1'b0;      
        end   
    end 
    
    // state update
    always @ (posedge clk) begin
        if (~rst_n)
            r_current_state <= READY;
        else 
            r_current_state <= r_next_state;
    end
    
    
    // AXIS handshake to upstream module
    always @ (posedge clk)
    begin
        if (~rst_n)
            r_m_axis_tdata <= 0;
        else if (m_axis_tready)  // only send data if upstream device is ready
            r_m_axis_tdata <= r_y_z1 >> scale_factor;
    end  
            
    // iir delay element control
    always @(posedge clk) begin
        if (~rst_n || user_rst_p) begin
            r_x    <= 0; 
            r_x_z1 <= 0; 
            r_x_z2 <= 0;
            r_y_z1 <= 0;
            r_y_z2 <= 0;
        end
        else if (r_iir_en) begin
            r_x    <= s_axis_tdata[data_width - 1:0];
            r_x_z1 <= r_x;
            r_x_z2 <= r_x_z1;
            r_y_z1 <= w_sum;
            r_y_z2 <= r_y_z1;
            
            r_b0 <= coeffs[(gpio_width * 4) + coeff_width - 1 : gpio_width * 4];
            r_b1 <= coeffs[(gpio_width * 3) + coeff_width - 1 : gpio_width * 3];
            r_b2 <= coeffs[(gpio_width * 2) + coeff_width - 1 : gpio_width * 2];
            r_a1 <= coeffs[(gpio_width * 1) + coeff_width - 1 : gpio_width * 1];
            r_a2 <= coeffs[(gpio_width * 0) + coeff_width - 1 : gpio_width * 0];
            
        end
    end
    
    assign w_product_b0 = r_x    * r_b0;
    assign w_product_b1 = r_x_z1 * r_b1;
    assign w_product_b2 = r_x_z2 * r_b2;
    assign w_product_a1 = r_y_z1 * r_a1;
    assign w_product_a2 = r_y_z2 * r_a2;
    
    // accumulate
    assign w_sum    = w_product_b0
                    + w_product_b1
                    + w_product_b2
                    - (w_product_a1 >> scale_factor)
                    - (w_product_a2 >> scale_factor);
    
    // output assignments
    localparam PADDING = AXIS_TDATA_WIDTH - data_width;
    assign m_axis_tdata  = {{(PADDING){r_m_axis_tdata[data_width - 1]}}, r_m_axis_tdata[data_width - 2:0]};
    assign m_axis_tvalid = r_m_axis_tvalid;
    assign s_axis_tready = r_s_axis_tready;
    
endmodule
