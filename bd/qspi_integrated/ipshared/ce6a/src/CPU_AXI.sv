`timescale 1ns / 1ps

module CPU_AXI (

  input  logic         S_AXI_ACLK,
  input  logic         S_AXI_ARESETN,

  // ---------------- DATA AXI MASTER ----------------
  output logic         S_AXI_AWVALID_data,
  input  logic         S_AXI_AWREADY_data,
  output logic [31:0]  S_AXI_AWADDR_data,
  output logic [2:0]   S_AXI_AWPROT_data,

  output logic         S_AXI_WVALID_data,
  input  logic         S_AXI_WREADY_data,
  output logic [31:0]  S_AXI_WDATA_data,
  output logic [3:0]   S_AXI_WSTRB_data,

  input  logic         S_AXI_BVALID_data,
  output logic         S_AXI_BREADY_data,
  input  logic [1:0]   S_AXI_BRESP_data,

  output logic         S_AXI_ARVALID_data,
  input  logic         S_AXI_ARREADY_data,
  output logic [31:0]  S_AXI_ARADDR_data,
  output logic [2:0]   S_AXI_ARPROT_data,

  input  logic         S_AXI_RVALID_data,
  output logic         S_AXI_RREADY_data,
  input  logic [31:0]  S_AXI_RDATA_data,
  input  logic [1:0]   S_AXI_RRESP_data,


  // ---------------- INSTRUCTION AXI MASTER ----------------
  output logic         S_AXI_AWVALID_instr,
  input  logic         S_AXI_AWREADY_instr,
  output logic [31:0]  S_AXI_AWADDR_instr,
  output logic [2:0]   S_AXI_AWPROT_instr,

  output logic         S_AXI_WVALID_instr,
  input  logic         S_AXI_WREADY_instr,
  output logic [31:0]  S_AXI_WDATA_instr,
  output logic [3:0]   S_AXI_WSTRB_instr,

  input  logic         S_AXI_BVALID_instr,
  output logic         S_AXI_BREADY_instr,
  input  logic [1:0]   S_AXI_BRESP_instr,

  output logic         S_AXI_ARVALID_instr,
  input  logic         S_AXI_ARREADY_instr,
  output logic [31:0]  S_AXI_ARADDR_instr,
  output logic [2:0]   S_AXI_ARPROT_instr,

  input  logic         S_AXI_RVALID_instr,
  output logic         S_AXI_RREADY_instr,
  input  logic [31:0]  S_AXI_RDATA_instr,
  input  logic [1:0]   S_AXI_RRESP_instr

);
  
  logic instr_req_o;
  logic instr_gnt_i;
  logic instr_rvalid_i;
  logic [31:0] instr_addr_o;
  logic [31:0] instr_rdata_i;

  logic data_req_o;
  logic data_gnt_i;
  logic data_rvalid_i;
  logic data_we_o;
  logic [ 3:0] data_be_o;
  logic [31:0] data_addr_o;
  logic [31:0] data_wdata_o;
  logic [31:0] data_rdata_i;
  
  
  
  // ---------------- DATA AXI MASTER ----------------
core2axi #(
  .AXI4_ADDRESS_WIDTH(32),
  .AXI4_RDATA_WIDTH(32),
  .AXI4_WDATA_WIDTH(32),
  .AXI4_ID_WIDTH(16),
  .AXI4_USER_WIDTH(16),
  .REGISTERED_GRANT("FALSE")
) core2axi_data (
  .clk_i(S_AXI_ACLK),
  .rst_ni(S_AXI_ARESETN),

  // core side
  .data_req_i   (data_req_o),
  .data_gnt_o   (data_gnt_i),
  .data_rvalid_o(data_rvalid_i),
  .data_addr_i  (data_addr_o),
  .data_we_i    (data_we_o),
  .data_be_i    (data_be_o),
  .data_rdata_o (data_rdata_i),
  .data_wdata_i (data_wdata_o),

  // AXI side
  .aw_id_o(),
  .aw_addr_o   (S_AXI_AWADDR_data),
  .aw_len_o(),
  .aw_size_o(),
  .aw_burst_o(),
  .aw_lock_o(),
  .aw_cache_o(),
  .aw_prot_o   (S_AXI_AWPROT_data),
  .aw_region_o(),
  .aw_user_o(),
  .aw_qos_o(),
  .aw_valid_o  (S_AXI_AWVALID_data),
  .aw_ready_i  (S_AXI_AWREADY_data),

  .w_data_o    (S_AXI_WDATA_data),
  .w_strb_o    (S_AXI_WSTRB_data),
  .w_last_o(),
  .w_user_o(),
  .w_valid_o   (S_AXI_WVALID_data),
  .w_ready_i   (S_AXI_WREADY_data),

  .b_id_i(),
  .b_resp_i    (S_AXI_BRESP_data),
  .b_valid_i   (S_AXI_BVALID_data),
  .b_user_i(),
  .b_ready_o   (S_AXI_BREADY_data),

  .ar_id_o(),
  .ar_addr_o   (S_AXI_ARADDR_data),
  .ar_len_o(),
  .ar_size_o(),
  .ar_burst_o(),
  .ar_lock_o(),
  .ar_cache_o(),
  .ar_prot_o   (S_AXI_ARPROT_data),
  .ar_region_o(),
  .ar_user_o(),
  .ar_qos_o(),
  .ar_valid_o  (S_AXI_ARVALID_data),
  .ar_ready_i  (S_AXI_ARREADY_data),

  .r_id_i(),
  .r_data_i    (S_AXI_RDATA_data),
  .r_resp_i    (S_AXI_RRESP_data),
  .r_last_i(),
  .r_user_i(),
  .r_valid_i   (S_AXI_RVALID_data),
  .r_ready_o   (S_AXI_RREADY_data)
);


// ---------------- INSTRUCTION AXI MASTER ----------------
core2axi #(
  .AXI4_ADDRESS_WIDTH(32),
  .AXI4_RDATA_WIDTH(32),
  .AXI4_WDATA_WIDTH(32),
  .AXI4_ID_WIDTH(16),
  .AXI4_USER_WIDTH(16),
  .REGISTERED_GRANT("FALSE")
) core2axi_instr (
  .clk_i(S_AXI_ACLK),
  .rst_ni(S_AXI_ARESETN),

  // core side (read-only)
  .data_req_i   (instr_req_o),
  .data_gnt_o   (instr_gnt_i),
  .data_rvalid_o(instr_rvalid_i),
  .data_addr_i  (instr_addr_o),
  .data_we_i    (1'b0),          // unused for instr
  .data_be_i    (4'b0000),       // unused for instr
  .data_rdata_o (instr_rdata_i),
  .data_wdata_i (32'b0),         // unused for instr

  // AXI side
  .aw_id_o(),
  .aw_addr_o   (S_AXI_AWADDR_instr),
  .aw_len_o(),
  .aw_size_o(),
  .aw_burst_o(),
  .aw_lock_o(),
  .aw_cache_o(),
  .aw_prot_o   (S_AXI_AWPROT_instr),
  .aw_region_o(),
  .aw_user_o(),
  .aw_qos_o(),
  .aw_valid_o  (S_AXI_AWVALID_instr),
  .aw_ready_i  (S_AXI_AWREADY_instr),

  .w_data_o    (S_AXI_WDATA_instr),
  .w_strb_o    (S_AXI_WSTRB_instr),
  .w_last_o(),
  .w_user_o(),
  .w_valid_o   (S_AXI_WVALID_instr),
  .w_ready_i   (S_AXI_WREADY_instr),

  .b_id_i(),
  .b_resp_i    (S_AXI_BRESP_instr),
  .b_valid_i   (S_AXI_BVALID_instr),
  .b_user_i(),
  .b_ready_o   (S_AXI_BREADY_instr),

  .ar_id_o(),
  .ar_addr_o   (S_AXI_ARADDR_instr),
  .ar_len_o(),
  .ar_size_o(),
  .ar_burst_o(),
  .ar_lock_o(),
  .ar_cache_o(),
  .ar_prot_o   (S_AXI_ARPROT_instr),
  .ar_region_o(),
  .ar_user_o(),
  .ar_qos_o(),
  .ar_valid_o  (S_AXI_ARVALID_instr),
  .ar_ready_i  (S_AXI_ARREADY_instr),

  .r_id_i(),
  .r_data_i    (S_AXI_RDATA_instr),
  .r_resp_i    (S_AXI_RRESP_instr),
  .r_last_i(),
  .r_user_i(),
  .r_valid_i   (S_AXI_RVALID_instr),
  .r_ready_o   (S_AXI_RREADY_instr)
);
  
  cv32e40p_top # (
    .COREV_PULP(0),
    .COREV_CLUSTER(0),
    .FPU(0),
    .FPU_ADDMUL_LAT(0),
    .FPU_OTHERS_LAT(0),
    .ZFINX(0),
    .NUM_MHPMCOUNTERS(1)
  )
  cv32e40p_top_inst (
    .clk_i                  (S_AXI_ACLK),
    .rst_ni                 (S_AXI_ARESETN),
    .pulp_clock_en_i        (0),
    .scan_cg_en_i           (0),
    .boot_addr_i            (32'h0000_0000),
    .mtvec_addr_i           (32'h0000_0000),
    .dm_halt_addr_i         (32'h0000_0000),
    .hart_id_i              (),
    .dm_exception_addr_i    (0000_0000),
    .instr_req_o            (instr_req_o),
    .instr_gnt_i            (instr_gnt_i),
    .instr_rvalid_i         (instr_rvalid_i),
    .instr_addr_o           (instr_addr_o),
    .instr_rdata_i          (instr_rdata_i),
    .data_req_o             (data_req_o),
    .data_gnt_i             (data_gnt_i),
    .data_rvalid_i          (data_rvalid_i),
    .data_we_o              (data_we_o),
    .data_be_o              (data_be_o),
    .data_addr_o            (data_addr_o),
    .data_wdata_o           (data_wdata_o),
    .data_rdata_i           (data_rdata_i),
    .irq_i                  (0),
    .irq_ack_o              (),
    .irq_id_o               (),
    .debug_req_i            (0),
    .debug_havereset_o      (),
    .debug_running_o        (),
    .debug_halted_o         (),
    .fetch_enable_i         (1),
    .core_sleep_o           ()
  );

endmodule
