//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
//Date        : Tue Sep 30 23:14:55 2025
//Host        : LAPTOP-PALGQ262 running 64-bit Ubuntu 24.04.3 LTS
//Command     : generate_target qspi_integrated_wrapper.bd
//Design      : qspi_integrated_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module qspi_integrated_wrapper
   (QIO0_0,
    QIO1_0,
    QIO2_0,
    QIO3_0,
    cs_0,
    s_axi_aclk_0,
    s_axi_aresetn_0,
    sclk_0);
  inout QIO0_0;
  inout QIO1_0;
  inout QIO2_0;
  inout QIO3_0;
  output cs_0;
  input s_axi_aclk_0;
  input s_axi_aresetn_0;
  output sclk_0;

  wire QIO0_0;
  wire QIO1_0;
  wire QIO2_0;
  wire QIO3_0;
  wire cs_0;
  wire s_axi_aclk_0;
  wire s_axi_aresetn_0;
  wire sclk_0;

  qspi_integrated qspi_integrated_i
       (.QIO0_0(QIO0_0),
        .QIO1_0(QIO1_0),
        .QIO2_0(QIO2_0),
        .QIO3_0(QIO3_0),
        .cs_0(cs_0),
        .s_axi_aclk_0(s_axi_aclk_0),
        .s_axi_aresetn_0(s_axi_aresetn_0),
        .sclk_0(sclk_0));
endmodule
