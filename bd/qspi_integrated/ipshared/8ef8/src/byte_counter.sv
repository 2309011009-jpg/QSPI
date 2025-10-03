`timescale 1 ns / 1 ps
import states_pkg::*;

module byte_counter(
    input   logic       clk,
    input   logic       aresetn,
    
    input   logic [4:0] bytes,
    input   logic [1:0] data_width,
    input   logic       bit_sample_tick,
    input   logic       byte_cnt_en,

    output  logic [7:0] byte_cnt
);

always_ff @(posedge clk or negedge aresetn)
    if(!aresetn) begin
        byte_cnt <= 0;
    end
    else if(byte_cnt_en) begin
        if(bit_sample_tick) byte_cnt <= byte_cnt - 1;
    end
    else case(data_width)
        SINGLE_MODE:    byte_cnt <= ((bytes+1) << 3) - 1;
        DUAL_MODE:      byte_cnt <= ((bytes+1) << 2) - 1;
        QUAD_MODE:      byte_cnt <= ((bytes+1) << 1) - 1;
    endcase


endmodule