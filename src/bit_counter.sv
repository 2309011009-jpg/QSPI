`timescale 1ps/1ps
import states_pkg::*;
module bit_counter(
    input  logic        clk,
    input  logic        aresetn,
    
    
    input  logic [2:0]  state,
    input  logic [4:0]  dummy_amount,
    input  logic [1:0]  data_width,
    input  logic        bit_cnt_en,
    input  logic        bit_cnt_tick,
    
    output logic [5:0]  bit_cnt
);

always_ff @(posedge clk or negedge aresetn)
    if(!aresetn) begin 
    bit_cnt <= 6'b111;
    end
    else if(bit_cnt_en && bit_cnt_tick) begin
        bit_cnt <= bit_cnt - 1;
        if(bit_cnt == 0) 
            case(state)
                IDLE:                   bit_cnt <= 6'b111;
                COMMAND:                bit_cnt <= 6'b111;
                ADDRESS:                bit_cnt <= 6'b10111;
                DUMMY:                  bit_cnt <= dummy_amount - 1;
                TX_DATA: 
                    case(data_width)
                        SINGLE_MODE:    bit_cnt <= 6'b111;
                        DUAL_MODE:      bit_cnt <= 6'b11;
                        QUAD_MODE:      bit_cnt <= 6'b1;
                    endcase
                RX_DATA: 
                    case(data_width)
                        SINGLE_MODE:    bit_cnt <= 6'b111;
                        DUAL_MODE:      bit_cnt <= 6'b11;
                        QUAD_MODE:      bit_cnt <= 6'b1;
                    endcase
                LAST:                   bit_cnt <= 6'b111;
            endcase
        
    end


endmodule