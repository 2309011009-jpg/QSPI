`timescale 1 ns / 1 ps
import states_pkg::*;
module fsm(
    input logic         clk,
    input logic         aresetn,
    
    input logic         start_transfer,
    input logic         addr_set,
    input logic         data_set,
    input operation_e   r_or_w,
    input logic [4:0]   dummy_amount,
    
    input logic [7:0]   instruction,
    input logic [23:0]  address,
    
    input logic [1:0]   data_width,
    input logic [31:0]  data_reg [7:0],
    
    input logic         bit_sample_tick,
    input logic         bit_shift_tick,
    input logic [5:0]   bit_cnt,
    input logic [7:0]   byte_cnt,
   
    output logic        sclk_en,
    output logic        bit_cnt_en,    
    output logic        byte_cnt_en,
    output logic        receiver_en,
    
    output logic[2:0]   using_data_reg,
    output logic[4:0]   using_data_bit,
    output state_e      next, state,
    
    output logic        cs,
    output logic        idle,
    output logic        done,
    
    output logic        qio0,
    output logic        qio1,
    output logic        qio2,
    output logic        qio3
);

logic [31:0] data_reg_internal [7:0];

always_ff @(posedge clk or negedge aresetn)
    if(!aresetn) data_reg_internal <= '{default: 1'b0};
    else begin
        data_reg_internal <= data_reg;
    end 


always_ff @(negedge clk or negedge aresetn)
    if(!aresetn)    state <= IDLE;
    else            state <= next;
    
always_comb begin
    next = XXX;
    case(state)
    
        IDLE:       if(start_transfer)                          next = COMMAND;
                    else                                        next = IDLE;
        
        COMMAND:    if(bit_cnt == 0 && bit_shift_tick)
                        if(addr_set)                            next = ADDRESS;
                        else if(!(dummy_amount == 0))           next = DUMMY;
                        else if(r_or_w == READ)                 next = RX_DATA;
                        else if(r_or_w == WRITE && data_set)    next = TX_DATA;
                        else                                    next = LAST; 
                    else                                        next = COMMAND;
                    
        ADDRESS:    if(bit_cnt == 0 && bit_shift_tick)
                        if(!(dummy_amount == 0))                next = DUMMY;
                        else if(r_or_w == READ)                 next = RX_DATA;
                        else if(r_or_w == WRITE && data_set)    next = TX_DATA;
                        else                                    next = LAST;
                    else                                        next = ADDRESS;
        
        DUMMY:      if(bit_cnt == 0 && bit_shift_tick)
                        if(r_or_w == READ)                      next = RX_DATA;
                        else                                    next = TX_DATA;
                    else                                        next = DUMMY;
                    // DUMMY STATE IS UNSKIPPABLE, NOT DUE TO TECHNICAL CONSTRAINTS BUT SIMPLY DUE TO NOT BEING NEEDED(?)
        
        RX_DATA:    if(byte_cnt == 0 && bit_shift_tick)         next = LAST;
                    else                                        next = RX_DATA;
                    
        TX_DATA:    if(byte_cnt == 0 && bit_shift_tick)         next = LAST;
                    else                                        next = TX_DATA;
                    
        LAST:       if(bit_shift_tick)                          next = IDLE;
                    else                                        next = LAST;
                    
    endcase

end
logic done_n;
logic [4:0] using_data_bit_n;
logic receiver_en_n;
logic [2:0] using_data_reg_n;
logic cs_n, sclk_en_n, bit_cnt_en_n, qio0_n, qio1_n, qio2_n, qio3_n,  byte_cnt_en_n;
always_comb begin
    cs_n = 1;
    sclk_en_n = 0;
    bit_cnt_en_n = 0;
    byte_cnt_en_n = 0;
    receiver_en_n = 0;
    using_data_bit_n = 0;
    using_data_reg_n = 0;
    qio0_n = 0;
    qio1_n = 0;
    qio2_n = 0;
    qio3_n = 0;
    idle = 0;
    done_n = 0;
    case(state)
    
        IDLE: begin
            cs_n = 1;
            idle = 1;
        end
        
        COMMAND: begin
            cs_n = 0;
            sclk_en_n = 1;
            bit_cnt_en_n = 1;
            qio0_n = instruction[bit_cnt];
        end
        
        ADDRESS: begin
            cs_n = 0;
            sclk_en_n = 1;
            bit_cnt_en_n = 1;
            qio0_n = address[bit_cnt];
        end
        
        DUMMY: begin
            cs_n = 0;
            sclk_en_n = 1;
            bit_cnt_en_n = 1;
        end
        
        RX_DATA: begin
            cs_n = 0;
            sclk_en_n = 1;
            byte_cnt_en_n = 1;
            receiver_en_n = 1;
            qio0_n = 'z;
            qio1_n = 'z;
            qio2_n = 'z;
            qio3_n = 'z;
            case(data_width)
            
                SINGLE_MODE: begin
                   using_data_reg_n = byte_cnt[7:5];
                   using_data_bit_n = byte_cnt[4:0];
                end
                DUAL_MODE: begin
                    using_data_reg_n = byte_cnt[6:4];
                    using_data_bit_n = byte_cnt[3:0];
                end
                QUAD_MODE: begin
                   using_data_reg_n = byte_cnt[5:3];
                   using_data_bit_n = byte_cnt[2:0];
                end
                
            endcase
        end
        
        TX_DATA: begin
            cs_n = 0;
            sclk_en_n = 1;
            byte_cnt_en_n = 1;
            case(data_width)
            
                SINGLE_MODE: qio0_n = data_reg_internal[byte_cnt[7:5]][byte_cnt[4:0]];
                
                DUAL_MODE: begin
                    qio0_n = data_reg_internal[byte_cnt[6:4]][((byte_cnt << 1)  + 0) % 32]; 
                    qio1_n = data_reg_internal[byte_cnt[6:4]][((byte_cnt << 1)  + 1) % 32];
                end
                
                QUAD_MODE: begin
                    qio0_n = data_reg_internal[byte_cnt[5:3]][((byte_cnt << 2)  + 0) % 32];
                    qio1_n = data_reg_internal[byte_cnt[5:3]][((byte_cnt << 2)  + 1) % 32];
                    qio2_n = data_reg_internal[byte_cnt[5:3]][((byte_cnt << 2)  + 2) % 32];
                    qio3_n = data_reg_internal[byte_cnt[5:3]][((byte_cnt << 2)  + 3) % 32];
                end
            endcase
        end
        
        LAST: begin
            bit_cnt_en_n = 1;
            done_n = 1;
        end
    endcase

end

always_ff @(negedge clk or negedge aresetn)
    if(!aresetn) begin
        cs          <= 1;
        sclk_en     <= 0;
        bit_cnt_en  <= 0;
        qio0        <= 0;
        qio1        <= 0;
        qio2        <= 0;
        qio3        <= 0;
        byte_cnt_en <= 0;
        using_data_reg <= 0;
        using_data_bit <= 0;
        receiver_en <= 0;
        end
    else begin
        if(bit_shift_tick) begin
            qio0        <= qio0_n;
            qio1        <= qio1_n;
            qio2        <= qio2_n;
            qio3        <= qio3_n;
            receiver_en <= receiver_en_n;
            cs          <= cs_n;
            sclk_en     <= sclk_en_n;
            done        <= done_n;
            byte_cnt_en <= byte_cnt_en_n;
        end
        
        
        using_data_reg <= using_data_reg_n;
        using_data_bit <= using_data_bit_n;
        bit_cnt_en  <= bit_cnt_en_n;
        
    end
 
 

endmodule