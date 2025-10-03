`timescale 1ns / 1ps

module design_tb;

reg clk;
reg aresetn;

wire sclk;
wire cs;
wire QIO0;
wire QIO1;
wire QIO2;
wire QIO3;
qspi_integrated_wrapper dut(
        .QIO0_0(QIO0),
        .QIO1_0(QIO1),
        .QIO2_0(QIO2),
        .QIO3_0(QIO3),
        .cs_0(cs),
        .s_axi_aclk_0(clk),
        .s_axi_aresetn_0(aresetn),
        .sclk_0(sclk)
);


MX25L12835F flash_mem( 
.SCLK(sclk), 
.CS(cs), 
.SI(QIO0), 
.SO(QIO1), 
.WP(QIO2), 
.SIO3(QIO3) 
);


always #10 clk = !clk;

initial begin
clk = 0;
aresetn = 0;
#900000
aresetn = 1;


end



endmodule
