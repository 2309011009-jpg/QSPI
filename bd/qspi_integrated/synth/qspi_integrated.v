//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
//Date        : Tue Sep 30 23:14:54 2025
//Host        : LAPTOP-PALGQ262 running 64-bit Ubuntu 24.04.3 LTS
//Command     : generate_target qspi_integrated.bd
//Design      : qspi_integrated
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "qspi_integrated,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=qspi_integrated,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=9,numReposBlks=9,numNonXlnxBlks=2,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_bram_cntlr_cnt=1,da_clkrst_cnt=3,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "qspi_integrated.hwdef" *) 
module qspi_integrated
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S_AXI_ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S_AXI_ACLK_0, ASSOCIATED_RESET s_axi_aresetn_0, CLK_DOMAIN qspi_integrated_s_axi_aclk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input s_axi_aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn_0;
  output sclk_0;

  wire [31:0]CPU_AXI_0_S_AXI_data_ARADDR;
  wire [2:0]CPU_AXI_0_S_AXI_data_ARPROT;
  wire [0:0]CPU_AXI_0_S_AXI_data_ARREADY;
  wire CPU_AXI_0_S_AXI_data_ARVALID;
  wire [31:0]CPU_AXI_0_S_AXI_data_AWADDR;
  wire [2:0]CPU_AXI_0_S_AXI_data_AWPROT;
  wire [0:0]CPU_AXI_0_S_AXI_data_AWREADY;
  wire CPU_AXI_0_S_AXI_data_AWVALID;
  wire CPU_AXI_0_S_AXI_data_BREADY;
  wire [1:0]CPU_AXI_0_S_AXI_data_BRESP;
  wire [0:0]CPU_AXI_0_S_AXI_data_BVALID;
  wire [31:0]CPU_AXI_0_S_AXI_data_RDATA;
  wire CPU_AXI_0_S_AXI_data_RREADY;
  wire [1:0]CPU_AXI_0_S_AXI_data_RRESP;
  wire [0:0]CPU_AXI_0_S_AXI_data_RVALID;
  wire [31:0]CPU_AXI_0_S_AXI_data_WDATA;
  wire [0:0]CPU_AXI_0_S_AXI_data_WREADY;
  wire [3:0]CPU_AXI_0_S_AXI_data_WSTRB;
  wire CPU_AXI_0_S_AXI_data_WVALID;
  wire [31:0]CPU_AXI_0_S_AXI_instr_ARADDR;
  wire [2:0]CPU_AXI_0_S_AXI_instr_ARPROT;
  wire CPU_AXI_0_S_AXI_instr_ARREADY;
  wire CPU_AXI_0_S_AXI_instr_ARVALID;
  wire [31:0]CPU_AXI_0_S_AXI_instr_AWADDR;
  wire [2:0]CPU_AXI_0_S_AXI_instr_AWPROT;
  wire CPU_AXI_0_S_AXI_instr_AWREADY;
  wire CPU_AXI_0_S_AXI_instr_AWVALID;
  wire CPU_AXI_0_S_AXI_instr_BREADY;
  wire [1:0]CPU_AXI_0_S_AXI_instr_BRESP;
  wire CPU_AXI_0_S_AXI_instr_BVALID;
  wire [31:0]CPU_AXI_0_S_AXI_instr_RDATA;
  wire CPU_AXI_0_S_AXI_instr_RREADY;
  wire [1:0]CPU_AXI_0_S_AXI_instr_RRESP;
  wire CPU_AXI_0_S_AXI_instr_RVALID;
  wire [31:0]CPU_AXI_0_S_AXI_instr_WDATA;
  wire CPU_AXI_0_S_AXI_instr_WREADY;
  wire [3:0]CPU_AXI_0_S_AXI_instr_WSTRB;
  wire CPU_AXI_0_S_AXI_instr_WVALID;
  wire QIO0_0;
  wire QIO1_0;
  wire QIO2_0;
  wire QIO3_0;
  wire [12:0]axi_bram_ctrl_0_bram_addr_a;
  wire axi_bram_ctrl_0_bram_clk_a;
  wire axi_bram_ctrl_0_bram_en_a;
  wire [31:0]axi_crossbar_0_M00_AXI_ARADDR;
  wire [2:0]axi_crossbar_0_M00_AXI_ARPROT;
  wire axi_crossbar_0_M00_AXI_ARREADY;
  wire [0:0]axi_crossbar_0_M00_AXI_ARVALID;
  wire [31:0]axi_crossbar_0_M00_AXI_AWADDR;
  wire [2:0]axi_crossbar_0_M00_AXI_AWPROT;
  wire axi_crossbar_0_M00_AXI_AWREADY;
  wire [0:0]axi_crossbar_0_M00_AXI_AWVALID;
  wire [0:0]axi_crossbar_0_M00_AXI_BREADY;
  wire [1:0]axi_crossbar_0_M00_AXI_BRESP;
  wire axi_crossbar_0_M00_AXI_BVALID;
  wire [31:0]axi_crossbar_0_M00_AXI_RDATA;
  wire [0:0]axi_crossbar_0_M00_AXI_RREADY;
  wire [1:0]axi_crossbar_0_M00_AXI_RRESP;
  wire axi_crossbar_0_M00_AXI_RVALID;
  wire [31:0]axi_crossbar_0_M00_AXI_WDATA;
  wire axi_crossbar_0_M00_AXI_WREADY;
  wire [3:0]axi_crossbar_0_M00_AXI_WSTRB;
  wire [0:0]axi_crossbar_0_M00_AXI_WVALID;
  wire [63:32]axi_crossbar_0_M01_AXI_ARADDR;
  wire axi_crossbar_0_M01_AXI_ARREADY;
  wire [1:1]axi_crossbar_0_M01_AXI_ARVALID;
  wire [63:32]axi_crossbar_0_M01_AXI_AWADDR;
  wire axi_crossbar_0_M01_AXI_AWREADY;
  wire [1:1]axi_crossbar_0_M01_AXI_AWVALID;
  wire [1:1]axi_crossbar_0_M01_AXI_BREADY;
  wire [1:0]axi_crossbar_0_M01_AXI_BRESP;
  wire axi_crossbar_0_M01_AXI_BVALID;
  wire [31:0]axi_crossbar_0_M01_AXI_RDATA;
  wire [1:1]axi_crossbar_0_M01_AXI_RREADY;
  wire [1:0]axi_crossbar_0_M01_AXI_RRESP;
  wire axi_crossbar_0_M01_AXI_RVALID;
  wire [63:32]axi_crossbar_0_M01_AXI_WDATA;
  wire axi_crossbar_0_M01_AXI_WREADY;
  wire [1:1]axi_crossbar_0_M01_AXI_WVALID;
  wire [31:0]blk_mem_gen_0_douta;
  wire cs_0;
  wire [10:0]ilslice_0_Dout;
  wire [10:0]ilslice_1_Dout;
  wire [12:0]instr_ctrl_bram_addr_a;
  wire instr_ctrl_bram_clk_a;
  wire instr_ctrl_bram_en_a;
  wire [31:0]instr_mem_douta;
  wire s_axi_aclk_0;
  wire s_axi_aresetn_0;
  wire sclk_0;

  qspi_integrated_CPU_AXI_0_0 CPU_AXI_0
       (.S_AXI_ACLK(s_axi_aclk_0),
        .S_AXI_ARADDR_data(CPU_AXI_0_S_AXI_data_ARADDR),
        .S_AXI_ARADDR_instr(CPU_AXI_0_S_AXI_instr_ARADDR),
        .S_AXI_ARESETN(s_axi_aresetn_0),
        .S_AXI_ARPROT_data(CPU_AXI_0_S_AXI_data_ARPROT),
        .S_AXI_ARPROT_instr(CPU_AXI_0_S_AXI_instr_ARPROT),
        .S_AXI_ARREADY_data(CPU_AXI_0_S_AXI_data_ARREADY),
        .S_AXI_ARREADY_instr(CPU_AXI_0_S_AXI_instr_ARREADY),
        .S_AXI_ARVALID_data(CPU_AXI_0_S_AXI_data_ARVALID),
        .S_AXI_ARVALID_instr(CPU_AXI_0_S_AXI_instr_ARVALID),
        .S_AXI_AWADDR_data(CPU_AXI_0_S_AXI_data_AWADDR),
        .S_AXI_AWADDR_instr(CPU_AXI_0_S_AXI_instr_AWADDR),
        .S_AXI_AWPROT_data(CPU_AXI_0_S_AXI_data_AWPROT),
        .S_AXI_AWPROT_instr(CPU_AXI_0_S_AXI_instr_AWPROT),
        .S_AXI_AWREADY_data(CPU_AXI_0_S_AXI_data_AWREADY),
        .S_AXI_AWREADY_instr(CPU_AXI_0_S_AXI_instr_AWREADY),
        .S_AXI_AWVALID_data(CPU_AXI_0_S_AXI_data_AWVALID),
        .S_AXI_AWVALID_instr(CPU_AXI_0_S_AXI_instr_AWVALID),
        .S_AXI_BREADY_data(CPU_AXI_0_S_AXI_data_BREADY),
        .S_AXI_BREADY_instr(CPU_AXI_0_S_AXI_instr_BREADY),
        .S_AXI_BRESP_data(CPU_AXI_0_S_AXI_data_BRESP),
        .S_AXI_BRESP_instr(CPU_AXI_0_S_AXI_instr_BRESP),
        .S_AXI_BVALID_data(CPU_AXI_0_S_AXI_data_BVALID),
        .S_AXI_BVALID_instr(CPU_AXI_0_S_AXI_instr_BVALID),
        .S_AXI_RDATA_data(CPU_AXI_0_S_AXI_data_RDATA),
        .S_AXI_RDATA_instr(CPU_AXI_0_S_AXI_instr_RDATA),
        .S_AXI_RREADY_data(CPU_AXI_0_S_AXI_data_RREADY),
        .S_AXI_RREADY_instr(CPU_AXI_0_S_AXI_instr_RREADY),
        .S_AXI_RRESP_data(CPU_AXI_0_S_AXI_data_RRESP),
        .S_AXI_RRESP_instr(CPU_AXI_0_S_AXI_instr_RRESP),
        .S_AXI_RVALID_data(CPU_AXI_0_S_AXI_data_RVALID),
        .S_AXI_RVALID_instr(CPU_AXI_0_S_AXI_instr_RVALID),
        .S_AXI_WDATA_data(CPU_AXI_0_S_AXI_data_WDATA),
        .S_AXI_WDATA_instr(CPU_AXI_0_S_AXI_instr_WDATA),
        .S_AXI_WREADY_data(CPU_AXI_0_S_AXI_data_WREADY),
        .S_AXI_WREADY_instr(CPU_AXI_0_S_AXI_instr_WREADY),
        .S_AXI_WSTRB_data(CPU_AXI_0_S_AXI_data_WSTRB),
        .S_AXI_WSTRB_instr(CPU_AXI_0_S_AXI_instr_WSTRB),
        .S_AXI_WVALID_data(CPU_AXI_0_S_AXI_data_WVALID),
        .S_AXI_WVALID_instr(CPU_AXI_0_S_AXI_instr_WVALID));
  qspi_integrated_axi_bram_ctrl_0_3 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_bram_addr_a),
        .bram_clk_a(axi_bram_ctrl_0_bram_clk_a),
        .bram_en_a(axi_bram_ctrl_0_bram_en_a),
        .bram_rddata_a(blk_mem_gen_0_douta),
        .s_axi_aclk(s_axi_aclk_0),
        .s_axi_araddr(axi_crossbar_0_M00_AXI_ARADDR[12:0]),
        .s_axi_aresetn(s_axi_aresetn_0),
        .s_axi_arprot(axi_crossbar_0_M00_AXI_ARPROT),
        .s_axi_arready(axi_crossbar_0_M00_AXI_ARREADY),
        .s_axi_arvalid(axi_crossbar_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_crossbar_0_M00_AXI_AWADDR[12:0]),
        .s_axi_awprot(axi_crossbar_0_M00_AXI_AWPROT),
        .s_axi_awready(axi_crossbar_0_M00_AXI_AWREADY),
        .s_axi_awvalid(axi_crossbar_0_M00_AXI_AWVALID),
        .s_axi_bready(axi_crossbar_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_crossbar_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_crossbar_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_crossbar_0_M00_AXI_RDATA),
        .s_axi_rready(axi_crossbar_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_crossbar_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_crossbar_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_crossbar_0_M00_AXI_WDATA),
        .s_axi_wready(axi_crossbar_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_crossbar_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_crossbar_0_M00_AXI_WVALID));
  qspi_integrated_axi_crossbar_0_0 axi_crossbar_0
       (.aclk(s_axi_aclk_0),
        .aresetn(s_axi_aresetn_0),
        .m_axi_araddr({axi_crossbar_0_M01_AXI_ARADDR,axi_crossbar_0_M00_AXI_ARADDR}),
        .m_axi_arprot(axi_crossbar_0_M00_AXI_ARPROT),
        .m_axi_arready({axi_crossbar_0_M01_AXI_ARREADY,axi_crossbar_0_M00_AXI_ARREADY}),
        .m_axi_arvalid({axi_crossbar_0_M01_AXI_ARVALID,axi_crossbar_0_M00_AXI_ARVALID}),
        .m_axi_awaddr({axi_crossbar_0_M01_AXI_AWADDR,axi_crossbar_0_M00_AXI_AWADDR}),
        .m_axi_awprot(axi_crossbar_0_M00_AXI_AWPROT),
        .m_axi_awready({axi_crossbar_0_M01_AXI_AWREADY,axi_crossbar_0_M00_AXI_AWREADY}),
        .m_axi_awvalid({axi_crossbar_0_M01_AXI_AWVALID,axi_crossbar_0_M00_AXI_AWVALID}),
        .m_axi_bready({axi_crossbar_0_M01_AXI_BREADY,axi_crossbar_0_M00_AXI_BREADY}),
        .m_axi_bresp({axi_crossbar_0_M01_AXI_BRESP,axi_crossbar_0_M00_AXI_BRESP}),
        .m_axi_bvalid({axi_crossbar_0_M01_AXI_BVALID,axi_crossbar_0_M00_AXI_BVALID}),
        .m_axi_rdata({axi_crossbar_0_M01_AXI_RDATA,axi_crossbar_0_M00_AXI_RDATA}),
        .m_axi_rready({axi_crossbar_0_M01_AXI_RREADY,axi_crossbar_0_M00_AXI_RREADY}),
        .m_axi_rresp({axi_crossbar_0_M01_AXI_RRESP,axi_crossbar_0_M00_AXI_RRESP}),
        .m_axi_rvalid({axi_crossbar_0_M01_AXI_RVALID,axi_crossbar_0_M00_AXI_RVALID}),
        .m_axi_wdata({axi_crossbar_0_M01_AXI_WDATA,axi_crossbar_0_M00_AXI_WDATA}),
        .m_axi_wready({axi_crossbar_0_M01_AXI_WREADY,axi_crossbar_0_M00_AXI_WREADY}),
        .m_axi_wstrb(axi_crossbar_0_M00_AXI_WSTRB),
        .m_axi_wvalid({axi_crossbar_0_M01_AXI_WVALID,axi_crossbar_0_M00_AXI_WVALID}),
        .s_axi_araddr(CPU_AXI_0_S_AXI_data_ARADDR),
        .s_axi_arprot(CPU_AXI_0_S_AXI_data_ARPROT),
        .s_axi_arready(CPU_AXI_0_S_AXI_data_ARREADY),
        .s_axi_arvalid(CPU_AXI_0_S_AXI_data_ARVALID),
        .s_axi_awaddr(CPU_AXI_0_S_AXI_data_AWADDR),
        .s_axi_awprot(CPU_AXI_0_S_AXI_data_AWPROT),
        .s_axi_awready(CPU_AXI_0_S_AXI_data_AWREADY),
        .s_axi_awvalid(CPU_AXI_0_S_AXI_data_AWVALID),
        .s_axi_bready(CPU_AXI_0_S_AXI_data_BREADY),
        .s_axi_bresp(CPU_AXI_0_S_AXI_data_BRESP),
        .s_axi_bvalid(CPU_AXI_0_S_AXI_data_BVALID),
        .s_axi_rdata(CPU_AXI_0_S_AXI_data_RDATA),
        .s_axi_rready(CPU_AXI_0_S_AXI_data_RREADY),
        .s_axi_rresp(CPU_AXI_0_S_AXI_data_RRESP),
        .s_axi_rvalid(CPU_AXI_0_S_AXI_data_RVALID),
        .s_axi_wdata(CPU_AXI_0_S_AXI_data_WDATA),
        .s_axi_wready(CPU_AXI_0_S_AXI_data_WREADY),
        .s_axi_wstrb(CPU_AXI_0_S_AXI_data_WSTRB),
        .s_axi_wvalid(CPU_AXI_0_S_AXI_data_WVALID));
  qspi_integrated_blk_mem_gen_0_2 blk_mem_gen_0
       (.addra(ilslice_1_Dout),
        .clka(axi_bram_ctrl_0_bram_clk_a),
        .douta(blk_mem_gen_0_douta),
        .ena(axi_bram_ctrl_0_bram_en_a));
  assign ilslice_0_Dout = instr_ctrl_bram_addr_a[12:2];
  assign ilslice_1_Dout = axi_bram_ctrl_0_bram_addr_a[12:2];
  qspi_integrated_axi_bram_ctrl_0_2 instr_ctrl
       (.bram_addr_a(instr_ctrl_bram_addr_a),
        .bram_clk_a(instr_ctrl_bram_clk_a),
        .bram_en_a(instr_ctrl_bram_en_a),
        .bram_rddata_a(instr_mem_douta),
        .s_axi_aclk(s_axi_aclk_0),
        .s_axi_araddr(CPU_AXI_0_S_AXI_instr_ARADDR[12:0]),
        .s_axi_aresetn(s_axi_aresetn_0),
        .s_axi_arprot(CPU_AXI_0_S_AXI_instr_ARPROT),
        .s_axi_arready(CPU_AXI_0_S_AXI_instr_ARREADY),
        .s_axi_arvalid(CPU_AXI_0_S_AXI_instr_ARVALID),
        .s_axi_awaddr(CPU_AXI_0_S_AXI_instr_AWADDR[12:0]),
        .s_axi_awprot(CPU_AXI_0_S_AXI_instr_AWPROT),
        .s_axi_awready(CPU_AXI_0_S_AXI_instr_AWREADY),
        .s_axi_awvalid(CPU_AXI_0_S_AXI_instr_AWVALID),
        .s_axi_bready(CPU_AXI_0_S_AXI_instr_BREADY),
        .s_axi_bresp(CPU_AXI_0_S_AXI_instr_BRESP),
        .s_axi_bvalid(CPU_AXI_0_S_AXI_instr_BVALID),
        .s_axi_rdata(CPU_AXI_0_S_AXI_instr_RDATA),
        .s_axi_rready(CPU_AXI_0_S_AXI_instr_RREADY),
        .s_axi_rresp(CPU_AXI_0_S_AXI_instr_RRESP),
        .s_axi_rvalid(CPU_AXI_0_S_AXI_instr_RVALID),
        .s_axi_wdata(CPU_AXI_0_S_AXI_instr_WDATA),
        .s_axi_wready(CPU_AXI_0_S_AXI_instr_WREADY),
        .s_axi_wstrb(CPU_AXI_0_S_AXI_instr_WSTRB),
        .s_axi_wvalid(CPU_AXI_0_S_AXI_instr_WVALID));
  qspi_integrated_blk_mem_gen_0_1 instr_mem
       (.addra(ilslice_0_Dout),
        .clka(instr_ctrl_bram_clk_a),
        .douta(instr_mem_douta),
        .ena(instr_ctrl_bram_en_a));
  qspi_integrated_qspi_top_0_0 qspi_top_0
       (.QIO0(QIO0_0),
        .QIO1(QIO1_0),
        .QIO2(QIO2_0),
        .QIO3(QIO3_0),
        .cs(cs_0),
        .s_axi_aclk(s_axi_aclk_0),
        .s_axi_araddr(axi_crossbar_0_M01_AXI_ARADDR[39:32]),
        .s_axi_aresetn(s_axi_aresetn_0),
        .s_axi_arready(axi_crossbar_0_M01_AXI_ARREADY),
        .s_axi_arvalid(axi_crossbar_0_M01_AXI_ARVALID),
        .s_axi_awaddr(axi_crossbar_0_M01_AXI_AWADDR[39:32]),
        .s_axi_awready(axi_crossbar_0_M01_AXI_AWREADY),
        .s_axi_awvalid(axi_crossbar_0_M01_AXI_AWVALID),
        .s_axi_bready(axi_crossbar_0_M01_AXI_BREADY),
        .s_axi_bresp(axi_crossbar_0_M01_AXI_BRESP),
        .s_axi_bvalid(axi_crossbar_0_M01_AXI_BVALID),
        .s_axi_rdata(axi_crossbar_0_M01_AXI_RDATA),
        .s_axi_rready(axi_crossbar_0_M01_AXI_RREADY),
        .s_axi_rresp(axi_crossbar_0_M01_AXI_RRESP),
        .s_axi_rvalid(axi_crossbar_0_M01_AXI_RVALID),
        .s_axi_wdata(axi_crossbar_0_M01_AXI_WDATA),
        .s_axi_wready(axi_crossbar_0_M01_AXI_WREADY),
        .s_axi_wvalid(axi_crossbar_0_M01_AXI_WVALID),
        .sclk(sclk_0));
endmodule
