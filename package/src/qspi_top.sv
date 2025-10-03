`timescale 1ns / 1ps

`define QSPI_CCR_OFFSET    8'h00
`define QSPI_ADR_OFFSET    8'h04
`define QSPI_DR0_OFFSET    8'h08
`define QSPI_DR1_OFFSET    8'h0C
`define QSPI_DR2_OFFSET    8'h10
`define QSPI_DR3_OFFSET    8'h14
`define QSPI_DR4_OFFSET    8'h18
`define QSPI_DR5_OFFSET    8'h1c
`define QSPI_DR6_OFFSET    8'h20
`define QSPI_DR7_OFFSET    8'h24
`define QSPI_STA_OFFSET    8'h28

import states_pkg::*;

module qspi_top(
    
    input   wire           s_axi_aclk,
    input   wire           s_axi_aresetn,
    
    //AXI Write Address Kanalı
    input   wire   [7:0]  s_axi_awaddr,
    input   wire           s_axi_awvalid,
    output  reg           s_axi_awready,
    
    // AXI Write Data Kanalı
    input   wire   [31:0]  s_axi_wdata,
    input   wire           s_axi_wvalid,
    output  reg           s_axi_wready,
    
    // AXI Write Response Kanalı
    input   wire           s_axi_bready,
    output  reg   [1:0]   s_axi_bresp,
    output  reg           s_axi_bvalid,
    
    // AXI Read Adress Kanalı
    input   wire   [7:0]  s_axi_araddr,
    input   wire           s_axi_arvalid,
    output  reg           s_axi_arready,
    
    // AXI Read Data Kanalı
    output  reg   [31:0]  s_axi_rdata,
    output  reg           s_axi_rvalid,
    input   wire           s_axi_rready,
    
    // AXI Read Response Kanalı
    output  reg   [1:0]   s_axi_rresp,
    
    // QSPI Portları
     output wire        sclk,
     output wire        cs,
     inout  wire         QIO0,
     inout  wire         QIO1,
     inout  wire         QIO2,
     inout  wire         QIO3
    );

reg   [31:0]  QSPI_CCR;
reg   [31:0]  QSPI_ADR;

reg   [31:0]  QSPI_DRX [7:0];
reg   [31:0]  QSPI_STA;


wire done;
wire idle;
reg start_instr;

reg data_set;
reg addr_set;

reg[31:0] temp_data [7:0];



// Read Operasyonları için
assign s_axi_rresp   = 2'b00; // Her koşulda Okay
always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn)
    if(!s_axi_aresetn) begin
        s_axi_rdata     <= 0;
        s_axi_rvalid    <= 0; 
        s_axi_arready   <= 1;
    end
    else begin
    
        if(s_axi_arready && s_axi_arvalid) begin
            // Master belirttiği adresteki register'ın değerini istiyor
            s_axi_arready <= 0;
            s_axi_rvalid <= 1;
            case(s_axi_araddr)
                `QSPI_CCR_OFFSET: s_axi_rdata <= QSPI_CCR;
                `QSPI_ADR_OFFSET: s_axi_rdata <= QSPI_ADR;
                `QSPI_DR0_OFFSET: s_axi_rdata <= QSPI_DRX[0];
                `QSPI_DR1_OFFSET: s_axi_rdata <= QSPI_DRX[1];
                `QSPI_DR2_OFFSET: s_axi_rdata <= QSPI_DRX[2];
                `QSPI_DR3_OFFSET: s_axi_rdata <= QSPI_DRX[3];
                `QSPI_DR4_OFFSET: s_axi_rdata <= QSPI_DRX[4];
                `QSPI_DR5_OFFSET: s_axi_rdata <= QSPI_DRX[5];
                `QSPI_DR6_OFFSET: s_axi_rdata <= QSPI_DRX[6];
                `QSPI_DR7_OFFSET: s_axi_rdata <= QSPI_DRX[7];
                `QSPI_STA_OFFSET: s_axi_rdata <= QSPI_STA;
            endcase
        end
        if(s_axi_rready && s_axi_rvalid) begin 
            // Master Data'yı kaptı, valid'imizi indirelim.
            s_axi_arready <= 1;
            s_axi_rvalid  <= 0;
        end
    end


// Write Operasyonu
reg   [31:0]  awaddr;
reg   [31:0]  wdata;

reg address_received;
reg data_received;

assign s_axi_bresp = 2'b00;
always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn)
    if(!s_axi_aresetn) begin
        QSPI_CCR            <= 0;
        QSPI_ADR            <= 0;
        QSPI_DRX[0]         <= 0;
        QSPI_DRX[1]         <= 0;
        QSPI_DRX[2]         <= 0;
        QSPI_DRX[3]         <= 0;
        QSPI_DRX[4]         <= 0;
        QSPI_DRX[5]         <= 0;
        QSPI_DRX[6]         <= 0;
        QSPI_DRX[7]         <= 0;
        QSPI_STA            <= 0;
        s_axi_awready       <= 1;
        s_axi_wready        <= 1;
        s_axi_bvalid        <= 0;
        awaddr              <= 0;
        wdata               <= 0;
        address_received    <= 0;
        data_received       <= 0;
        start_instr         <= 0;
        data_set            <= 0;
    end
    else begin
        start_instr         <= 0;
        // Adresi depola
        if(s_axi_awready && s_axi_awvalid) begin
        s_axi_awready       <= 0;
        awaddr              <= s_axi_awaddr;
        address_received    <= 1;
        end
        
        // UART çalışmadığı vakit register'lara data yazılabilir
        // Aksi takdirde, çalışırken yapılan bir yazım sistemi bozabilirdi.
        if(idle && !data_received) s_axi_wready <= 1;
        else                   s_axi_wready <= 0;
        
        if(s_axi_wready && s_axi_wvalid) begin
            // Master yazım yapmak istiyor
            wdata           <= s_axi_wdata;
            data_received   <= 1;
            s_axi_wready    <= 0;
        end
        
        if(address_received && data_received) begin
            address_received    <= 0;
            data_received       <= 0;
            s_axi_bvalid        <= 1;
            
            s_axi_awready       <= 1;
            case(awaddr)
                `QSPI_CCR_OFFSET: begin
                    QSPI_CCR <= wdata;
                    start_instr <= 1;
                end
                `QSPI_ADR_OFFSET: begin
                QSPI_ADR    <= wdata;
                addr_set    <= 1;
                end
                `QSPI_DR0_OFFSET: begin
                QSPI_DRX[0] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR1_OFFSET: begin
                QSPI_DRX[1] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR2_OFFSET: begin
                QSPI_DRX[2] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR3_OFFSET: begin
                QSPI_DRX[3] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR4_OFFSET: begin
                QSPI_DRX[4] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR5_OFFSET: begin
                QSPI_DRX[5] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR6_OFFSET: begin
                QSPI_DRX[6] <= wdata;
                data_set    <= 1;
                end
                `QSPI_DR7_OFFSET: begin
                QSPI_DRX[7] <= wdata;
                data_set    <= 1;
                end
                //`QSPI_STA_OFFSET: QSPI_STA <= wdata; This Reg is RO!
            endcase
        end
        
        if(s_axi_bvalid && s_axi_bready) s_axi_bvalid <= 0;
     
        if(done)    begin
            QSPI_STA[0] <= 1;
            data_set    <= 0;
            addr_set    <= 0;
            if(QSPI_CCR[10] == READ) begin
                QSPI_DRX <= temp_data;
            end
            
            
        end
        
        if(!idle)   QSPI_STA[1] <= 1;
        else        QSPI_STA[1] <= 0;
    end

wire sclk_en;
wire bit_sample_tick;
wire bit_shift_tick;
wire [5:0] bit_cnt;
wire [7:0] byte_cnt;
wire byte_cnt_en;
wire bit_cnt_en;
wire receiver_en;
wire [2:0] state;

sclk_gen sclk_gen(
    .clk(s_axi_aclk),
    .aresetn(s_axi_aresetn),
    .clk_div(QSPI_CCR[30:25]),
    .sclk_en(sclk_en),
    .bit_sample_tick(bit_sample_tick),
    .bit_shift_tick(bit_shift_tick),
    .sclk(sclk)
);

bit_counter bit_counter(
    .clk(s_axi_aclk),
    .aresetn(s_axi_aresetn),
    
    .state(state),
    .dummy_amount(QSPI_CCR[15:11]),
    .data_width(QSPI_CCR[9:8]),
    .bit_cnt(bit_cnt),
    .bit_cnt_en(bit_cnt_en),
    .bit_cnt_tick(bit_sample_tick)
);

byte_counter byte_counter(
    .clk(s_axi_aclk),
    .aresetn(s_axi_aresetn),
    
    .bytes(QSPI_CCR[20:16]), 
    .data_width(QSPI_CCR[9:8]),
    .bit_sample_tick(bit_sample_tick),
    .byte_cnt_en(byte_cnt_en),

    .byte_cnt(byte_cnt)
);


wire [2:0]using_data_reg;
wire [4:0]using_data_bit;
fsm fsm(
    .clk(s_axi_aclk),
    .aresetn(s_axi_aresetn),
    
    .start_transfer(start_instr),
    .bit_sample_tick(bit_sample_tick),
    .bit_shift_tick(bit_shift_tick),
    .bit_cnt(bit_cnt),
    .byte_cnt(byte_cnt),
    .dummy_amount(QSPI_CCR[15:11]),
    .data_width(QSPI_CCR[9:8]),
    .r_or_w(QSPI_CCR[10]),
    
    .address(QSPI_ADR[23:0]),
    .instruction(QSPI_CCR[7:0]),
    .data_set(data_set),
    .addr_set(addr_set),
    .data_reg(QSPI_DRX),
    
    .sclk_en(sclk_en),
    .bit_cnt_en(bit_cnt_en),
    .byte_cnt_en(byte_cnt_en),
    .receiver_en(receiver_en),
    
    .state(state),
    .idle(idle),
    .done(done),
    .using_data_reg(using_data_reg),
    .using_data_bit(using_data_bit),
    
    .qio0(QIO0),
    .qio1(QIO1),
    .qio2(QIO2),
    .qio3(QIO3),
    
    .cs(cs)
    
);


always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn)
    if(!s_axi_aresetn) temp_data <= '{default: '0};
    else if(receiver_en && bit_sample_tick) begin
        case(QSPI_CCR[9:8])
        
            SINGLE_MODE: temp_data[using_data_reg][using_data_bit + 0] <= QIO1;
            
            DUAL_MODE: begin
                temp_data[using_data_reg][using_data_bit + 1] <= QIO1;
                temp_data[using_data_reg][using_data_bit + 0] <= QIO0;
            end
            
            QUAD_MODE: begin
                temp_data[using_data_reg][using_data_bit + 3] <= QIO3;
                temp_data[using_data_reg][using_data_bit + 2] <= QIO2;
                temp_data[using_data_reg][using_data_bit + 1] <= QIO1;
                temp_data[using_data_reg][using_data_bit + 0] <= QIO0;
            end
            
        endcase
    end
    else if(done) temp_data <= '{default: '0};


endmodule
