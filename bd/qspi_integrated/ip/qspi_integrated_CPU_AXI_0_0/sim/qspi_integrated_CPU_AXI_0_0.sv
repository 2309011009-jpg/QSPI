// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2025 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: localdomain:user:CPU_AXI:1.0
// IP Revision: 2

`timescale 1ns/1ps

(* IP_DEFINITION_SOURCE = "package_project" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module qspi_integrated_CPU_AXI_0_0 (
  S_AXI_ACLK,
  S_AXI_ARESETN,
  S_AXI_AWVALID_data,
  S_AXI_AWREADY_data,
  S_AXI_AWADDR_data,
  S_AXI_AWPROT_data,
  S_AXI_WVALID_data,
  S_AXI_WREADY_data,
  S_AXI_WDATA_data,
  S_AXI_WSTRB_data,
  S_AXI_BVALID_data,
  S_AXI_BREADY_data,
  S_AXI_BRESP_data,
  S_AXI_ARVALID_data,
  S_AXI_ARREADY_data,
  S_AXI_ARADDR_data,
  S_AXI_ARPROT_data,
  S_AXI_RVALID_data,
  S_AXI_RREADY_data,
  S_AXI_RDATA_data,
  S_AXI_RRESP_data,
  S_AXI_AWVALID_instr,
  S_AXI_AWREADY_instr,
  S_AXI_AWADDR_instr,
  S_AXI_AWPROT_instr,
  S_AXI_WVALID_instr,
  S_AXI_WREADY_instr,
  S_AXI_WDATA_instr,
  S_AXI_WSTRB_instr,
  S_AXI_BVALID_instr,
  S_AXI_BREADY_instr,
  S_AXI_BRESP_instr,
  S_AXI_ARVALID_instr,
  S_AXI_ARREADY_instr,
  S_AXI_ARADDR_instr,
  S_AXI_ARPROT_instr,
  S_AXI_RVALID_instr,
  S_AXI_RREADY_instr,
  S_AXI_RDATA_instr,
  S_AXI_RRESP_instr
);

(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ACLK, ASSOCIATED_RESET S_AXI_ARESETN, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN qspi_integrated_s_axi_aclk_0, INSERT_VIP 0" *)
input wire S_AXI_ACLK;
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
input wire S_AXI_ARESETN;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data AWVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_data, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WU\
SER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire S_AXI_AWVALID_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data AWREADY" *)
input wire S_AXI_AWREADY_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data AWADDR" *)
output wire [31 : 0] S_AXI_AWADDR_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data AWPROT" *)
output wire [2 : 0] S_AXI_AWPROT_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data WVALID" *)
output wire S_AXI_WVALID_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data WREADY" *)
input wire S_AXI_WREADY_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data WDATA" *)
output wire [31 : 0] S_AXI_WDATA_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data WSTRB" *)
output wire [3 : 0] S_AXI_WSTRB_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data BVALID" *)
input wire S_AXI_BVALID_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data BREADY" *)
output wire S_AXI_BREADY_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data BRESP" *)
input wire [1 : 0] S_AXI_BRESP_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data ARVALID" *)
output wire S_AXI_ARVALID_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data ARREADY" *)
input wire S_AXI_ARREADY_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data ARADDR" *)
output wire [31 : 0] S_AXI_ARADDR_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data ARPROT" *)
output wire [2 : 0] S_AXI_ARPROT_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data RVALID" *)
input wire S_AXI_RVALID_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data RREADY" *)
output wire S_AXI_RREADY_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data RDATA" *)
input wire [31 : 0] S_AXI_RDATA_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_data RRESP" *)
input wire [1 : 0] S_AXI_RRESP_data;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr AWVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_instr, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, W\
USER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire S_AXI_AWVALID_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr AWREADY" *)
input wire S_AXI_AWREADY_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr AWADDR" *)
output wire [31 : 0] S_AXI_AWADDR_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr AWPROT" *)
output wire [2 : 0] S_AXI_AWPROT_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr WVALID" *)
output wire S_AXI_WVALID_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr WREADY" *)
input wire S_AXI_WREADY_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr WDATA" *)
output wire [31 : 0] S_AXI_WDATA_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr WSTRB" *)
output wire [3 : 0] S_AXI_WSTRB_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr BVALID" *)
input wire S_AXI_BVALID_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr BREADY" *)
output wire S_AXI_BREADY_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr BRESP" *)
input wire [1 : 0] S_AXI_BRESP_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr ARVALID" *)
output wire S_AXI_ARVALID_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr ARREADY" *)
input wire S_AXI_ARREADY_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr ARADDR" *)
output wire [31 : 0] S_AXI_ARADDR_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr ARPROT" *)
output wire [2 : 0] S_AXI_ARPROT_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr RVALID" *)
input wire S_AXI_RVALID_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr RREADY" *)
output wire S_AXI_RREADY_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr RDATA" *)
input wire [31 : 0] S_AXI_RDATA_instr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_instr RRESP" *)
input wire [1 : 0] S_AXI_RRESP_instr;

  CPU_AXI inst (
    .S_AXI_ACLK(S_AXI_ACLK),
    .S_AXI_ARESETN(S_AXI_ARESETN),
    .S_AXI_AWVALID_data(S_AXI_AWVALID_data),
    .S_AXI_AWREADY_data(S_AXI_AWREADY_data),
    .S_AXI_AWADDR_data(S_AXI_AWADDR_data),
    .S_AXI_AWPROT_data(S_AXI_AWPROT_data),
    .S_AXI_WVALID_data(S_AXI_WVALID_data),
    .S_AXI_WREADY_data(S_AXI_WREADY_data),
    .S_AXI_WDATA_data(S_AXI_WDATA_data),
    .S_AXI_WSTRB_data(S_AXI_WSTRB_data),
    .S_AXI_BVALID_data(S_AXI_BVALID_data),
    .S_AXI_BREADY_data(S_AXI_BREADY_data),
    .S_AXI_BRESP_data(S_AXI_BRESP_data),
    .S_AXI_ARVALID_data(S_AXI_ARVALID_data),
    .S_AXI_ARREADY_data(S_AXI_ARREADY_data),
    .S_AXI_ARADDR_data(S_AXI_ARADDR_data),
    .S_AXI_ARPROT_data(S_AXI_ARPROT_data),
    .S_AXI_RVALID_data(S_AXI_RVALID_data),
    .S_AXI_RREADY_data(S_AXI_RREADY_data),
    .S_AXI_RDATA_data(S_AXI_RDATA_data),
    .S_AXI_RRESP_data(S_AXI_RRESP_data),
    .S_AXI_AWVALID_instr(S_AXI_AWVALID_instr),
    .S_AXI_AWREADY_instr(S_AXI_AWREADY_instr),
    .S_AXI_AWADDR_instr(S_AXI_AWADDR_instr),
    .S_AXI_AWPROT_instr(S_AXI_AWPROT_instr),
    .S_AXI_WVALID_instr(S_AXI_WVALID_instr),
    .S_AXI_WREADY_instr(S_AXI_WREADY_instr),
    .S_AXI_WDATA_instr(S_AXI_WDATA_instr),
    .S_AXI_WSTRB_instr(S_AXI_WSTRB_instr),
    .S_AXI_BVALID_instr(S_AXI_BVALID_instr),
    .S_AXI_BREADY_instr(S_AXI_BREADY_instr),
    .S_AXI_BRESP_instr(S_AXI_BRESP_instr),
    .S_AXI_ARVALID_instr(S_AXI_ARVALID_instr),
    .S_AXI_ARREADY_instr(S_AXI_ARREADY_instr),
    .S_AXI_ARADDR_instr(S_AXI_ARADDR_instr),
    .S_AXI_ARPROT_instr(S_AXI_ARPROT_instr),
    .S_AXI_RVALID_instr(S_AXI_RVALID_instr),
    .S_AXI_RREADY_instr(S_AXI_RREADY_instr),
    .S_AXI_RDATA_instr(S_AXI_RDATA_instr),
    .S_AXI_RRESP_instr(S_AXI_RRESP_instr)
  );
endmodule
