`timescale 1ps/1ps
module qspi_and_mem(
    // Generals
    input logic s_axi_aclk,
    input logic s_axi_aresetn,
    //

    // Write Address
    input logic[31:0] s_axi_awaddr,
    input logic s_axi_awvalid,
    output logic s_axi_awready,
    //

    // Write Data
    input logic[31:0] s_axi_wdata,
    //input logic[3:0] s_axi_wstrb,
    output logic s_axi_wready,
    input logic s_axi_wvalid,
    //
    
    // Write Response
    output logic[1:0] s_axi_bresp,
    output logic s_axi_bvalid,
    input logic s_axi_bready,
    
    
    //
    
    // Read Address
    input logic[31:0] s_axi_araddr,
    input logic s_axi_arvalid,
    output logic s_axi_arready,
    //
    
    // Read Data
    output logic[31:0] s_axi_rdata,
    input logic s_axi_rready,
    output logic s_axi_rvalid,
    output logic[1:0] s_axi_rresp
    //
    );
   
wire sclk;
logic cs;
wire IO0;
wire IO1;
wire IO2;
wire IO3;
   
   
   qspi_top qspi(
   .s_axi_aclk(s_axi_aclk),
   
    .s_axi_aresetn(s_axi_aresetn),
    //

    // Write Address
    .s_axi_awaddr(s_axi_awaddr),
    .s_axi_awvalid(s_axi_awvalid),
    .s_axi_awready(s_axi_awready),
    //

    // Write Data
    .s_axi_wdata(s_axi_wdata),
    //.s_axi_wstrb(s_axi_wstrb),
    .s_axi_wready(s_axi_wready),
    .s_axi_wvalid(s_axi_wvalid),
    //
    
    // Write Response
    .s_axi_bresp(s_axi_bresp),
    .s_axi_bvalid(s_axi_bvalid),
    .s_axi_bready(s_axi_bready),
    
    
    //
    
    // Read Address
    .s_axi_araddr(s_axi_araddr),
    .s_axi_arvalid(s_axi_arvalid),
    .s_axi_arready(s_axi_arready),
    //
    
    // Read Data
    .s_axi_rdata(s_axi_rdata),
    .s_axi_rready(s_axi_rready),
    .s_axi_rvalid(s_axi_rvalid),
    .s_axi_rresp(s_axi_rresp),
    
    //QSPI
    .sclk(sclk),
    .cs(cs),
    .QIO0(IO0),
    .QIO1(IO1),
    .QIO2(IO2),
    .QIO3(IO3)
   );
   

    MX25L12835F memory(
    
        .SI(IO0)     ,
        .SO(IO1)     ,
        // Controls
        .SCLK(sclk)    ,
        .CS(cs)  ,
        .RESET(1) ,
        .WP(IO2)  ,
        .SIO3(IO3)
    );
    
endmodule