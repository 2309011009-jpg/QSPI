`timescale 1ps/1ps
module sclk_gen(
    input  logic        clk,
    input  logic        aresetn,
    input  logic [5:0]  clk_div,
    input  logic        sclk_en,
    output logic        bit_sample_tick,
    output logic        bit_shift_tick,
    output logic        sclk
);

logic sclk_rise;    // Goes High one cycle before SCLK, used to sample data
assign bit_sample_tick = (sclk_rise || clk_div == 0) && sclk_en;
// POSEDGE REG
logic [5:0] pos_cnt;
logic pos_reg;
always_ff @(posedge clk or negedge aresetn)
    if(!aresetn) begin 
        pos_reg <= 0;
        pos_cnt <= 0;
        sclk_rise <= 0;
    end
    else if(sclk_en) begin
        pos_cnt <= pos_cnt + 1;
        sclk_rise <= 0;
        if(pos_cnt >= clk_div) begin
            pos_reg <= 0;
            pos_cnt <= 0;
        end
        else if(clk_div[0]) begin
            if(pos_cnt >= clk_div >> 1)begin
                 pos_reg <= 1;          // ODD 
                 if(pos_cnt == clk_div >> 1) sclk_rise <= 1;
            end
         end
        else if(!clk_div[0]) begin
            if(pos_cnt >= (clk_div >> 1) - 1) begin
                 pos_reg <= 1;          // EVEN
                 if(pos_cnt == (clk_div >> 1) - 1) sclk_rise <= 1;
             end
         end
    end


logic sclk_fall;    // Goes High one cycle before SCLK goes low, used to shift data

// Kept at high so that fsm can react immediatly upon transitioning
assign bit_shift_tick = (!sclk_en )||((sclk_fall || clk_div == 0));
// NEGEDGE REG
logic [5:0] neg_cnt;
logic neg_reg;
always_ff @(negedge clk or negedge aresetn)
    if(!aresetn) begin 
        neg_reg         <= 0;
        neg_cnt         <= 0;
        sclk_fall       <= 0;
    end
    else if(sclk_en) begin
        neg_cnt         <= neg_cnt + 1;
        sclk_fall       <= 0;
        if(neg_cnt >= clk_div) begin
            neg_reg     <= 0;
            neg_cnt     <= 0;
        end
        else if(neg_cnt == clk_div - 1) begin
            neg_reg     <= 0;
            sclk_fall   <= 1;
         end
        else if(neg_cnt >= (clk_div >> 1) - 1) neg_reg <= 1;
        else neg_reg    <= 0;
    end

ODDR #(
   .DDR_CLK_EDGE("OPPOSITE_EDGE"), // "OPPOSITE_EDGE" or "SAME_EDGE"
   .INIT(1'b0),    // Initial value of Q: 1'b0 or 1'b1
   .SRTYPE("ASYNC") // Set/Reset type: "SYNC" or "ASYNC"
) ODDR_inst (
   .Q(sclk),   // 1-bit DDR output
   .C(clk),   // 1-bit clock input
   .CE(sclk_en), // 1-bit clock enable input
   .D1(pos_reg || clk_div == 0), // 1-bit data input (positive edge)
   .D2(neg_reg || (neg_cnt == 0 && clk_div == 1)), // 1-bit data input (negative edge)
   .R(!aresetn),   // 1-bit reset
   .S(1'b0)    // 1-bit set
);


endmodule
