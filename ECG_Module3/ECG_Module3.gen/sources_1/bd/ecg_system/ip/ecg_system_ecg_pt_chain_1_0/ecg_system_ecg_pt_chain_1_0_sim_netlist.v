// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.2 (win64) Build 6713330 Sat Nov 07 01:26:36 MST 2026
// Date        : Sun Dec 20 04:32:57 2026
// Host        : Mahadev running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/mahad/ECG_Module3/ECG_Module3.gen/sources_1/bd/ecg_system/ip/ecg_system_ecg_pt_chain_1_0/ecg_system_ecg_pt_chain_1_0_sim_netlist.v
// Design      : ecg_system_ecg_pt_chain_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ecg_system_ecg_pt_chain_1_0,ecg_soc_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "ecg_soc_top,Vivado 2026.2" *) 
(* NotValidForBitStream *)
module ecg_system_ecg_pt_chain_1_0
   (aclk,
    aresetn,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tlast,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tlast);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF m_axis:s_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN ecg_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN ecg_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [15:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN ecg_system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) output m_axis_tlast;

  wire aclk;
  wire aresetn;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire n_0_1731;
  wire [15:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;

  LUT1 #(
    .INIT(2'h1)) 
    i_1731
       (.I0(aresetn),
        .O(n_0_1731));
  ecg_system_ecg_pt_chain_1_0_ecg_soc_top inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid_reg(m_axis_tvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .v3_reg(s_axis_tready));
endmodule

(* ORIG_REF_NAME = "ecg_bandpass" *) 
module ecg_system_ecg_pt_chain_1_0_ecg_bandpass
   (p_0_in,
    bp_v,
    last3_reg_0,
    bp,
    sr1,
    aclk,
    s_axis_tdata,
    last3_reg_1,
    s_axis_tvalid,
    s_axis_tlast,
    bp_r,
    aresetn);
  output p_0_in;
  output bp_v;
  output last3_reg_0;
  output [15:0]bp;
  input [0:0]sr1;
  input aclk;
  input [15:0]s_axis_tdata;
  input last3_reg_1;
  input s_axis_tvalid;
  input s_axis_tlast;
  input bp_r;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire [15:0]bp;
  wire bp_r;
  wire bp_v;
  wire [16:0]hp_new;
  wire \hp_r[11]_i_3_n_0 ;
  wire \hp_r[11]_i_4_n_0 ;
  wire \hp_r[11]_i_5_n_0 ;
  wire \hp_r[11]_i_6_n_0 ;
  wire \hp_r[15]_i_10_n_0 ;
  wire \hp_r[15]_i_11_n_0 ;
  wire \hp_r[15]_i_12_n_0 ;
  wire \hp_r[15]_i_13_n_0 ;
  wire \hp_r[15]_i_14_n_0 ;
  wire \hp_r[15]_i_15_n_0 ;
  wire \hp_r[15]_i_17_n_0 ;
  wire \hp_r[15]_i_1_n_0 ;
  wire \hp_r[15]_i_5_n_0 ;
  wire \hp_r[15]_i_6_n_0 ;
  wire \hp_r[15]_i_7_n_0 ;
  wire \hp_r[15]_i_8_n_0 ;
  wire \hp_r[15]_i_9_n_0 ;
  wire \hp_r[3]_i_3_n_0 ;
  wire \hp_r[3]_i_4_n_0 ;
  wire \hp_r[3]_i_5_n_0 ;
  wire \hp_r[3]_i_6_n_0 ;
  wire \hp_r[7]_i_3_n_0 ;
  wire \hp_r[7]_i_4_n_0 ;
  wire \hp_r[7]_i_5_n_0 ;
  wire \hp_r[7]_i_6_n_0 ;
  wire \hp_r_reg[11]_i_2_n_0 ;
  wire \hp_r_reg[11]_i_2_n_1 ;
  wire \hp_r_reg[11]_i_2_n_2 ;
  wire \hp_r_reg[11]_i_2_n_3 ;
  wire \hp_r_reg[15]_i_16_n_2 ;
  wire \hp_r_reg[15]_i_2_n_0 ;
  wire \hp_r_reg[15]_i_2_n_1 ;
  wire \hp_r_reg[15]_i_2_n_2 ;
  wire \hp_r_reg[15]_i_2_n_3 ;
  wire \hp_r_reg[15]_i_3_n_3 ;
  wire \hp_r_reg[15]_i_4_n_3 ;
  wire \hp_r_reg[3]_i_2_n_0 ;
  wire \hp_r_reg[3]_i_2_n_1 ;
  wire \hp_r_reg[3]_i_2_n_2 ;
  wire \hp_r_reg[3]_i_2_n_3 ;
  wire \hp_r_reg[7]_i_2_n_0 ;
  wire \hp_r_reg[7]_i_2_n_1 ;
  wire \hp_r_reg[7]_i_2_n_2 ;
  wire \hp_r_reg[7]_i_2_n_3 ;
  wire [14:0]hp_sat;
  wire hp_sat1;
  wire hp_sat2;
  wire last1;
  wire last2;
  wire last3_reg_0;
  wire last3_reg_1;
  wire [16:0]lp_r;
  wire \lp_r[11]_i_2_n_0 ;
  wire \lp_r[11]_i_3_n_0 ;
  wire \lp_r[11]_i_4_n_0 ;
  wire \lp_r[11]_i_5_n_0 ;
  wire \lp_r[11]_i_6_n_0 ;
  wire \lp_r[11]_i_7_n_0 ;
  wire \lp_r[16]_i_2_n_0 ;
  wire \lp_r[16]_i_3_n_0 ;
  wire \lp_r[3]_i_2_n_0 ;
  wire \lp_r[3]_i_3_n_0 ;
  wire \lp_r[3]_i_4_n_0 ;
  wire \lp_r[3]_i_5_n_0 ;
  wire \lp_r[3]_i_6_n_0 ;
  wire \lp_r[3]_i_7_n_0 ;
  wire \lp_r[3]_i_8_n_0 ;
  wire \lp_r[3]_i_9_n_0 ;
  wire \lp_r[7]_i_2_n_0 ;
  wire \lp_r[7]_i_3_n_0 ;
  wire \lp_r[7]_i_4_n_0 ;
  wire \lp_r[7]_i_5_n_0 ;
  wire \lp_r[7]_i_6_n_0 ;
  wire \lp_r[7]_i_7_n_0 ;
  wire \lp_r[7]_i_8_n_0 ;
  wire \lp_r[7]_i_9_n_0 ;
  wire \lp_r_reg[11]_i_1_n_0 ;
  wire \lp_r_reg[11]_i_1_n_1 ;
  wire \lp_r_reg[11]_i_1_n_2 ;
  wire \lp_r_reg[11]_i_1_n_3 ;
  wire \lp_r_reg[16]_i_1_n_3 ;
  wire \lp_r_reg[3]_i_1_n_0 ;
  wire \lp_r_reg[3]_i_1_n_1 ;
  wire \lp_r_reg[3]_i_1_n_2 ;
  wire \lp_r_reg[3]_i_1_n_3 ;
  wire \lp_r_reg[7]_i_1_n_0 ;
  wire \lp_r_reg[7]_i_1_n_1 ;
  wire \lp_r_reg[7]_i_1_n_2 ;
  wire \lp_r_reg[7]_i_1_n_3 ;
  wire p_0_in;
  wire [20:0]s1_r;
  wire [15:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [0:0]sr1;
  wire \sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ;
  wire \sr1_reg[22][0]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][10]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][11]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][12]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][13]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][14]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][15]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][1]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][2]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][3]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][4]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][5]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][6]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][7]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][8]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire \sr1_reg[22][9]_inst_u_bp_sr1_reg_r_21_n_0 ;
  wire [15:0]\sr1_reg[23]_0 ;
  wire sr1_reg_gate__0_n_0;
  wire sr1_reg_gate__10_n_0;
  wire sr1_reg_gate__11_n_0;
  wire sr1_reg_gate__12_n_0;
  wire sr1_reg_gate__13_n_0;
  wire sr1_reg_gate__14_n_0;
  wire sr1_reg_gate__1_n_0;
  wire sr1_reg_gate__2_n_0;
  wire sr1_reg_gate__3_n_0;
  wire sr1_reg_gate__4_n_0;
  wire sr1_reg_gate__5_n_0;
  wire sr1_reg_gate__6_n_0;
  wire sr1_reg_gate__7_n_0;
  wire sr1_reg_gate__8_n_0;
  wire sr1_reg_gate__9_n_0;
  wire sr1_reg_gate_n_0;
  wire sr1_reg_r_0_n_0;
  wire sr1_reg_r_10_n_0;
  wire sr1_reg_r_11_n_0;
  wire sr1_reg_r_12_n_0;
  wire sr1_reg_r_13_n_0;
  wire sr1_reg_r_14_n_0;
  wire sr1_reg_r_15_n_0;
  wire sr1_reg_r_16_n_0;
  wire sr1_reg_r_17_n_0;
  wire sr1_reg_r_18_n_0;
  wire sr1_reg_r_19_n_0;
  wire sr1_reg_r_1_n_0;
  wire sr1_reg_r_20_n_0;
  wire sr1_reg_r_21_n_0;
  wire sr1_reg_r_2_n_0;
  wire sr1_reg_r_3_n_0;
  wire sr1_reg_r_4_n_0;
  wire sr1_reg_r_5_n_0;
  wire sr1_reg_r_6_n_0;
  wire sr1_reg_r_7_n_0;
  wire sr1_reg_r_8_n_0;
  wire sr1_reg_r_9_n_0;
  wire sr1_reg_r_n_0;
  wire [0:0]sr2;
  wire \sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ;
  wire \sr2_reg[22][0]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][10]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][11]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][12]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][13]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][14]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][15]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][16]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][17]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][18]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][19]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][1]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][20]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][2]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][3]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][4]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][5]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][6]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][7]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][8]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire \sr2_reg[22][9]_inst_u_bp_sr2_reg_r_43_n_0 ;
  wire [20:0]\sr2_reg[23]_1 ;
  wire sr2_reg_gate__0_n_0;
  wire sr2_reg_gate__10_n_0;
  wire sr2_reg_gate__11_n_0;
  wire sr2_reg_gate__12_n_0;
  wire sr2_reg_gate__13_n_0;
  wire sr2_reg_gate__14_n_0;
  wire sr2_reg_gate__15_n_0;
  wire sr2_reg_gate__16_n_0;
  wire sr2_reg_gate__17_n_0;
  wire sr2_reg_gate__18_n_0;
  wire sr2_reg_gate__19_n_0;
  wire sr2_reg_gate__1_n_0;
  wire sr2_reg_gate__2_n_0;
  wire sr2_reg_gate__3_n_0;
  wire sr2_reg_gate__4_n_0;
  wire sr2_reg_gate__5_n_0;
  wire sr2_reg_gate__6_n_0;
  wire sr2_reg_gate__7_n_0;
  wire sr2_reg_gate__8_n_0;
  wire sr2_reg_gate__9_n_0;
  wire sr2_reg_gate_n_0;
  wire sr2_reg_r_22_n_0;
  wire sr2_reg_r_23_n_0;
  wire sr2_reg_r_24_n_0;
  wire sr2_reg_r_25_n_0;
  wire sr2_reg_r_26_n_0;
  wire sr2_reg_r_27_n_0;
  wire sr2_reg_r_28_n_0;
  wire sr2_reg_r_29_n_0;
  wire sr2_reg_r_30_n_0;
  wire sr2_reg_r_31_n_0;
  wire sr2_reg_r_32_n_0;
  wire sr2_reg_r_33_n_0;
  wire sr2_reg_r_34_n_0;
  wire sr2_reg_r_35_n_0;
  wire sr2_reg_r_36_n_0;
  wire sr2_reg_r_37_n_0;
  wire sr2_reg_r_38_n_0;
  wire sr2_reg_r_39_n_0;
  wire sr2_reg_r_40_n_0;
  wire sr2_reg_r_41_n_0;
  wire sr2_reg_r_42_n_0;
  wire sr2_reg_r_43_n_0;
  wire sr2_reg_r_n_0;
  wire [0:0]sr3;
  wire \sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[30][0]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][10]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][11]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][12]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][13]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][14]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][15]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][16]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][1]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][2]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][3]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][4]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][5]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][6]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][7]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][8]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[30][9]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire [16:0]\sr3_reg[31]_2 ;
  wire \sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ;
  wire \sr3_reg[62][0]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][10]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][11]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][12]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][13]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][14]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][15]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][16]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][1]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][2]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][3]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][4]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][5]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][6]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][7]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][8]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire \sr3_reg[62][9]_inst_u_bp_sr3_reg_r_73_n_0 ;
  wire [16:0]\sr3_reg[63]_3 ;
  wire sr3_reg_gate__0_n_0;
  wire sr3_reg_gate__10_n_0;
  wire sr3_reg_gate__11_n_0;
  wire sr3_reg_gate__12_n_0;
  wire sr3_reg_gate__13_n_0;
  wire sr3_reg_gate__14_n_0;
  wire sr3_reg_gate__15_n_0;
  wire sr3_reg_gate__16_n_0;
  wire sr3_reg_gate__17_n_0;
  wire sr3_reg_gate__18_n_0;
  wire sr3_reg_gate__19_n_0;
  wire sr3_reg_gate__1_n_0;
  wire sr3_reg_gate__20_n_0;
  wire sr3_reg_gate__21_n_0;
  wire sr3_reg_gate__22_n_0;
  wire sr3_reg_gate__23_n_0;
  wire sr3_reg_gate__24_n_0;
  wire sr3_reg_gate__25_n_0;
  wire sr3_reg_gate__26_n_0;
  wire sr3_reg_gate__27_n_0;
  wire sr3_reg_gate__28_n_0;
  wire sr3_reg_gate__29_n_0;
  wire sr3_reg_gate__2_n_0;
  wire sr3_reg_gate__30_n_0;
  wire sr3_reg_gate__31_n_0;
  wire sr3_reg_gate__32_n_0;
  wire sr3_reg_gate__3_n_0;
  wire sr3_reg_gate__4_n_0;
  wire sr3_reg_gate__5_n_0;
  wire sr3_reg_gate__6_n_0;
  wire sr3_reg_gate__7_n_0;
  wire sr3_reg_gate__8_n_0;
  wire sr3_reg_gate__9_n_0;
  wire sr3_reg_gate_n_0;
  wire sr3_reg_r_44_n_0;
  wire sr3_reg_r_45_n_0;
  wire sr3_reg_r_46_n_0;
  wire sr3_reg_r_47_n_0;
  wire sr3_reg_r_48_n_0;
  wire sr3_reg_r_49_n_0;
  wire sr3_reg_r_50_n_0;
  wire sr3_reg_r_51_n_0;
  wire sr3_reg_r_52_n_0;
  wire sr3_reg_r_53_n_0;
  wire sr3_reg_r_54_n_0;
  wire sr3_reg_r_55_n_0;
  wire sr3_reg_r_56_n_0;
  wire sr3_reg_r_57_n_0;
  wire sr3_reg_r_58_n_0;
  wire sr3_reg_r_59_n_0;
  wire sr3_reg_r_60_n_0;
  wire sr3_reg_r_61_n_0;
  wire sr3_reg_r_62_n_0;
  wire sr3_reg_r_63_n_0;
  wire sr3_reg_r_64_n_0;
  wire sr3_reg_r_65_n_0;
  wire sr3_reg_r_66_n_0;
  wire sr3_reg_r_67_n_0;
  wire sr3_reg_r_68_n_0;
  wire sr3_reg_r_69_n_0;
  wire sr3_reg_r_70_n_0;
  wire sr3_reg_r_71_n_0;
  wire sr3_reg_r_72_n_0;
  wire sr3_reg_r_73_n_0;
  wire sr3_reg_r_n_0;
  wire \sum1[11]_i_2_n_0 ;
  wire \sum1[11]_i_3_n_0 ;
  wire \sum1[11]_i_4_n_0 ;
  wire \sum1[11]_i_5_n_0 ;
  wire \sum1[11]_i_6_n_0 ;
  wire \sum1[11]_i_7_n_0 ;
  wire \sum1[11]_i_8_n_0 ;
  wire \sum1[11]_i_9_n_0 ;
  wire \sum1[15]_i_2_n_0 ;
  wire \sum1[15]_i_3_n_0 ;
  wire \sum1[15]_i_4_n_0 ;
  wire \sum1[15]_i_5_n_0 ;
  wire \sum1[15]_i_6_n_0 ;
  wire \sum1[15]_i_7_n_0 ;
  wire \sum1[15]_i_8_n_0 ;
  wire \sum1[15]_i_9_n_0 ;
  wire \sum1[19]_i_2_n_0 ;
  wire \sum1[19]_i_3_n_0 ;
  wire \sum1[19]_i_4_n_0 ;
  wire \sum1[19]_i_5_n_0 ;
  wire \sum1[19]_i_6_n_0 ;
  wire \sum1[20]_i_3_n_0 ;
  wire \sum1[3]_i_2_n_0 ;
  wire \sum1[3]_i_3_n_0 ;
  wire \sum1[3]_i_4_n_0 ;
  wire \sum1[3]_i_5_n_0 ;
  wire \sum1[3]_i_6_n_0 ;
  wire \sum1[3]_i_7_n_0 ;
  wire \sum1[3]_i_8_n_0 ;
  wire \sum1[3]_i_9_n_0 ;
  wire \sum1[7]_i_2_n_0 ;
  wire \sum1[7]_i_3_n_0 ;
  wire \sum1[7]_i_4_n_0 ;
  wire \sum1[7]_i_5_n_0 ;
  wire \sum1[7]_i_6_n_0 ;
  wire \sum1[7]_i_7_n_0 ;
  wire \sum1[7]_i_8_n_0 ;
  wire \sum1[7]_i_9_n_0 ;
  wire \sum1_reg[11]_i_1_n_0 ;
  wire \sum1_reg[11]_i_1_n_1 ;
  wire \sum1_reg[11]_i_1_n_2 ;
  wire \sum1_reg[11]_i_1_n_3 ;
  wire \sum1_reg[11]_i_1_n_4 ;
  wire \sum1_reg[11]_i_1_n_5 ;
  wire \sum1_reg[11]_i_1_n_6 ;
  wire \sum1_reg[11]_i_1_n_7 ;
  wire \sum1_reg[15]_i_1_n_0 ;
  wire \sum1_reg[15]_i_1_n_1 ;
  wire \sum1_reg[15]_i_1_n_2 ;
  wire \sum1_reg[15]_i_1_n_3 ;
  wire \sum1_reg[15]_i_1_n_4 ;
  wire \sum1_reg[15]_i_1_n_5 ;
  wire \sum1_reg[15]_i_1_n_6 ;
  wire \sum1_reg[15]_i_1_n_7 ;
  wire \sum1_reg[19]_i_1_n_0 ;
  wire \sum1_reg[19]_i_1_n_1 ;
  wire \sum1_reg[19]_i_1_n_2 ;
  wire \sum1_reg[19]_i_1_n_3 ;
  wire \sum1_reg[19]_i_1_n_4 ;
  wire \sum1_reg[19]_i_1_n_5 ;
  wire \sum1_reg[19]_i_1_n_6 ;
  wire \sum1_reg[19]_i_1_n_7 ;
  wire \sum1_reg[20]_i_2_n_7 ;
  wire \sum1_reg[3]_i_1_n_0 ;
  wire \sum1_reg[3]_i_1_n_1 ;
  wire \sum1_reg[3]_i_1_n_2 ;
  wire \sum1_reg[3]_i_1_n_3 ;
  wire \sum1_reg[3]_i_1_n_4 ;
  wire \sum1_reg[3]_i_1_n_5 ;
  wire \sum1_reg[3]_i_1_n_6 ;
  wire \sum1_reg[3]_i_1_n_7 ;
  wire \sum1_reg[7]_i_1_n_0 ;
  wire \sum1_reg[7]_i_1_n_1 ;
  wire \sum1_reg[7]_i_1_n_2 ;
  wire \sum1_reg[7]_i_1_n_3 ;
  wire \sum1_reg[7]_i_1_n_4 ;
  wire \sum1_reg[7]_i_1_n_5 ;
  wire \sum1_reg[7]_i_1_n_6 ;
  wire \sum1_reg[7]_i_1_n_7 ;
  wire [8:0]sum2;
  wire \sum2[3]_i_2_n_0 ;
  wire \sum2[3]_i_3_n_0 ;
  wire \sum2[3]_i_4_n_0 ;
  wire \sum2[3]_i_5_n_0 ;
  wire \sum2[3]_i_6_n_0 ;
  wire \sum2[3]_i_7_n_0 ;
  wire \sum2[3]_i_8_n_0 ;
  wire \sum2[7]_i_2_n_0 ;
  wire \sum2[7]_i_3_n_0 ;
  wire \sum2[7]_i_4_n_0 ;
  wire \sum2[7]_i_5_n_0 ;
  wire \sum2[7]_i_6_n_0 ;
  wire \sum2[7]_i_7_n_0 ;
  wire \sum2[7]_i_8_n_0 ;
  wire \sum2[7]_i_9_n_0 ;
  wire \sum2[8]_i_10_n_0 ;
  wire \sum2[8]_i_3_n_0 ;
  wire \sum2[8]_i_4_n_0 ;
  wire \sum2[8]_i_5_n_0 ;
  wire \sum2[8]_i_6_n_0 ;
  wire \sum2[8]_i_7_n_0 ;
  wire \sum2[8]_i_8_n_0 ;
  wire \sum2[8]_i_9_n_0 ;
  wire \sum2_reg[3]_i_1_n_0 ;
  wire \sum2_reg[3]_i_1_n_1 ;
  wire \sum2_reg[3]_i_1_n_2 ;
  wire \sum2_reg[3]_i_1_n_3 ;
  wire \sum2_reg[3]_i_1_n_4 ;
  wire \sum2_reg[3]_i_1_n_5 ;
  wire \sum2_reg[3]_i_1_n_6 ;
  wire \sum2_reg[3]_i_1_n_7 ;
  wire \sum2_reg[7]_i_1_n_0 ;
  wire \sum2_reg[7]_i_1_n_1 ;
  wire \sum2_reg[7]_i_1_n_2 ;
  wire \sum2_reg[7]_i_1_n_3 ;
  wire \sum2_reg[7]_i_1_n_4 ;
  wire \sum2_reg[7]_i_1_n_5 ;
  wire \sum2_reg[7]_i_1_n_6 ;
  wire \sum2_reg[7]_i_1_n_7 ;
  wire \sum2_reg[8]_i_2_n_0 ;
  wire \sum2_reg[8]_i_2_n_1 ;
  wire \sum2_reg[8]_i_2_n_2 ;
  wire \sum2_reg[8]_i_2_n_3 ;
  wire \sum2_reg[8]_i_2_n_7 ;
  wire [16:0]sum2_shift;
  wire [22:0]sum3;
  wire \sum3[11]_i_2_n_0 ;
  wire \sum3[11]_i_3_n_0 ;
  wire \sum3[11]_i_4_n_0 ;
  wire \sum3[11]_i_5_n_0 ;
  wire \sum3[11]_i_6_n_0 ;
  wire \sum3[11]_i_7_n_0 ;
  wire \sum3[11]_i_8_n_0 ;
  wire \sum3[11]_i_9_n_0 ;
  wire \sum3[15]_i_2_n_0 ;
  wire \sum3[15]_i_3_n_0 ;
  wire \sum3[15]_i_4_n_0 ;
  wire \sum3[15]_i_5_n_0 ;
  wire \sum3[15]_i_6_n_0 ;
  wire \sum3[15]_i_7_n_0 ;
  wire \sum3[15]_i_8_n_0 ;
  wire \sum3[15]_i_9_n_0 ;
  wire \sum3[19]_i_2_n_0 ;
  wire \sum3[19]_i_3_n_0 ;
  wire \sum3[19]_i_4_n_0 ;
  wire \sum3[19]_i_5_n_0 ;
  wire \sum3[19]_i_6_n_0 ;
  wire \sum3[19]_i_7_n_0 ;
  wire \sum3[22]_i_3_n_0 ;
  wire \sum3[22]_i_4_n_0 ;
  wire \sum3[22]_i_5_n_0 ;
  wire \sum3[3]_i_2_n_0 ;
  wire \sum3[3]_i_3_n_0 ;
  wire \sum3[3]_i_4_n_0 ;
  wire \sum3[3]_i_5_n_0 ;
  wire \sum3[3]_i_6_n_0 ;
  wire \sum3[3]_i_7_n_0 ;
  wire \sum3[3]_i_8_n_0 ;
  wire \sum3[7]_i_2_n_0 ;
  wire \sum3[7]_i_3_n_0 ;
  wire \sum3[7]_i_4_n_0 ;
  wire \sum3[7]_i_5_n_0 ;
  wire \sum3[7]_i_6_n_0 ;
  wire \sum3[7]_i_7_n_0 ;
  wire \sum3[7]_i_8_n_0 ;
  wire \sum3[7]_i_9_n_0 ;
  wire [22:0]sum3_new;
  wire \sum3_reg[11]_i_1_n_0 ;
  wire \sum3_reg[11]_i_1_n_1 ;
  wire \sum3_reg[11]_i_1_n_2 ;
  wire \sum3_reg[11]_i_1_n_3 ;
  wire \sum3_reg[15]_i_1_n_0 ;
  wire \sum3_reg[15]_i_1_n_1 ;
  wire \sum3_reg[15]_i_1_n_2 ;
  wire \sum3_reg[15]_i_1_n_3 ;
  wire \sum3_reg[19]_i_1_n_0 ;
  wire \sum3_reg[19]_i_1_n_1 ;
  wire \sum3_reg[19]_i_1_n_2 ;
  wire \sum3_reg[19]_i_1_n_3 ;
  wire \sum3_reg[22]_i_2_n_2 ;
  wire \sum3_reg[22]_i_2_n_3 ;
  wire \sum3_reg[3]_i_1_n_0 ;
  wire \sum3_reg[3]_i_1_n_1 ;
  wire \sum3_reg[3]_i_1_n_2 ;
  wire \sum3_reg[3]_i_1_n_3 ;
  wire \sum3_reg[7]_i_1_n_0 ;
  wire \sum3_reg[7]_i_1_n_1 ;
  wire \sum3_reg[7]_i_1_n_2 ;
  wire \sum3_reg[7]_i_1_n_3 ;
  wire v1;
  wire v2;
  wire [3:0]\NLW_hp_r_reg[15]_i_16_CO_UNCONNECTED ;
  wire [3:1]\NLW_hp_r_reg[15]_i_16_O_UNCONNECTED ;
  wire [3:2]\NLW_hp_r_reg[15]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_hp_r_reg[15]_i_3_O_UNCONNECTED ;
  wire [3:2]\NLW_hp_r_reg[15]_i_4_CO_UNCONNECTED ;
  wire [3:0]\NLW_hp_r_reg[15]_i_4_O_UNCONNECTED ;
  wire [3:1]\NLW_lp_r_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_lp_r_reg[16]_i_1_O_UNCONNECTED ;
  wire \NLW_sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire \NLW_sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ;
  wire [3:0]\NLW_sum1_reg[20]_i_2_CO_UNCONNECTED ;
  wire [3:1]\NLW_sum1_reg[20]_i_2_O_UNCONNECTED ;
  wire [3:2]\NLW_sum3_reg[22]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_sum3_reg[22]_i_2_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[0]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[0]),
        .O(hp_sat[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[10]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[10]),
        .O(hp_sat[10]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[11]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[11]),
        .O(hp_sat[11]));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[11]_i_3 
       (.I0(\sr3_reg[31]_2 [11]),
        .I1(sum3_new[17]),
        .O(\hp_r[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[11]_i_4 
       (.I0(\sr3_reg[31]_2 [10]),
        .I1(sum3_new[16]),
        .O(\hp_r[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[11]_i_5 
       (.I0(\sr3_reg[31]_2 [9]),
        .I1(sum3_new[15]),
        .O(\hp_r[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[11]_i_6 
       (.I0(\sr3_reg[31]_2 [8]),
        .I1(sum3_new[14]),
        .O(\hp_r[11]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[12]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[12]),
        .O(hp_sat[12]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[13]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[13]),
        .O(hp_sat[13]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[14]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[14]),
        .O(hp_sat[14]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \hp_r[15]_i_1 
       (.I0(hp_new[15]),
        .I1(hp_sat2),
        .I2(hp_sat1),
        .O(\hp_r[15]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \hp_r[15]_i_10 
       (.I0(hp_new[15]),
        .O(\hp_r[15]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \hp_r[15]_i_11 
       (.I0(hp_new[16]),
        .I1(\hp_r_reg[15]_i_16_n_2 ),
        .O(\hp_r[15]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \hp_r[15]_i_12 
       (.I0(hp_new[15]),
        .I1(hp_new[14]),
        .O(\hp_r[15]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \hp_r[15]_i_13 
       (.I0(hp_new[16]),
        .I1(\hp_r_reg[15]_i_16_n_2 ),
        .O(\hp_r[15]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \hp_r[15]_i_14 
       (.I0(\hp_r_reg[15]_i_16_n_2 ),
        .I1(hp_new[16]),
        .O(\hp_r[15]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \hp_r[15]_i_15 
       (.I0(hp_new[14]),
        .I1(hp_new[15]),
        .O(\hp_r[15]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[15]_i_17 
       (.I0(\sr3_reg[31]_2 [16]),
        .I1(sum3_new[22]),
        .O(\hp_r[15]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[15]_i_5 
       (.I0(\sr3_reg[31]_2 [15]),
        .I1(sum3_new[21]),
        .O(\hp_r[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[15]_i_6 
       (.I0(\sr3_reg[31]_2 [14]),
        .I1(sum3_new[20]),
        .O(\hp_r[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[15]_i_7 
       (.I0(\sr3_reg[31]_2 [13]),
        .I1(sum3_new[19]),
        .O(\hp_r[15]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[15]_i_8 
       (.I0(\sr3_reg[31]_2 [12]),
        .I1(sum3_new[18]),
        .O(\hp_r[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \hp_r[15]_i_9 
       (.I0(hp_new[16]),
        .I1(\hp_r_reg[15]_i_16_n_2 ),
        .O(\hp_r[15]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[1]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[1]),
        .O(hp_sat[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[2]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[2]),
        .O(hp_sat[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[3]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[3]),
        .O(hp_sat[3]));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[3]_i_3 
       (.I0(\sr3_reg[31]_2 [3]),
        .I1(sum3_new[9]),
        .O(\hp_r[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[3]_i_4 
       (.I0(\sr3_reg[31]_2 [2]),
        .I1(sum3_new[8]),
        .O(\hp_r[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[3]_i_5 
       (.I0(\sr3_reg[31]_2 [1]),
        .I1(sum3_new[7]),
        .O(\hp_r[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[3]_i_6 
       (.I0(\sr3_reg[31]_2 [0]),
        .I1(sum3_new[6]),
        .O(\hp_r[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[4]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[4]),
        .O(hp_sat[4]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[5]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[5]),
        .O(hp_sat[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[6]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[6]),
        .O(hp_sat[6]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[7]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[7]),
        .O(hp_sat[7]));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[7]_i_3 
       (.I0(\sr3_reg[31]_2 [7]),
        .I1(sum3_new[13]),
        .O(\hp_r[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[7]_i_4 
       (.I0(\sr3_reg[31]_2 [6]),
        .I1(sum3_new[12]),
        .O(\hp_r[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[7]_i_5 
       (.I0(\sr3_reg[31]_2 [5]),
        .I1(sum3_new[11]),
        .O(\hp_r[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \hp_r[7]_i_6 
       (.I0(\sr3_reg[31]_2 [4]),
        .I1(sum3_new[10]),
        .O(\hp_r[7]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[8]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[8]),
        .O(hp_sat[8]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \hp_r[9]_i_1 
       (.I0(hp_sat1),
        .I1(hp_sat2),
        .I2(hp_new[9]),
        .O(hp_sat[9]));
  FDRE \hp_r_reg[0] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[0]),
        .Q(bp[0]),
        .R(p_0_in));
  FDRE \hp_r_reg[10] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[10]),
        .Q(bp[10]),
        .R(p_0_in));
  FDRE \hp_r_reg[11] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[11]),
        .Q(bp[11]),
        .R(p_0_in));
  CARRY4 \hp_r_reg[11]_i_2 
       (.CI(\hp_r_reg[7]_i_2_n_0 ),
        .CO({\hp_r_reg[11]_i_2_n_0 ,\hp_r_reg[11]_i_2_n_1 ,\hp_r_reg[11]_i_2_n_2 ,\hp_r_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sr3_reg[31]_2 [11:8]),
        .O(hp_new[11:8]),
        .S({\hp_r[11]_i_3_n_0 ,\hp_r[11]_i_4_n_0 ,\hp_r[11]_i_5_n_0 ,\hp_r[11]_i_6_n_0 }));
  FDRE \hp_r_reg[12] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[12]),
        .Q(bp[12]),
        .R(p_0_in));
  FDRE \hp_r_reg[13] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[13]),
        .Q(bp[13]),
        .R(p_0_in));
  FDRE \hp_r_reg[14] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[14]),
        .Q(bp[14]),
        .R(p_0_in));
  FDRE \hp_r_reg[15] 
       (.C(aclk),
        .CE(sr3),
        .D(\hp_r[15]_i_1_n_0 ),
        .Q(bp[15]),
        .R(p_0_in));
  CARRY4 \hp_r_reg[15]_i_16 
       (.CI(\hp_r_reg[15]_i_2_n_0 ),
        .CO({\NLW_hp_r_reg[15]_i_16_CO_UNCONNECTED [3:2],\hp_r_reg[15]_i_16_n_2 ,\NLW_hp_r_reg[15]_i_16_CO_UNCONNECTED [0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,sum3_new[22]}),
        .O({\NLW_hp_r_reg[15]_i_16_O_UNCONNECTED [3:1],hp_new[16]}),
        .S({1'b0,1'b0,1'b1,\hp_r[15]_i_17_n_0 }));
  CARRY4 \hp_r_reg[15]_i_2 
       (.CI(\hp_r_reg[11]_i_2_n_0 ),
        .CO({\hp_r_reg[15]_i_2_n_0 ,\hp_r_reg[15]_i_2_n_1 ,\hp_r_reg[15]_i_2_n_2 ,\hp_r_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sr3_reg[31]_2 [15:12]),
        .O(hp_new[15:12]),
        .S({\hp_r[15]_i_5_n_0 ,\hp_r[15]_i_6_n_0 ,\hp_r[15]_i_7_n_0 ,\hp_r[15]_i_8_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \hp_r_reg[15]_i_3 
       (.CI(1'b0),
        .CO({\NLW_hp_r_reg[15]_i_3_CO_UNCONNECTED [3:2],hp_sat2,\hp_r_reg[15]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\hp_r[15]_i_9_n_0 ,\hp_r[15]_i_10_n_0 }),
        .O(\NLW_hp_r_reg[15]_i_3_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,\hp_r[15]_i_11_n_0 ,\hp_r[15]_i_12_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \hp_r_reg[15]_i_4 
       (.CI(1'b0),
        .CO({\NLW_hp_r_reg[15]_i_4_CO_UNCONNECTED [3:2],hp_sat1,\hp_r_reg[15]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\hp_r[15]_i_13_n_0 ,hp_new[15]}),
        .O(\NLW_hp_r_reg[15]_i_4_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,\hp_r[15]_i_14_n_0 ,\hp_r[15]_i_15_n_0 }));
  FDRE \hp_r_reg[1] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[1]),
        .Q(bp[1]),
        .R(p_0_in));
  FDRE \hp_r_reg[2] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[2]),
        .Q(bp[2]),
        .R(p_0_in));
  FDRE \hp_r_reg[3] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[3]),
        .Q(bp[3]),
        .R(p_0_in));
  CARRY4 \hp_r_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\hp_r_reg[3]_i_2_n_0 ,\hp_r_reg[3]_i_2_n_1 ,\hp_r_reg[3]_i_2_n_2 ,\hp_r_reg[3]_i_2_n_3 }),
        .CYINIT(1'b1),
        .DI(\sr3_reg[31]_2 [3:0]),
        .O(hp_new[3:0]),
        .S({\hp_r[3]_i_3_n_0 ,\hp_r[3]_i_4_n_0 ,\hp_r[3]_i_5_n_0 ,\hp_r[3]_i_6_n_0 }));
  FDRE \hp_r_reg[4] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[4]),
        .Q(bp[4]),
        .R(p_0_in));
  FDRE \hp_r_reg[5] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[5]),
        .Q(bp[5]),
        .R(p_0_in));
  FDRE \hp_r_reg[6] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[6]),
        .Q(bp[6]),
        .R(p_0_in));
  FDRE \hp_r_reg[7] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[7]),
        .Q(bp[7]),
        .R(p_0_in));
  CARRY4 \hp_r_reg[7]_i_2 
       (.CI(\hp_r_reg[3]_i_2_n_0 ),
        .CO({\hp_r_reg[7]_i_2_n_0 ,\hp_r_reg[7]_i_2_n_1 ,\hp_r_reg[7]_i_2_n_2 ,\hp_r_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sr3_reg[31]_2 [7:4]),
        .O(hp_new[7:4]),
        .S({\hp_r[7]_i_3_n_0 ,\hp_r[7]_i_4_n_0 ,\hp_r[7]_i_5_n_0 ,\hp_r[7]_i_6_n_0 }));
  FDRE \hp_r_reg[8] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[8]),
        .Q(bp[8]),
        .R(p_0_in));
  FDRE \hp_r_reg[9] 
       (.C(aclk),
        .CE(sr3),
        .D(hp_sat[9]),
        .Q(bp[9]),
        .R(p_0_in));
  FDRE last1_reg
       (.C(aclk),
        .CE(last3_reg_1),
        .D(s_axis_tlast),
        .Q(last1),
        .R(p_0_in));
  FDRE last2_reg
       (.C(aclk),
        .CE(last3_reg_1),
        .D(last1),
        .Q(last2),
        .R(p_0_in));
  FDRE last3_reg
       (.C(aclk),
        .CE(last3_reg_1),
        .D(last2),
        .Q(last3_reg_0),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[11]_i_2 
       (.I0(s1_r[20]),
        .I1(\sr2_reg[23]_1 [20]),
        .I2(lp_r[11]),
        .O(\lp_r[11]_i_2_n_0 ));
  (* HLUTNM = "lutpair32" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[11]_i_3 
       (.I0(\sr2_reg[23]_1 [19]),
        .I1(s1_r[19]),
        .I2(lp_r[10]),
        .O(\lp_r[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \lp_r[11]_i_4 
       (.I0(lp_r[13]),
        .I1(lp_r[14]),
        .O(\lp_r[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \lp_r[11]_i_5 
       (.I0(lp_r[12]),
        .I1(lp_r[13]),
        .O(\lp_r[11]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8E71)) 
    \lp_r[11]_i_6 
       (.I0(lp_r[11]),
        .I1(\sr2_reg[23]_1 [20]),
        .I2(s1_r[20]),
        .I3(lp_r[12]),
        .O(\lp_r[11]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[11]_i_7 
       (.I0(\lp_r[11]_i_3_n_0 ),
        .I1(\sr2_reg[23]_1 [20]),
        .I2(s1_r[20]),
        .I3(lp_r[11]),
        .O(\lp_r[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \lp_r[16]_i_2 
       (.I0(lp_r[15]),
        .I1(lp_r[16]),
        .O(\lp_r[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \lp_r[16]_i_3 
       (.I0(lp_r[14]),
        .I1(lp_r[15]),
        .O(\lp_r[16]_i_3_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[3]_i_2 
       (.I0(\sr2_reg[23]_1 [14]),
        .I1(s1_r[14]),
        .I2(lp_r[5]),
        .O(\lp_r[3]_i_2_n_0 ));
  (* HLUTNM = "lutpair26" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[3]_i_3 
       (.I0(\sr2_reg[23]_1 [13]),
        .I1(s1_r[13]),
        .I2(lp_r[4]),
        .O(\lp_r[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair25" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[3]_i_4 
       (.I0(\sr2_reg[23]_1 [12]),
        .I1(s1_r[12]),
        .I2(lp_r[3]),
        .O(\lp_r[3]_i_4_n_0 ));
  (* HLUTNM = "lutpair24" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[3]_i_5 
       (.I0(\sr2_reg[23]_1 [11]),
        .I1(s1_r[11]),
        .I2(lp_r[2]),
        .O(\lp_r[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[3]_i_6 
       (.I0(\sr2_reg[23]_1 [15]),
        .I1(s1_r[15]),
        .I2(lp_r[6]),
        .I3(\lp_r[3]_i_2_n_0 ),
        .O(\lp_r[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[3]_i_7 
       (.I0(\sr2_reg[23]_1 [14]),
        .I1(s1_r[14]),
        .I2(lp_r[5]),
        .I3(\lp_r[3]_i_3_n_0 ),
        .O(\lp_r[3]_i_7_n_0 ));
  (* HLUTNM = "lutpair26" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[3]_i_8 
       (.I0(\sr2_reg[23]_1 [13]),
        .I1(s1_r[13]),
        .I2(lp_r[4]),
        .I3(\lp_r[3]_i_4_n_0 ),
        .O(\lp_r[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair25" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[3]_i_9 
       (.I0(\sr2_reg[23]_1 [12]),
        .I1(s1_r[12]),
        .I2(lp_r[3]),
        .I3(\lp_r[3]_i_5_n_0 ),
        .O(\lp_r[3]_i_9_n_0 ));
  (* HLUTNM = "lutpair31" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[7]_i_2 
       (.I0(\sr2_reg[23]_1 [18]),
        .I1(s1_r[18]),
        .I2(lp_r[9]),
        .O(\lp_r[7]_i_2_n_0 ));
  (* HLUTNM = "lutpair30" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[7]_i_3 
       (.I0(\sr2_reg[23]_1 [17]),
        .I1(s1_r[17]),
        .I2(lp_r[8]),
        .O(\lp_r[7]_i_3_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[7]_i_4 
       (.I0(\sr2_reg[23]_1 [16]),
        .I1(s1_r[16]),
        .I2(lp_r[7]),
        .O(\lp_r[7]_i_4_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \lp_r[7]_i_5 
       (.I0(\sr2_reg[23]_1 [15]),
        .I1(s1_r[15]),
        .I2(lp_r[6]),
        .O(\lp_r[7]_i_5_n_0 ));
  (* HLUTNM = "lutpair32" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[7]_i_6 
       (.I0(\sr2_reg[23]_1 [19]),
        .I1(s1_r[19]),
        .I2(lp_r[10]),
        .I3(\lp_r[7]_i_2_n_0 ),
        .O(\lp_r[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair31" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[7]_i_7 
       (.I0(\sr2_reg[23]_1 [18]),
        .I1(s1_r[18]),
        .I2(lp_r[9]),
        .I3(\lp_r[7]_i_3_n_0 ),
        .O(\lp_r[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair30" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[7]_i_8 
       (.I0(\sr2_reg[23]_1 [17]),
        .I1(s1_r[17]),
        .I2(lp_r[8]),
        .I3(\lp_r[7]_i_4_n_0 ),
        .O(\lp_r[7]_i_8_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \lp_r[7]_i_9 
       (.I0(\sr2_reg[23]_1 [16]),
        .I1(s1_r[16]),
        .I2(lp_r[7]),
        .I3(\lp_r[7]_i_5_n_0 ),
        .O(\lp_r[7]_i_9_n_0 ));
  FDRE \lp_r_reg[0] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[0]),
        .Q(lp_r[0]),
        .R(p_0_in));
  FDRE \lp_r_reg[10] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[10]),
        .Q(lp_r[10]),
        .R(p_0_in));
  FDRE \lp_r_reg[11] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[11]),
        .Q(lp_r[11]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \lp_r_reg[11]_i_1 
       (.CI(\lp_r_reg[7]_i_1_n_0 ),
        .CO({\lp_r_reg[11]_i_1_n_0 ,\lp_r_reg[11]_i_1_n_1 ,\lp_r_reg[11]_i_1_n_2 ,\lp_r_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({lp_r[13:12],\lp_r[11]_i_2_n_0 ,\lp_r[11]_i_3_n_0 }),
        .O(sum2_shift[14:11]),
        .S({\lp_r[11]_i_4_n_0 ,\lp_r[11]_i_5_n_0 ,\lp_r[11]_i_6_n_0 ,\lp_r[11]_i_7_n_0 }));
  FDRE \lp_r_reg[12] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[12]),
        .Q(lp_r[12]),
        .R(p_0_in));
  FDRE \lp_r_reg[13] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[13]),
        .Q(lp_r[13]),
        .R(p_0_in));
  FDRE \lp_r_reg[14] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[14]),
        .Q(lp_r[14]),
        .R(p_0_in));
  FDRE \lp_r_reg[15] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[15]),
        .Q(lp_r[15]),
        .R(p_0_in));
  FDRE \lp_r_reg[16] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[16]),
        .Q(lp_r[16]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \lp_r_reg[16]_i_1 
       (.CI(\lp_r_reg[11]_i_1_n_0 ),
        .CO({\NLW_lp_r_reg[16]_i_1_CO_UNCONNECTED [3:1],\lp_r_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,lp_r[14]}),
        .O({\NLW_lp_r_reg[16]_i_1_O_UNCONNECTED [3:2],sum2_shift[16:15]}),
        .S({1'b0,1'b0,\lp_r[16]_i_2_n_0 ,\lp_r[16]_i_3_n_0 }));
  FDRE \lp_r_reg[1] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[1]),
        .Q(lp_r[1]),
        .R(p_0_in));
  FDRE \lp_r_reg[2] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[2]),
        .Q(lp_r[2]),
        .R(p_0_in));
  FDRE \lp_r_reg[3] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[3]),
        .Q(lp_r[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \lp_r_reg[3]_i_1 
       (.CI(\sum2_reg[8]_i_2_n_0 ),
        .CO({\lp_r_reg[3]_i_1_n_0 ,\lp_r_reg[3]_i_1_n_1 ,\lp_r_reg[3]_i_1_n_2 ,\lp_r_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\lp_r[3]_i_2_n_0 ,\lp_r[3]_i_3_n_0 ,\lp_r[3]_i_4_n_0 ,\lp_r[3]_i_5_n_0 }),
        .O(sum2_shift[6:3]),
        .S({\lp_r[3]_i_6_n_0 ,\lp_r[3]_i_7_n_0 ,\lp_r[3]_i_8_n_0 ,\lp_r[3]_i_9_n_0 }));
  FDRE \lp_r_reg[4] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[4]),
        .Q(lp_r[4]),
        .R(p_0_in));
  FDRE \lp_r_reg[5] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[5]),
        .Q(lp_r[5]),
        .R(p_0_in));
  FDRE \lp_r_reg[6] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[6]),
        .Q(lp_r[6]),
        .R(p_0_in));
  FDRE \lp_r_reg[7] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[7]),
        .Q(lp_r[7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \lp_r_reg[7]_i_1 
       (.CI(\lp_r_reg[3]_i_1_n_0 ),
        .CO({\lp_r_reg[7]_i_1_n_0 ,\lp_r_reg[7]_i_1_n_1 ,\lp_r_reg[7]_i_1_n_2 ,\lp_r_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\lp_r[7]_i_2_n_0 ,\lp_r[7]_i_3_n_0 ,\lp_r[7]_i_4_n_0 ,\lp_r[7]_i_5_n_0 }),
        .O(sum2_shift[10:7]),
        .S({\lp_r[7]_i_6_n_0 ,\lp_r[7]_i_7_n_0 ,\lp_r[7]_i_8_n_0 ,\lp_r[7]_i_9_n_0 }));
  FDRE \lp_r_reg[8] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[8]),
        .Q(lp_r[8]),
        .R(p_0_in));
  FDRE \lp_r_reg[9] 
       (.C(aclk),
        .CE(sr2),
        .D(sum2_shift[9]),
        .Q(lp_r[9]),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \m_axis_tdata[31]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[0]),
        .Q(\sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[10]),
        .Q(\sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[11]),
        .Q(\sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[12]),
        .Q(\sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[13]),
        .Q(\sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[14]),
        .Q(\sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[15]),
        .Q(\sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[1]),
        .Q(\sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[2]),
        .Q(\sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[3]),
        .Q(\sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[4]),
        .Q(\sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[5]),
        .Q(\sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[6]),
        .Q(\sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[7]),
        .Q(\sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[8]),
        .Q(\sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr1_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20 " *) 
  SRLC32E \sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr1),
        .CLK(aclk),
        .D(s_axis_tdata[9]),
        .Q(\sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q31(\NLW_sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20_Q31_UNCONNECTED ));
  FDRE \sr1_reg[22][0]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][0]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][0]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][10]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][10]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][10]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][11]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][11]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][11]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][12]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][12]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][12]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][13]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][13]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][13]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][14]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][14]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][14]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][15]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][15]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][15]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][1]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][1]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][1]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][2]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][2]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][2]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][3]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][3]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][3]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][4]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][4]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][4]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][5]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][5]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][5]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][6]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][6]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][6]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][7]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][7]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][7]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][8]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][8]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][8]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[22][9]_inst_u_bp_sr1_reg_r_21 
       (.C(aclk),
        .CE(sr1),
        .D(\sr1_reg[21][9]_srl22___inst_u_bp_sr1_reg_r_20_n_0 ),
        .Q(\sr1_reg[22][9]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .R(1'b0));
  FDRE \sr1_reg[23][0] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__14_n_0),
        .Q(\sr1_reg[23]_0 [0]),
        .R(p_0_in));
  FDRE \sr1_reg[23][10] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__4_n_0),
        .Q(\sr1_reg[23]_0 [10]),
        .R(p_0_in));
  FDRE \sr1_reg[23][11] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__3_n_0),
        .Q(\sr1_reg[23]_0 [11]),
        .R(p_0_in));
  FDRE \sr1_reg[23][12] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__2_n_0),
        .Q(\sr1_reg[23]_0 [12]),
        .R(p_0_in));
  FDRE \sr1_reg[23][13] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__1_n_0),
        .Q(\sr1_reg[23]_0 [13]),
        .R(p_0_in));
  FDRE \sr1_reg[23][14] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__0_n_0),
        .Q(\sr1_reg[23]_0 [14]),
        .R(p_0_in));
  FDRE \sr1_reg[23][15] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate_n_0),
        .Q(\sr1_reg[23]_0 [15]),
        .R(p_0_in));
  FDRE \sr1_reg[23][1] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__13_n_0),
        .Q(\sr1_reg[23]_0 [1]),
        .R(p_0_in));
  FDRE \sr1_reg[23][2] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__12_n_0),
        .Q(\sr1_reg[23]_0 [2]),
        .R(p_0_in));
  FDRE \sr1_reg[23][3] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__11_n_0),
        .Q(\sr1_reg[23]_0 [3]),
        .R(p_0_in));
  FDRE \sr1_reg[23][4] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__10_n_0),
        .Q(\sr1_reg[23]_0 [4]),
        .R(p_0_in));
  FDRE \sr1_reg[23][5] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__9_n_0),
        .Q(\sr1_reg[23]_0 [5]),
        .R(p_0_in));
  FDRE \sr1_reg[23][6] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__8_n_0),
        .Q(\sr1_reg[23]_0 [6]),
        .R(p_0_in));
  FDRE \sr1_reg[23][7] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__7_n_0),
        .Q(\sr1_reg[23]_0 [7]),
        .R(p_0_in));
  FDRE \sr1_reg[23][8] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__6_n_0),
        .Q(\sr1_reg[23]_0 [8]),
        .R(p_0_in));
  FDRE \sr1_reg[23][9] 
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_gate__5_n_0),
        .Q(\sr1_reg[23]_0 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate
       (.I0(\sr1_reg[22][15]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__0
       (.I0(\sr1_reg[22][14]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__1
       (.I0(\sr1_reg[22][13]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__10
       (.I0(\sr1_reg[22][4]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__11
       (.I0(\sr1_reg[22][3]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__12
       (.I0(\sr1_reg[22][2]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__13
       (.I0(\sr1_reg[22][1]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__14
       (.I0(\sr1_reg[22][0]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__2
       (.I0(\sr1_reg[22][12]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__3
       (.I0(\sr1_reg[22][11]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__4
       (.I0(\sr1_reg[22][10]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__5
       (.I0(\sr1_reg[22][9]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__6
       (.I0(\sr1_reg[22][8]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__7
       (.I0(\sr1_reg[22][7]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__8
       (.I0(\sr1_reg[22][6]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr1_reg_gate__9
       (.I0(\sr1_reg[22][5]_inst_u_bp_sr1_reg_r_21_n_0 ),
        .I1(sr1_reg_r_21_n_0),
        .O(sr1_reg_gate__9_n_0));
  FDRE sr1_reg_r
       (.C(aclk),
        .CE(sr1),
        .D(1'b1),
        .Q(sr1_reg_r_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_0
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_n_0),
        .Q(sr1_reg_r_0_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_1
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_0_n_0),
        .Q(sr1_reg_r_1_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_10
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_9_n_0),
        .Q(sr1_reg_r_10_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_11
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_10_n_0),
        .Q(sr1_reg_r_11_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_12
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_11_n_0),
        .Q(sr1_reg_r_12_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_13
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_12_n_0),
        .Q(sr1_reg_r_13_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_14
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_13_n_0),
        .Q(sr1_reg_r_14_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_15
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_14_n_0),
        .Q(sr1_reg_r_15_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_16
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_15_n_0),
        .Q(sr1_reg_r_16_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_17
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_16_n_0),
        .Q(sr1_reg_r_17_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_18
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_17_n_0),
        .Q(sr1_reg_r_18_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_19
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_18_n_0),
        .Q(sr1_reg_r_19_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_2
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_1_n_0),
        .Q(sr1_reg_r_2_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_20
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_19_n_0),
        .Q(sr1_reg_r_20_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_21
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_20_n_0),
        .Q(sr1_reg_r_21_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_3
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_2_n_0),
        .Q(sr1_reg_r_3_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_4
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_3_n_0),
        .Q(sr1_reg_r_4_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_5
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_4_n_0),
        .Q(sr1_reg_r_5_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_6
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_5_n_0),
        .Q(sr1_reg_r_6_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_7
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_6_n_0),
        .Q(sr1_reg_r_7_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_8
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_7_n_0),
        .Q(sr1_reg_r_8_n_0),
        .R(p_0_in));
  FDRE sr1_reg_r_9
       (.C(aclk),
        .CE(sr1),
        .D(sr1_reg_r_8_n_0),
        .Q(sr1_reg_r_9_n_0),
        .R(p_0_in));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[0]),
        .Q(\sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[10]),
        .Q(\sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[11]),
        .Q(\sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[12]),
        .Q(\sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[13]),
        .Q(\sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[14]),
        .Q(\sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[15]),
        .Q(\sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[16]),
        .Q(\sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[17]),
        .Q(\sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[18]),
        .Q(\sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[19]),
        .Q(\sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[1]),
        .Q(\sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[20]),
        .Q(\sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[2]),
        .Q(\sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[3]),
        .Q(\sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[4]),
        .Q(\sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[5]),
        .Q(\sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[6]),
        .Q(\sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[7]),
        .Q(\sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[8]),
        .Q(\sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr2_reg[21] " *) 
  (* srl_name = "\\inst/u_bp/sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42 " *) 
  SRLC32E \sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(sr2),
        .CLK(aclk),
        .D(s1_r[9]),
        .Q(\sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q31(\NLW_sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42_Q31_UNCONNECTED ));
  FDRE \sr2_reg[22][0]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][0]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][0]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][10]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][10]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][10]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][11]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][11]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][11]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][12]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][12]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][12]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][13]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][13]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][13]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][14]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][14]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][14]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][15]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][15]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][15]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][16]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][16]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][16]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][17]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][17]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][17]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][18]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][18]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][18]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][19]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][19]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][19]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][1]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][1]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][1]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][20]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][20]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][20]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][2]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][2]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][2]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][3]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][3]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][3]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][4]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][4]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][4]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][5]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][5]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][5]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][6]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][6]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][6]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][7]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][7]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][7]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][8]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][8]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][8]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[22][9]_inst_u_bp_sr2_reg_r_43 
       (.C(aclk),
        .CE(sr2),
        .D(\sr2_reg[21][9]_srl22___inst_u_bp_sr2_reg_r_42_n_0 ),
        .Q(\sr2_reg[22][9]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .R(1'b0));
  FDRE \sr2_reg[23][0] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__19_n_0),
        .Q(\sr2_reg[23]_1 [0]),
        .R(p_0_in));
  FDRE \sr2_reg[23][10] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__9_n_0),
        .Q(\sr2_reg[23]_1 [10]),
        .R(p_0_in));
  FDRE \sr2_reg[23][11] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__8_n_0),
        .Q(\sr2_reg[23]_1 [11]),
        .R(p_0_in));
  FDRE \sr2_reg[23][12] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__7_n_0),
        .Q(\sr2_reg[23]_1 [12]),
        .R(p_0_in));
  FDRE \sr2_reg[23][13] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__6_n_0),
        .Q(\sr2_reg[23]_1 [13]),
        .R(p_0_in));
  FDRE \sr2_reg[23][14] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__5_n_0),
        .Q(\sr2_reg[23]_1 [14]),
        .R(p_0_in));
  FDRE \sr2_reg[23][15] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__4_n_0),
        .Q(\sr2_reg[23]_1 [15]),
        .R(p_0_in));
  FDRE \sr2_reg[23][16] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__3_n_0),
        .Q(\sr2_reg[23]_1 [16]),
        .R(p_0_in));
  FDRE \sr2_reg[23][17] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__2_n_0),
        .Q(\sr2_reg[23]_1 [17]),
        .R(p_0_in));
  FDRE \sr2_reg[23][18] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__1_n_0),
        .Q(\sr2_reg[23]_1 [18]),
        .R(p_0_in));
  FDRE \sr2_reg[23][19] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__0_n_0),
        .Q(\sr2_reg[23]_1 [19]),
        .R(p_0_in));
  FDRE \sr2_reg[23][1] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__18_n_0),
        .Q(\sr2_reg[23]_1 [1]),
        .R(p_0_in));
  FDRE \sr2_reg[23][20] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate_n_0),
        .Q(\sr2_reg[23]_1 [20]),
        .R(p_0_in));
  FDRE \sr2_reg[23][2] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__17_n_0),
        .Q(\sr2_reg[23]_1 [2]),
        .R(p_0_in));
  FDRE \sr2_reg[23][3] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__16_n_0),
        .Q(\sr2_reg[23]_1 [3]),
        .R(p_0_in));
  FDRE \sr2_reg[23][4] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__15_n_0),
        .Q(\sr2_reg[23]_1 [4]),
        .R(p_0_in));
  FDRE \sr2_reg[23][5] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__14_n_0),
        .Q(\sr2_reg[23]_1 [5]),
        .R(p_0_in));
  FDRE \sr2_reg[23][6] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__13_n_0),
        .Q(\sr2_reg[23]_1 [6]),
        .R(p_0_in));
  FDRE \sr2_reg[23][7] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__12_n_0),
        .Q(\sr2_reg[23]_1 [7]),
        .R(p_0_in));
  FDRE \sr2_reg[23][8] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__11_n_0),
        .Q(\sr2_reg[23]_1 [8]),
        .R(p_0_in));
  FDRE \sr2_reg[23][9] 
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_gate__10_n_0),
        .Q(\sr2_reg[23]_1 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate
       (.I0(\sr2_reg[22][20]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__0
       (.I0(\sr2_reg[22][19]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__1
       (.I0(\sr2_reg[22][18]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__10
       (.I0(\sr2_reg[22][9]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__11
       (.I0(\sr2_reg[22][8]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__12
       (.I0(\sr2_reg[22][7]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__13
       (.I0(\sr2_reg[22][6]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__14
       (.I0(\sr2_reg[22][5]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__15
       (.I0(\sr2_reg[22][4]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__16
       (.I0(\sr2_reg[22][3]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__17
       (.I0(\sr2_reg[22][2]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__18
       (.I0(\sr2_reg[22][1]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__18_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__19
       (.I0(\sr2_reg[22][0]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__2
       (.I0(\sr2_reg[22][17]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__3
       (.I0(\sr2_reg[22][16]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__4
       (.I0(\sr2_reg[22][15]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__5
       (.I0(\sr2_reg[22][14]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__6
       (.I0(\sr2_reg[22][13]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__7
       (.I0(\sr2_reg[22][12]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__8
       (.I0(\sr2_reg[22][11]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr2_reg_gate__9
       (.I0(\sr2_reg[22][10]_inst_u_bp_sr2_reg_r_43_n_0 ),
        .I1(sr2_reg_r_43_n_0),
        .O(sr2_reg_gate__9_n_0));
  FDRE sr2_reg_r
       (.C(aclk),
        .CE(sr2),
        .D(1'b1),
        .Q(sr2_reg_r_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_22
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_n_0),
        .Q(sr2_reg_r_22_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_23
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_22_n_0),
        .Q(sr2_reg_r_23_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_24
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_23_n_0),
        .Q(sr2_reg_r_24_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_25
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_24_n_0),
        .Q(sr2_reg_r_25_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_26
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_25_n_0),
        .Q(sr2_reg_r_26_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_27
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_26_n_0),
        .Q(sr2_reg_r_27_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_28
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_27_n_0),
        .Q(sr2_reg_r_28_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_29
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_28_n_0),
        .Q(sr2_reg_r_29_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_30
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_29_n_0),
        .Q(sr2_reg_r_30_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_31
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_30_n_0),
        .Q(sr2_reg_r_31_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_32
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_31_n_0),
        .Q(sr2_reg_r_32_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_33
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_32_n_0),
        .Q(sr2_reg_r_33_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_34
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_33_n_0),
        .Q(sr2_reg_r_34_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_35
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_34_n_0),
        .Q(sr2_reg_r_35_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_36
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_35_n_0),
        .Q(sr2_reg_r_36_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_37
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_36_n_0),
        .Q(sr2_reg_r_37_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_38
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_37_n_0),
        .Q(sr2_reg_r_38_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_39
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_38_n_0),
        .Q(sr2_reg_r_39_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_40
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_39_n_0),
        .Q(sr2_reg_r_40_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_41
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_40_n_0),
        .Q(sr2_reg_r_41_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_42
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_41_n_0),
        .Q(sr2_reg_r_42_n_0),
        .R(p_0_in));
  FDRE sr2_reg_r_43
       (.C(aclk),
        .CE(sr2),
        .D(sr2_reg_r_42_n_0),
        .Q(sr2_reg_r_43_n_0),
        .R(p_0_in));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[0]),
        .Q(\sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[10]),
        .Q(\sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[11]),
        .Q(\sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[12]),
        .Q(\sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[13]),
        .Q(\sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[14]),
        .Q(\sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[15]),
        .Q(\sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[16]),
        .Q(\sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[1]),
        .Q(\sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[2]),
        .Q(\sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[3]),
        .Q(\sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[4]),
        .Q(\sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[5]),
        .Q(\sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[6]),
        .Q(\sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[7]),
        .Q(\sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[8]),
        .Q(\sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[29] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(lp_r[9]),
        .Q(\sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  FDRE \sr3_reg[30][0]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][0]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][0]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][10]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][10]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][10]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][11]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][11]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][11]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][12]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][12]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][12]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][13]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][13]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][13]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][14]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][14]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][14]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][15]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][15]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][15]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][16]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][16]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][16]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][1]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][1]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][1]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][2]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][2]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][2]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][3]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][3]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][3]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][4]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][4]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][4]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][5]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][5]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][5]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][6]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][6]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][6]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][7]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][7]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][7]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][8]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][8]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][8]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[30][9]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[29][9]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[30][9]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[31][0] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__15_n_0),
        .Q(\sr3_reg[31]_2 [0]),
        .R(p_0_in));
  FDRE \sr3_reg[31][10] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__5_n_0),
        .Q(\sr3_reg[31]_2 [10]),
        .R(p_0_in));
  FDRE \sr3_reg[31][11] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__4_n_0),
        .Q(\sr3_reg[31]_2 [11]),
        .R(p_0_in));
  FDRE \sr3_reg[31][12] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__3_n_0),
        .Q(\sr3_reg[31]_2 [12]),
        .R(p_0_in));
  FDRE \sr3_reg[31][13] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__2_n_0),
        .Q(\sr3_reg[31]_2 [13]),
        .R(p_0_in));
  FDRE \sr3_reg[31][14] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__1_n_0),
        .Q(\sr3_reg[31]_2 [14]),
        .R(p_0_in));
  FDRE \sr3_reg[31][15] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__0_n_0),
        .Q(\sr3_reg[31]_2 [15]),
        .R(p_0_in));
  FDRE \sr3_reg[31][16] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate_n_0),
        .Q(\sr3_reg[31]_2 [16]),
        .R(p_0_in));
  FDRE \sr3_reg[31][1] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__14_n_0),
        .Q(\sr3_reg[31]_2 [1]),
        .R(p_0_in));
  FDRE \sr3_reg[31][2] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__13_n_0),
        .Q(\sr3_reg[31]_2 [2]),
        .R(p_0_in));
  FDRE \sr3_reg[31][3] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__12_n_0),
        .Q(\sr3_reg[31]_2 [3]),
        .R(p_0_in));
  FDRE \sr3_reg[31][4] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__11_n_0),
        .Q(\sr3_reg[31]_2 [4]),
        .R(p_0_in));
  FDRE \sr3_reg[31][5] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__10_n_0),
        .Q(\sr3_reg[31]_2 [5]),
        .R(p_0_in));
  FDRE \sr3_reg[31][6] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__9_n_0),
        .Q(\sr3_reg[31]_2 [6]),
        .R(p_0_in));
  FDRE \sr3_reg[31][7] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__8_n_0),
        .Q(\sr3_reg[31]_2 [7]),
        .R(p_0_in));
  FDRE \sr3_reg[31][8] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__7_n_0),
        .Q(\sr3_reg[31]_2 [8]),
        .R(p_0_in));
  FDRE \sr3_reg[31][9] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__6_n_0),
        .Q(\sr3_reg[31]_2 [9]),
        .R(p_0_in));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [0]),
        .Q(\sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [10]),
        .Q(\sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [11]),
        .Q(\sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [12]),
        .Q(\sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [13]),
        .Q(\sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [14]),
        .Q(\sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [15]),
        .Q(\sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [16]),
        .Q(\sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [1]),
        .Q(\sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [2]),
        .Q(\sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [3]),
        .Q(\sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [4]),
        .Q(\sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [5]),
        .Q(\sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [6]),
        .Q(\sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [7]),
        .Q(\sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [8]),
        .Q(\sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_bp/sr3_reg[61] " *) 
  (* srl_name = "\\inst/u_bp/sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72 " *) 
  SRLC32E \sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72 
       (.A({1'b1,1'b1,1'b1,1'b0,1'b1}),
        .CE(sr3),
        .CLK(aclk),
        .D(\sr3_reg[31]_2 [9]),
        .Q(\sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q31(\NLW_sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72_Q31_UNCONNECTED ));
  FDRE \sr3_reg[62][0]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][0]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][0]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][10]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][10]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][10]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][11]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][11]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][11]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][12]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][12]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][12]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][13]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][13]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][13]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][14]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][14]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][14]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][15]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][15]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][15]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][16]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][16]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][16]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][1]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][1]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][1]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][2]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][2]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][2]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][3]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][3]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][3]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][4]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][4]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][4]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][5]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][5]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][5]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][6]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][6]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][6]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][7]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][7]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][7]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][8]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][8]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][8]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[62][9]_inst_u_bp_sr3_reg_r_73 
       (.C(aclk),
        .CE(sr3),
        .D(\sr3_reg[61][9]_srl30___inst_u_bp_sr3_reg_r_72_n_0 ),
        .Q(\sr3_reg[62][9]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .R(1'b0));
  FDRE \sr3_reg[63][0] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__32_n_0),
        .Q(\sr3_reg[63]_3 [0]),
        .R(p_0_in));
  FDRE \sr3_reg[63][10] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__22_n_0),
        .Q(\sr3_reg[63]_3 [10]),
        .R(p_0_in));
  FDRE \sr3_reg[63][11] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__21_n_0),
        .Q(\sr3_reg[63]_3 [11]),
        .R(p_0_in));
  FDRE \sr3_reg[63][12] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__20_n_0),
        .Q(\sr3_reg[63]_3 [12]),
        .R(p_0_in));
  FDRE \sr3_reg[63][13] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__19_n_0),
        .Q(\sr3_reg[63]_3 [13]),
        .R(p_0_in));
  FDRE \sr3_reg[63][14] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__18_n_0),
        .Q(\sr3_reg[63]_3 [14]),
        .R(p_0_in));
  FDRE \sr3_reg[63][15] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__17_n_0),
        .Q(\sr3_reg[63]_3 [15]),
        .R(p_0_in));
  FDRE \sr3_reg[63][16] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__16_n_0),
        .Q(\sr3_reg[63]_3 [16]),
        .R(p_0_in));
  FDRE \sr3_reg[63][1] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__31_n_0),
        .Q(\sr3_reg[63]_3 [1]),
        .R(p_0_in));
  FDRE \sr3_reg[63][2] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__30_n_0),
        .Q(\sr3_reg[63]_3 [2]),
        .R(p_0_in));
  FDRE \sr3_reg[63][3] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__29_n_0),
        .Q(\sr3_reg[63]_3 [3]),
        .R(p_0_in));
  FDRE \sr3_reg[63][4] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__28_n_0),
        .Q(\sr3_reg[63]_3 [4]),
        .R(p_0_in));
  FDRE \sr3_reg[63][5] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__27_n_0),
        .Q(\sr3_reg[63]_3 [5]),
        .R(p_0_in));
  FDRE \sr3_reg[63][6] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__26_n_0),
        .Q(\sr3_reg[63]_3 [6]),
        .R(p_0_in));
  FDRE \sr3_reg[63][7] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__25_n_0),
        .Q(\sr3_reg[63]_3 [7]),
        .R(p_0_in));
  FDRE \sr3_reg[63][8] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__24_n_0),
        .Q(\sr3_reg[63]_3 [8]),
        .R(p_0_in));
  FDRE \sr3_reg[63][9] 
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_gate__23_n_0),
        .Q(\sr3_reg[63]_3 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate
       (.I0(\sr3_reg[30][16]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__0
       (.I0(\sr3_reg[30][15]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__1
       (.I0(\sr3_reg[30][14]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__10
       (.I0(\sr3_reg[30][5]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__11
       (.I0(\sr3_reg[30][4]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__12
       (.I0(\sr3_reg[30][3]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__13
       (.I0(\sr3_reg[30][2]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__14
       (.I0(\sr3_reg[30][1]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__15
       (.I0(\sr3_reg[30][0]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__16
       (.I0(\sr3_reg[62][16]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__17
       (.I0(\sr3_reg[62][15]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__18
       (.I0(\sr3_reg[62][14]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__19
       (.I0(\sr3_reg[62][13]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__2
       (.I0(\sr3_reg[30][13]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__20
       (.I0(\sr3_reg[62][12]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__20_n_0));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__21
       (.I0(\sr3_reg[62][11]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__21_n_0));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__22
       (.I0(\sr3_reg[62][10]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__22_n_0));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__23
       (.I0(\sr3_reg[62][9]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__23_n_0));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__24
       (.I0(\sr3_reg[62][8]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__24_n_0));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__25
       (.I0(\sr3_reg[62][7]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__25_n_0));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__26
       (.I0(\sr3_reg[62][6]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__26_n_0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__27
       (.I0(\sr3_reg[62][5]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__27_n_0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__28
       (.I0(\sr3_reg[62][4]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__28_n_0));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__29
       (.I0(\sr3_reg[62][3]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__29_n_0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__3
       (.I0(\sr3_reg[30][12]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__30
       (.I0(\sr3_reg[62][2]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__30_n_0));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__31
       (.I0(\sr3_reg[62][1]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__31_n_0));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__32
       (.I0(\sr3_reg[62][0]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__32_n_0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__4
       (.I0(\sr3_reg[30][11]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__5
       (.I0(\sr3_reg[30][10]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__6
       (.I0(\sr3_reg[30][9]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__7
       (.I0(\sr3_reg[30][8]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__8
       (.I0(\sr3_reg[30][7]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr3_reg_gate__9
       (.I0(\sr3_reg[30][6]_inst_u_bp_sr3_reg_r_73_n_0 ),
        .I1(sr3_reg_r_73_n_0),
        .O(sr3_reg_gate__9_n_0));
  FDRE sr3_reg_r
       (.C(aclk),
        .CE(sr3),
        .D(1'b1),
        .Q(sr3_reg_r_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_44
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_n_0),
        .Q(sr3_reg_r_44_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_45
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_44_n_0),
        .Q(sr3_reg_r_45_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_46
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_45_n_0),
        .Q(sr3_reg_r_46_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_47
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_46_n_0),
        .Q(sr3_reg_r_47_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_48
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_47_n_0),
        .Q(sr3_reg_r_48_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_49
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_48_n_0),
        .Q(sr3_reg_r_49_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_50
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_49_n_0),
        .Q(sr3_reg_r_50_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_51
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_50_n_0),
        .Q(sr3_reg_r_51_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_52
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_51_n_0),
        .Q(sr3_reg_r_52_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_53
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_52_n_0),
        .Q(sr3_reg_r_53_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_54
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_53_n_0),
        .Q(sr3_reg_r_54_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_55
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_54_n_0),
        .Q(sr3_reg_r_55_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_56
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_55_n_0),
        .Q(sr3_reg_r_56_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_57
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_56_n_0),
        .Q(sr3_reg_r_57_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_58
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_57_n_0),
        .Q(sr3_reg_r_58_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_59
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_58_n_0),
        .Q(sr3_reg_r_59_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_60
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_59_n_0),
        .Q(sr3_reg_r_60_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_61
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_60_n_0),
        .Q(sr3_reg_r_61_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_62
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_61_n_0),
        .Q(sr3_reg_r_62_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_63
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_62_n_0),
        .Q(sr3_reg_r_63_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_64
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_63_n_0),
        .Q(sr3_reg_r_64_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_65
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_64_n_0),
        .Q(sr3_reg_r_65_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_66
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_65_n_0),
        .Q(sr3_reg_r_66_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_67
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_66_n_0),
        .Q(sr3_reg_r_67_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_68
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_67_n_0),
        .Q(sr3_reg_r_68_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_69
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_68_n_0),
        .Q(sr3_reg_r_69_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_70
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_69_n_0),
        .Q(sr3_reg_r_70_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_71
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_70_n_0),
        .Q(sr3_reg_r_71_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_72
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_71_n_0),
        .Q(sr3_reg_r_72_n_0),
        .R(p_0_in));
  FDRE sr3_reg_r_73
       (.C(aclk),
        .CE(sr3),
        .D(sr3_reg_r_72_n_0),
        .Q(sr3_reg_r_73_n_0),
        .R(p_0_in));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[11]_i_2 
       (.I0(s1_r[10]),
        .I1(s_axis_tdata[10]),
        .I2(\sr1_reg[23]_0 [10]),
        .O(\sum1[11]_i_2_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[11]_i_3 
       (.I0(s1_r[9]),
        .I1(s_axis_tdata[9]),
        .I2(\sr1_reg[23]_0 [9]),
        .O(\sum1[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[11]_i_4 
       (.I0(s1_r[8]),
        .I1(s_axis_tdata[8]),
        .I2(\sr1_reg[23]_0 [8]),
        .O(\sum1[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[11]_i_5 
       (.I0(s1_r[7]),
        .I1(s_axis_tdata[7]),
        .I2(\sr1_reg[23]_0 [7]),
        .O(\sum1[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[11]_i_6 
       (.I0(s1_r[11]),
        .I1(s_axis_tdata[11]),
        .I2(\sr1_reg[23]_0 [11]),
        .I3(\sum1[11]_i_2_n_0 ),
        .O(\sum1[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[11]_i_7 
       (.I0(s1_r[10]),
        .I1(s_axis_tdata[10]),
        .I2(\sr1_reg[23]_0 [10]),
        .I3(\sum1[11]_i_3_n_0 ),
        .O(\sum1[11]_i_7_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[11]_i_8 
       (.I0(s1_r[9]),
        .I1(s_axis_tdata[9]),
        .I2(\sr1_reg[23]_0 [9]),
        .I3(\sum1[11]_i_4_n_0 ),
        .O(\sum1[11]_i_8_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[11]_i_9 
       (.I0(s1_r[8]),
        .I1(s_axis_tdata[8]),
        .I2(\sr1_reg[23]_0 [8]),
        .I3(\sum1[11]_i_5_n_0 ),
        .O(\sum1[11]_i_9_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[15]_i_2 
       (.I0(s1_r[14]),
        .I1(s_axis_tdata[14]),
        .I2(\sr1_reg[23]_0 [14]),
        .O(\sum1[15]_i_2_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[15]_i_3 
       (.I0(s1_r[13]),
        .I1(s_axis_tdata[13]),
        .I2(\sr1_reg[23]_0 [13]),
        .O(\sum1[15]_i_3_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[15]_i_4 
       (.I0(s1_r[12]),
        .I1(s_axis_tdata[12]),
        .I2(\sr1_reg[23]_0 [12]),
        .O(\sum1[15]_i_4_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[15]_i_5 
       (.I0(s1_r[11]),
        .I1(s_axis_tdata[11]),
        .I2(\sr1_reg[23]_0 [11]),
        .O(\sum1[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[15]_i_6 
       (.I0(\sum1[15]_i_2_n_0 ),
        .I1(s_axis_tdata[15]),
        .I2(s1_r[15]),
        .I3(\sr1_reg[23]_0 [15]),
        .O(\sum1[15]_i_6_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[15]_i_7 
       (.I0(s1_r[14]),
        .I1(s_axis_tdata[14]),
        .I2(\sr1_reg[23]_0 [14]),
        .I3(\sum1[15]_i_3_n_0 ),
        .O(\sum1[15]_i_7_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[15]_i_8 
       (.I0(s1_r[13]),
        .I1(s_axis_tdata[13]),
        .I2(\sr1_reg[23]_0 [13]),
        .I3(\sum1[15]_i_4_n_0 ),
        .O(\sum1[15]_i_8_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[15]_i_9 
       (.I0(s1_r[12]),
        .I1(s_axis_tdata[12]),
        .I2(\sr1_reg[23]_0 [12]),
        .I3(\sum1[15]_i_5_n_0 ),
        .O(\sum1[15]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hD4)) 
    \sum1[19]_i_2 
       (.I0(s_axis_tdata[15]),
        .I1(s1_r[15]),
        .I2(\sr1_reg[23]_0 [15]),
        .O(\sum1[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum1[19]_i_3 
       (.I0(s1_r[18]),
        .I1(s1_r[19]),
        .O(\sum1[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum1[19]_i_4 
       (.I0(s1_r[17]),
        .I1(s1_r[18]),
        .O(\sum1[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum1[19]_i_5 
       (.I0(s1_r[16]),
        .I1(s1_r[17]),
        .O(\sum1[19]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8E71)) 
    \sum1[19]_i_6 
       (.I0(\sr1_reg[23]_0 [15]),
        .I1(s1_r[15]),
        .I2(s_axis_tdata[15]),
        .I3(s1_r[16]),
        .O(\sum1[19]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum1[20]_i_3 
       (.I0(s1_r[19]),
        .I1(s1_r[20]),
        .O(\sum1[20]_i_3_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[3]_i_2 
       (.I0(s1_r[2]),
        .I1(s_axis_tdata[2]),
        .I2(\sr1_reg[23]_0 [2]),
        .O(\sum1[3]_i_2_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[3]_i_3 
       (.I0(s1_r[1]),
        .I1(s_axis_tdata[1]),
        .I2(\sr1_reg[23]_0 [1]),
        .O(\sum1[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair78" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \sum1[3]_i_4 
       (.I0(s_axis_tdata[0]),
        .I1(s1_r[0]),
        .O(\sum1[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum1[3]_i_5 
       (.I0(s1_r[0]),
        .I1(s_axis_tdata[0]),
        .O(\sum1[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[3]_i_6 
       (.I0(s1_r[3]),
        .I1(s_axis_tdata[3]),
        .I2(\sr1_reg[23]_0 [3]),
        .I3(\sum1[3]_i_2_n_0 ),
        .O(\sum1[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[3]_i_7 
       (.I0(s1_r[2]),
        .I1(s_axis_tdata[2]),
        .I2(\sr1_reg[23]_0 [2]),
        .I3(\sum1[3]_i_3_n_0 ),
        .O(\sum1[3]_i_7_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[3]_i_8 
       (.I0(s1_r[1]),
        .I1(s_axis_tdata[1]),
        .I2(\sr1_reg[23]_0 [1]),
        .I3(\sum1[3]_i_4_n_0 ),
        .O(\sum1[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair78" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \sum1[3]_i_9 
       (.I0(s_axis_tdata[0]),
        .I1(s1_r[0]),
        .I2(\sr1_reg[23]_0 [0]),
        .O(\sum1[3]_i_9_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[7]_i_2 
       (.I0(s1_r[6]),
        .I1(s_axis_tdata[6]),
        .I2(\sr1_reg[23]_0 [6]),
        .O(\sum1[7]_i_2_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[7]_i_3 
       (.I0(s1_r[5]),
        .I1(s_axis_tdata[5]),
        .I2(\sr1_reg[23]_0 [5]),
        .O(\sum1[7]_i_3_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[7]_i_4 
       (.I0(s1_r[4]),
        .I1(s_axis_tdata[4]),
        .I2(\sr1_reg[23]_0 [4]),
        .O(\sum1[7]_i_4_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    \sum1[7]_i_5 
       (.I0(s1_r[3]),
        .I1(s_axis_tdata[3]),
        .I2(\sr1_reg[23]_0 [3]),
        .O(\sum1[7]_i_5_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[7]_i_6 
       (.I0(s1_r[7]),
        .I1(s_axis_tdata[7]),
        .I2(\sr1_reg[23]_0 [7]),
        .I3(\sum1[7]_i_2_n_0 ),
        .O(\sum1[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[7]_i_7 
       (.I0(s1_r[6]),
        .I1(s_axis_tdata[6]),
        .I2(\sr1_reg[23]_0 [6]),
        .I3(\sum1[7]_i_3_n_0 ),
        .O(\sum1[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[7]_i_8 
       (.I0(s1_r[5]),
        .I1(s_axis_tdata[5]),
        .I2(\sr1_reg[23]_0 [5]),
        .I3(\sum1[7]_i_4_n_0 ),
        .O(\sum1[7]_i_8_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum1[7]_i_9 
       (.I0(s1_r[4]),
        .I1(s_axis_tdata[4]),
        .I2(\sr1_reg[23]_0 [4]),
        .I3(\sum1[7]_i_5_n_0 ),
        .O(\sum1[7]_i_9_n_0 ));
  FDRE \sum1_reg[0] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[3]_i_1_n_7 ),
        .Q(s1_r[0]),
        .R(p_0_in));
  FDRE \sum1_reg[10] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[11]_i_1_n_5 ),
        .Q(s1_r[10]),
        .R(p_0_in));
  FDRE \sum1_reg[11] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[11]_i_1_n_4 ),
        .Q(s1_r[11]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum1_reg[11]_i_1 
       (.CI(\sum1_reg[7]_i_1_n_0 ),
        .CO({\sum1_reg[11]_i_1_n_0 ,\sum1_reg[11]_i_1_n_1 ,\sum1_reg[11]_i_1_n_2 ,\sum1_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum1[11]_i_2_n_0 ,\sum1[11]_i_3_n_0 ,\sum1[11]_i_4_n_0 ,\sum1[11]_i_5_n_0 }),
        .O({\sum1_reg[11]_i_1_n_4 ,\sum1_reg[11]_i_1_n_5 ,\sum1_reg[11]_i_1_n_6 ,\sum1_reg[11]_i_1_n_7 }),
        .S({\sum1[11]_i_6_n_0 ,\sum1[11]_i_7_n_0 ,\sum1[11]_i_8_n_0 ,\sum1[11]_i_9_n_0 }));
  FDRE \sum1_reg[12] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[15]_i_1_n_7 ),
        .Q(s1_r[12]),
        .R(p_0_in));
  FDRE \sum1_reg[13] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[15]_i_1_n_6 ),
        .Q(s1_r[13]),
        .R(p_0_in));
  FDRE \sum1_reg[14] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[15]_i_1_n_5 ),
        .Q(s1_r[14]),
        .R(p_0_in));
  FDRE \sum1_reg[15] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[15]_i_1_n_4 ),
        .Q(s1_r[15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum1_reg[15]_i_1 
       (.CI(\sum1_reg[11]_i_1_n_0 ),
        .CO({\sum1_reg[15]_i_1_n_0 ,\sum1_reg[15]_i_1_n_1 ,\sum1_reg[15]_i_1_n_2 ,\sum1_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum1[15]_i_2_n_0 ,\sum1[15]_i_3_n_0 ,\sum1[15]_i_4_n_0 ,\sum1[15]_i_5_n_0 }),
        .O({\sum1_reg[15]_i_1_n_4 ,\sum1_reg[15]_i_1_n_5 ,\sum1_reg[15]_i_1_n_6 ,\sum1_reg[15]_i_1_n_7 }),
        .S({\sum1[15]_i_6_n_0 ,\sum1[15]_i_7_n_0 ,\sum1[15]_i_8_n_0 ,\sum1[15]_i_9_n_0 }));
  FDRE \sum1_reg[16] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[19]_i_1_n_7 ),
        .Q(s1_r[16]),
        .R(p_0_in));
  FDRE \sum1_reg[17] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[19]_i_1_n_6 ),
        .Q(s1_r[17]),
        .R(p_0_in));
  FDRE \sum1_reg[18] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[19]_i_1_n_5 ),
        .Q(s1_r[18]),
        .R(p_0_in));
  FDRE \sum1_reg[19] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[19]_i_1_n_4 ),
        .Q(s1_r[19]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum1_reg[19]_i_1 
       (.CI(\sum1_reg[15]_i_1_n_0 ),
        .CO({\sum1_reg[19]_i_1_n_0 ,\sum1_reg[19]_i_1_n_1 ,\sum1_reg[19]_i_1_n_2 ,\sum1_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({s1_r[18:16],\sum1[19]_i_2_n_0 }),
        .O({\sum1_reg[19]_i_1_n_4 ,\sum1_reg[19]_i_1_n_5 ,\sum1_reg[19]_i_1_n_6 ,\sum1_reg[19]_i_1_n_7 }),
        .S({\sum1[19]_i_3_n_0 ,\sum1[19]_i_4_n_0 ,\sum1[19]_i_5_n_0 ,\sum1[19]_i_6_n_0 }));
  FDRE \sum1_reg[1] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[3]_i_1_n_6 ),
        .Q(s1_r[1]),
        .R(p_0_in));
  FDRE \sum1_reg[20] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[20]_i_2_n_7 ),
        .Q(s1_r[20]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum1_reg[20]_i_2 
       (.CI(\sum1_reg[19]_i_1_n_0 ),
        .CO(\NLW_sum1_reg[20]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_sum1_reg[20]_i_2_O_UNCONNECTED [3:1],\sum1_reg[20]_i_2_n_7 }),
        .S({1'b0,1'b0,1'b0,\sum1[20]_i_3_n_0 }));
  FDRE \sum1_reg[2] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[3]_i_1_n_5 ),
        .Q(s1_r[2]),
        .R(p_0_in));
  FDRE \sum1_reg[3] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[3]_i_1_n_4 ),
        .Q(s1_r[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum1_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\sum1_reg[3]_i_1_n_0 ,\sum1_reg[3]_i_1_n_1 ,\sum1_reg[3]_i_1_n_2 ,\sum1_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum1[3]_i_2_n_0 ,\sum1[3]_i_3_n_0 ,\sum1[3]_i_4_n_0 ,\sum1[3]_i_5_n_0 }),
        .O({\sum1_reg[3]_i_1_n_4 ,\sum1_reg[3]_i_1_n_5 ,\sum1_reg[3]_i_1_n_6 ,\sum1_reg[3]_i_1_n_7 }),
        .S({\sum1[3]_i_6_n_0 ,\sum1[3]_i_7_n_0 ,\sum1[3]_i_8_n_0 ,\sum1[3]_i_9_n_0 }));
  FDRE \sum1_reg[4] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[7]_i_1_n_7 ),
        .Q(s1_r[4]),
        .R(p_0_in));
  FDRE \sum1_reg[5] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[7]_i_1_n_6 ),
        .Q(s1_r[5]),
        .R(p_0_in));
  FDRE \sum1_reg[6] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[7]_i_1_n_5 ),
        .Q(s1_r[6]),
        .R(p_0_in));
  FDRE \sum1_reg[7] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[7]_i_1_n_4 ),
        .Q(s1_r[7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum1_reg[7]_i_1 
       (.CI(\sum1_reg[3]_i_1_n_0 ),
        .CO({\sum1_reg[7]_i_1_n_0 ,\sum1_reg[7]_i_1_n_1 ,\sum1_reg[7]_i_1_n_2 ,\sum1_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum1[7]_i_2_n_0 ,\sum1[7]_i_3_n_0 ,\sum1[7]_i_4_n_0 ,\sum1[7]_i_5_n_0 }),
        .O({\sum1_reg[7]_i_1_n_4 ,\sum1_reg[7]_i_1_n_5 ,\sum1_reg[7]_i_1_n_6 ,\sum1_reg[7]_i_1_n_7 }),
        .S({\sum1[7]_i_6_n_0 ,\sum1[7]_i_7_n_0 ,\sum1[7]_i_8_n_0 ,\sum1[7]_i_9_n_0 }));
  FDRE \sum1_reg[8] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[11]_i_1_n_7 ),
        .Q(s1_r[8]),
        .R(p_0_in));
  FDRE \sum1_reg[9] 
       (.C(aclk),
        .CE(sr1),
        .D(\sum1_reg[11]_i_1_n_6 ),
        .Q(s1_r[9]),
        .R(p_0_in));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[3]_i_2 
       (.I0(\sr2_reg[23]_1 [2]),
        .I1(s1_r[2]),
        .I2(sum2[2]),
        .O(\sum2[3]_i_2_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[3]_i_3 
       (.I0(\sr2_reg[23]_1 [1]),
        .I1(s1_r[1]),
        .I2(sum2[1]),
        .O(\sum2[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair79" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \sum2[3]_i_4 
       (.I0(s1_r[0]),
        .I1(\sr2_reg[23]_1 [0]),
        .O(\sum2[3]_i_4_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[3]_i_5 
       (.I0(\sr2_reg[23]_1 [3]),
        .I1(s1_r[3]),
        .I2(sum2[3]),
        .I3(\sum2[3]_i_2_n_0 ),
        .O(\sum2[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[3]_i_6 
       (.I0(\sr2_reg[23]_1 [2]),
        .I1(s1_r[2]),
        .I2(sum2[2]),
        .I3(\sum2[3]_i_3_n_0 ),
        .O(\sum2[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[3]_i_7 
       (.I0(\sr2_reg[23]_1 [1]),
        .I1(s1_r[1]),
        .I2(sum2[1]),
        .I3(\sum2[3]_i_4_n_0 ),
        .O(\sum2[3]_i_7_n_0 ));
  (* HLUTNM = "lutpair79" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \sum2[3]_i_8 
       (.I0(s1_r[0]),
        .I1(\sr2_reg[23]_1 [0]),
        .I2(sum2[0]),
        .O(\sum2[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[7]_i_2 
       (.I0(\sr2_reg[23]_1 [6]),
        .I1(s1_r[6]),
        .I2(sum2[6]),
        .O(\sum2[7]_i_2_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[7]_i_3 
       (.I0(\sr2_reg[23]_1 [5]),
        .I1(s1_r[5]),
        .I2(sum2[5]),
        .O(\sum2[7]_i_3_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[7]_i_4 
       (.I0(\sr2_reg[23]_1 [4]),
        .I1(s1_r[4]),
        .I2(sum2[4]),
        .O(\sum2[7]_i_4_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[7]_i_5 
       (.I0(\sr2_reg[23]_1 [3]),
        .I1(s1_r[3]),
        .I2(sum2[3]),
        .O(\sum2[7]_i_5_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[7]_i_6 
       (.I0(\sr2_reg[23]_1 [7]),
        .I1(s1_r[7]),
        .I2(sum2[7]),
        .I3(\sum2[7]_i_2_n_0 ),
        .O(\sum2[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[7]_i_7 
       (.I0(\sr2_reg[23]_1 [6]),
        .I1(s1_r[6]),
        .I2(sum2[6]),
        .I3(\sum2[7]_i_3_n_0 ),
        .O(\sum2[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[7]_i_8 
       (.I0(\sr2_reg[23]_1 [5]),
        .I1(s1_r[5]),
        .I2(sum2[5]),
        .I3(\sum2[7]_i_4_n_0 ),
        .O(\sum2[7]_i_8_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[7]_i_9 
       (.I0(\sr2_reg[23]_1 [4]),
        .I1(s1_r[4]),
        .I2(sum2[4]),
        .I3(\sum2[7]_i_5_n_0 ),
        .O(\sum2[7]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hB0)) 
    \sum2[8]_i_1 
       (.I0(bp_r),
        .I1(bp_v),
        .I2(v1),
        .O(sr2));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[8]_i_10 
       (.I0(\sr2_reg[23]_1 [8]),
        .I1(s1_r[8]),
        .I2(sum2[8]),
        .I3(\sum2[8]_i_6_n_0 ),
        .O(\sum2[8]_i_10_n_0 ));
  (* HLUTNM = "lutpair23" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[8]_i_3 
       (.I0(\sr2_reg[23]_1 [10]),
        .I1(s1_r[10]),
        .I2(lp_r[1]),
        .O(\sum2[8]_i_3_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[8]_i_4 
       (.I0(\sr2_reg[23]_1 [9]),
        .I1(s1_r[9]),
        .I2(lp_r[0]),
        .O(\sum2[8]_i_4_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[8]_i_5 
       (.I0(\sr2_reg[23]_1 [8]),
        .I1(s1_r[8]),
        .I2(sum2[8]),
        .O(\sum2[8]_i_5_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum2[8]_i_6 
       (.I0(\sr2_reg[23]_1 [7]),
        .I1(s1_r[7]),
        .I2(sum2[7]),
        .O(\sum2[8]_i_6_n_0 ));
  (* HLUTNM = "lutpair24" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[8]_i_7 
       (.I0(\sr2_reg[23]_1 [11]),
        .I1(s1_r[11]),
        .I2(lp_r[2]),
        .I3(\sum2[8]_i_3_n_0 ),
        .O(\sum2[8]_i_7_n_0 ));
  (* HLUTNM = "lutpair23" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[8]_i_8 
       (.I0(\sr2_reg[23]_1 [10]),
        .I1(s1_r[10]),
        .I2(lp_r[1]),
        .I3(\sum2[8]_i_4_n_0 ),
        .O(\sum2[8]_i_8_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum2[8]_i_9 
       (.I0(\sr2_reg[23]_1 [9]),
        .I1(s1_r[9]),
        .I2(lp_r[0]),
        .I3(\sum2[8]_i_5_n_0 ),
        .O(\sum2[8]_i_9_n_0 ));
  FDRE \sum2_reg[0] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[3]_i_1_n_7 ),
        .Q(sum2[0]),
        .R(p_0_in));
  FDRE \sum2_reg[1] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[3]_i_1_n_6 ),
        .Q(sum2[1]),
        .R(p_0_in));
  FDRE \sum2_reg[2] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[3]_i_1_n_5 ),
        .Q(sum2[2]),
        .R(p_0_in));
  FDRE \sum2_reg[3] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[3]_i_1_n_4 ),
        .Q(sum2[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum2_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\sum2_reg[3]_i_1_n_0 ,\sum2_reg[3]_i_1_n_1 ,\sum2_reg[3]_i_1_n_2 ,\sum2_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum2[3]_i_2_n_0 ,\sum2[3]_i_3_n_0 ,\sum2[3]_i_4_n_0 ,sum2[0]}),
        .O({\sum2_reg[3]_i_1_n_4 ,\sum2_reg[3]_i_1_n_5 ,\sum2_reg[3]_i_1_n_6 ,\sum2_reg[3]_i_1_n_7 }),
        .S({\sum2[3]_i_5_n_0 ,\sum2[3]_i_6_n_0 ,\sum2[3]_i_7_n_0 ,\sum2[3]_i_8_n_0 }));
  FDRE \sum2_reg[4] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[7]_i_1_n_7 ),
        .Q(sum2[4]),
        .R(p_0_in));
  FDRE \sum2_reg[5] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[7]_i_1_n_6 ),
        .Q(sum2[5]),
        .R(p_0_in));
  FDRE \sum2_reg[6] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[7]_i_1_n_5 ),
        .Q(sum2[6]),
        .R(p_0_in));
  FDRE \sum2_reg[7] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[7]_i_1_n_4 ),
        .Q(sum2[7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum2_reg[7]_i_1 
       (.CI(\sum2_reg[3]_i_1_n_0 ),
        .CO({\sum2_reg[7]_i_1_n_0 ,\sum2_reg[7]_i_1_n_1 ,\sum2_reg[7]_i_1_n_2 ,\sum2_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum2[7]_i_2_n_0 ,\sum2[7]_i_3_n_0 ,\sum2[7]_i_4_n_0 ,\sum2[7]_i_5_n_0 }),
        .O({\sum2_reg[7]_i_1_n_4 ,\sum2_reg[7]_i_1_n_5 ,\sum2_reg[7]_i_1_n_6 ,\sum2_reg[7]_i_1_n_7 }),
        .S({\sum2[7]_i_6_n_0 ,\sum2[7]_i_7_n_0 ,\sum2[7]_i_8_n_0 ,\sum2[7]_i_9_n_0 }));
  FDRE \sum2_reg[8] 
       (.C(aclk),
        .CE(sr2),
        .D(\sum2_reg[8]_i_2_n_7 ),
        .Q(sum2[8]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum2_reg[8]_i_2 
       (.CI(\sum2_reg[7]_i_1_n_0 ),
        .CO({\sum2_reg[8]_i_2_n_0 ,\sum2_reg[8]_i_2_n_1 ,\sum2_reg[8]_i_2_n_2 ,\sum2_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum2[8]_i_3_n_0 ,\sum2[8]_i_4_n_0 ,\sum2[8]_i_5_n_0 ,\sum2[8]_i_6_n_0 }),
        .O({sum2_shift[2:0],\sum2_reg[8]_i_2_n_7 }),
        .S({\sum2[8]_i_7_n_0 ,\sum2[8]_i_8_n_0 ,\sum2[8]_i_9_n_0 ,\sum2[8]_i_10_n_0 }));
  (* HLUTNM = "lutpair42" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[11]_i_2 
       (.I0(\sr3_reg[63]_3 [10]),
        .I1(lp_r[10]),
        .I2(sum3[10]),
        .O(\sum3[11]_i_2_n_0 ));
  (* HLUTNM = "lutpair41" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[11]_i_3 
       (.I0(\sr3_reg[63]_3 [9]),
        .I1(lp_r[9]),
        .I2(sum3[9]),
        .O(\sum3[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair40" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[11]_i_4 
       (.I0(\sr3_reg[63]_3 [8]),
        .I1(lp_r[8]),
        .I2(sum3[8]),
        .O(\sum3[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair39" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[11]_i_5 
       (.I0(\sr3_reg[63]_3 [7]),
        .I1(lp_r[7]),
        .I2(sum3[7]),
        .O(\sum3[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair43" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[11]_i_6 
       (.I0(\sr3_reg[63]_3 [11]),
        .I1(lp_r[11]),
        .I2(sum3[11]),
        .I3(\sum3[11]_i_2_n_0 ),
        .O(\sum3[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair42" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[11]_i_7 
       (.I0(\sr3_reg[63]_3 [10]),
        .I1(lp_r[10]),
        .I2(sum3[10]),
        .I3(\sum3[11]_i_3_n_0 ),
        .O(\sum3[11]_i_7_n_0 ));
  (* HLUTNM = "lutpair41" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[11]_i_8 
       (.I0(\sr3_reg[63]_3 [9]),
        .I1(lp_r[9]),
        .I2(sum3[9]),
        .I3(\sum3[11]_i_4_n_0 ),
        .O(\sum3[11]_i_8_n_0 ));
  (* HLUTNM = "lutpair40" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[11]_i_9 
       (.I0(\sr3_reg[63]_3 [8]),
        .I1(lp_r[8]),
        .I2(sum3[8]),
        .I3(\sum3[11]_i_5_n_0 ),
        .O(\sum3[11]_i_9_n_0 ));
  (* HLUTNM = "lutpair46" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[15]_i_2 
       (.I0(\sr3_reg[63]_3 [14]),
        .I1(lp_r[14]),
        .I2(sum3[14]),
        .O(\sum3[15]_i_2_n_0 ));
  (* HLUTNM = "lutpair45" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[15]_i_3 
       (.I0(\sr3_reg[63]_3 [13]),
        .I1(lp_r[13]),
        .I2(sum3[13]),
        .O(\sum3[15]_i_3_n_0 ));
  (* HLUTNM = "lutpair44" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[15]_i_4 
       (.I0(\sr3_reg[63]_3 [12]),
        .I1(lp_r[12]),
        .I2(sum3[12]),
        .O(\sum3[15]_i_4_n_0 ));
  (* HLUTNM = "lutpair43" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[15]_i_5 
       (.I0(\sr3_reg[63]_3 [11]),
        .I1(lp_r[11]),
        .I2(sum3[11]),
        .O(\sum3[15]_i_5_n_0 ));
  (* HLUTNM = "lutpair47" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[15]_i_6 
       (.I0(\sr3_reg[63]_3 [15]),
        .I1(lp_r[15]),
        .I2(sum3[15]),
        .I3(\sum3[15]_i_2_n_0 ),
        .O(\sum3[15]_i_6_n_0 ));
  (* HLUTNM = "lutpair46" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[15]_i_7 
       (.I0(\sr3_reg[63]_3 [14]),
        .I1(lp_r[14]),
        .I2(sum3[14]),
        .I3(\sum3[15]_i_3_n_0 ),
        .O(\sum3[15]_i_7_n_0 ));
  (* HLUTNM = "lutpair45" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[15]_i_8 
       (.I0(\sr3_reg[63]_3 [13]),
        .I1(lp_r[13]),
        .I2(sum3[13]),
        .I3(\sum3[15]_i_4_n_0 ),
        .O(\sum3[15]_i_8_n_0 ));
  (* HLUTNM = "lutpair44" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[15]_i_9 
       (.I0(\sr3_reg[63]_3 [12]),
        .I1(lp_r[12]),
        .I2(sum3[12]),
        .I3(\sum3[15]_i_5_n_0 ),
        .O(\sum3[15]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[19]_i_2 
       (.I0(lp_r[16]),
        .I1(\sr3_reg[63]_3 [16]),
        .I2(sum3[16]),
        .O(\sum3[19]_i_2_n_0 ));
  (* HLUTNM = "lutpair47" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[19]_i_3 
       (.I0(\sr3_reg[63]_3 [15]),
        .I1(lp_r[15]),
        .I2(sum3[15]),
        .O(\sum3[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum3[19]_i_4 
       (.I0(sum3[18]),
        .I1(sum3[19]),
        .O(\sum3[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum3[19]_i_5 
       (.I0(sum3[17]),
        .I1(sum3[18]),
        .O(\sum3[19]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8E71)) 
    \sum3[19]_i_6 
       (.I0(sum3[16]),
        .I1(\sr3_reg[63]_3 [16]),
        .I2(lp_r[16]),
        .I3(sum3[17]),
        .O(\sum3[19]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[19]_i_7 
       (.I0(\sum3[19]_i_3_n_0 ),
        .I1(\sr3_reg[63]_3 [16]),
        .I2(lp_r[16]),
        .I3(sum3[16]),
        .O(\sum3[19]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB0)) 
    \sum3[22]_i_1 
       (.I0(bp_r),
        .I1(bp_v),
        .I2(v2),
        .O(sr3));
  LUT2 #(
    .INIT(4'h9)) 
    \sum3[22]_i_3 
       (.I0(sum3[21]),
        .I1(sum3[22]),
        .O(\sum3[22]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum3[22]_i_4 
       (.I0(sum3[20]),
        .I1(sum3[21]),
        .O(\sum3[22]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum3[22]_i_5 
       (.I0(sum3[19]),
        .I1(sum3[20]),
        .O(\sum3[22]_i_5_n_0 ));
  (* HLUTNM = "lutpair34" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[3]_i_2 
       (.I0(\sr3_reg[63]_3 [2]),
        .I1(lp_r[2]),
        .I2(sum3[2]),
        .O(\sum3[3]_i_2_n_0 ));
  (* HLUTNM = "lutpair33" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[3]_i_3 
       (.I0(\sr3_reg[63]_3 [1]),
        .I1(lp_r[1]),
        .I2(sum3[1]),
        .O(\sum3[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair80" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \sum3[3]_i_4 
       (.I0(lp_r[0]),
        .I1(\sr3_reg[63]_3 [0]),
        .O(\sum3[3]_i_4_n_0 ));
  (* HLUTNM = "lutpair35" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[3]_i_5 
       (.I0(\sr3_reg[63]_3 [3]),
        .I1(lp_r[3]),
        .I2(sum3[3]),
        .I3(\sum3[3]_i_2_n_0 ),
        .O(\sum3[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair34" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[3]_i_6 
       (.I0(\sr3_reg[63]_3 [2]),
        .I1(lp_r[2]),
        .I2(sum3[2]),
        .I3(\sum3[3]_i_3_n_0 ),
        .O(\sum3[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair33" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[3]_i_7 
       (.I0(\sr3_reg[63]_3 [1]),
        .I1(lp_r[1]),
        .I2(sum3[1]),
        .I3(\sum3[3]_i_4_n_0 ),
        .O(\sum3[3]_i_7_n_0 ));
  (* HLUTNM = "lutpair80" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \sum3[3]_i_8 
       (.I0(lp_r[0]),
        .I1(\sr3_reg[63]_3 [0]),
        .I2(sum3[0]),
        .O(\sum3[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair38" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[7]_i_2 
       (.I0(\sr3_reg[63]_3 [6]),
        .I1(lp_r[6]),
        .I2(sum3[6]),
        .O(\sum3[7]_i_2_n_0 ));
  (* HLUTNM = "lutpair37" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[7]_i_3 
       (.I0(\sr3_reg[63]_3 [5]),
        .I1(lp_r[5]),
        .I2(sum3[5]),
        .O(\sum3[7]_i_3_n_0 ));
  (* HLUTNM = "lutpair36" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[7]_i_4 
       (.I0(\sr3_reg[63]_3 [4]),
        .I1(lp_r[4]),
        .I2(sum3[4]),
        .O(\sum3[7]_i_4_n_0 ));
  (* HLUTNM = "lutpair35" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum3[7]_i_5 
       (.I0(\sr3_reg[63]_3 [3]),
        .I1(lp_r[3]),
        .I2(sum3[3]),
        .O(\sum3[7]_i_5_n_0 ));
  (* HLUTNM = "lutpair39" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[7]_i_6 
       (.I0(\sr3_reg[63]_3 [7]),
        .I1(lp_r[7]),
        .I2(sum3[7]),
        .I3(\sum3[7]_i_2_n_0 ),
        .O(\sum3[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair38" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[7]_i_7 
       (.I0(\sr3_reg[63]_3 [6]),
        .I1(lp_r[6]),
        .I2(sum3[6]),
        .I3(\sum3[7]_i_3_n_0 ),
        .O(\sum3[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair37" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[7]_i_8 
       (.I0(\sr3_reg[63]_3 [5]),
        .I1(lp_r[5]),
        .I2(sum3[5]),
        .I3(\sum3[7]_i_4_n_0 ),
        .O(\sum3[7]_i_8_n_0 ));
  (* HLUTNM = "lutpair36" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum3[7]_i_9 
       (.I0(\sr3_reg[63]_3 [4]),
        .I1(lp_r[4]),
        .I2(sum3[4]),
        .I3(\sum3[7]_i_5_n_0 ),
        .O(\sum3[7]_i_9_n_0 ));
  FDRE \sum3_reg[0] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[0]),
        .Q(sum3[0]),
        .R(p_0_in));
  FDRE \sum3_reg[10] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[10]),
        .Q(sum3[10]),
        .R(p_0_in));
  FDRE \sum3_reg[11] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[11]),
        .Q(sum3[11]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum3_reg[11]_i_1 
       (.CI(\sum3_reg[7]_i_1_n_0 ),
        .CO({\sum3_reg[11]_i_1_n_0 ,\sum3_reg[11]_i_1_n_1 ,\sum3_reg[11]_i_1_n_2 ,\sum3_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum3[11]_i_2_n_0 ,\sum3[11]_i_3_n_0 ,\sum3[11]_i_4_n_0 ,\sum3[11]_i_5_n_0 }),
        .O(sum3_new[11:8]),
        .S({\sum3[11]_i_6_n_0 ,\sum3[11]_i_7_n_0 ,\sum3[11]_i_8_n_0 ,\sum3[11]_i_9_n_0 }));
  FDRE \sum3_reg[12] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[12]),
        .Q(sum3[12]),
        .R(p_0_in));
  FDRE \sum3_reg[13] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[13]),
        .Q(sum3[13]),
        .R(p_0_in));
  FDRE \sum3_reg[14] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[14]),
        .Q(sum3[14]),
        .R(p_0_in));
  FDRE \sum3_reg[15] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[15]),
        .Q(sum3[15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum3_reg[15]_i_1 
       (.CI(\sum3_reg[11]_i_1_n_0 ),
        .CO({\sum3_reg[15]_i_1_n_0 ,\sum3_reg[15]_i_1_n_1 ,\sum3_reg[15]_i_1_n_2 ,\sum3_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum3[15]_i_2_n_0 ,\sum3[15]_i_3_n_0 ,\sum3[15]_i_4_n_0 ,\sum3[15]_i_5_n_0 }),
        .O(sum3_new[15:12]),
        .S({\sum3[15]_i_6_n_0 ,\sum3[15]_i_7_n_0 ,\sum3[15]_i_8_n_0 ,\sum3[15]_i_9_n_0 }));
  FDRE \sum3_reg[16] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[16]),
        .Q(sum3[16]),
        .R(p_0_in));
  FDRE \sum3_reg[17] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[17]),
        .Q(sum3[17]),
        .R(p_0_in));
  FDRE \sum3_reg[18] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[18]),
        .Q(sum3[18]),
        .R(p_0_in));
  FDRE \sum3_reg[19] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[19]),
        .Q(sum3[19]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum3_reg[19]_i_1 
       (.CI(\sum3_reg[15]_i_1_n_0 ),
        .CO({\sum3_reg[19]_i_1_n_0 ,\sum3_reg[19]_i_1_n_1 ,\sum3_reg[19]_i_1_n_2 ,\sum3_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({sum3[18:17],\sum3[19]_i_2_n_0 ,\sum3[19]_i_3_n_0 }),
        .O(sum3_new[19:16]),
        .S({\sum3[19]_i_4_n_0 ,\sum3[19]_i_5_n_0 ,\sum3[19]_i_6_n_0 ,\sum3[19]_i_7_n_0 }));
  FDRE \sum3_reg[1] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[1]),
        .Q(sum3[1]),
        .R(p_0_in));
  FDRE \sum3_reg[20] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[20]),
        .Q(sum3[20]),
        .R(p_0_in));
  FDRE \sum3_reg[21] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[21]),
        .Q(sum3[21]),
        .R(p_0_in));
  FDRE \sum3_reg[22] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[22]),
        .Q(sum3[22]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum3_reg[22]_i_2 
       (.CI(\sum3_reg[19]_i_1_n_0 ),
        .CO({\NLW_sum3_reg[22]_i_2_CO_UNCONNECTED [3:2],\sum3_reg[22]_i_2_n_2 ,\sum3_reg[22]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,sum3[20:19]}),
        .O({\NLW_sum3_reg[22]_i_2_O_UNCONNECTED [3],sum3_new[22:20]}),
        .S({1'b0,\sum3[22]_i_3_n_0 ,\sum3[22]_i_4_n_0 ,\sum3[22]_i_5_n_0 }));
  FDRE \sum3_reg[2] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[2]),
        .Q(sum3[2]),
        .R(p_0_in));
  FDRE \sum3_reg[3] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[3]),
        .Q(sum3[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum3_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\sum3_reg[3]_i_1_n_0 ,\sum3_reg[3]_i_1_n_1 ,\sum3_reg[3]_i_1_n_2 ,\sum3_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum3[3]_i_2_n_0 ,\sum3[3]_i_3_n_0 ,\sum3[3]_i_4_n_0 ,sum3[0]}),
        .O(sum3_new[3:0]),
        .S({\sum3[3]_i_5_n_0 ,\sum3[3]_i_6_n_0 ,\sum3[3]_i_7_n_0 ,\sum3[3]_i_8_n_0 }));
  FDRE \sum3_reg[4] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[4]),
        .Q(sum3[4]),
        .R(p_0_in));
  FDRE \sum3_reg[5] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[5]),
        .Q(sum3[5]),
        .R(p_0_in));
  FDRE \sum3_reg[6] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[6]),
        .Q(sum3[6]),
        .R(p_0_in));
  FDRE \sum3_reg[7] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[7]),
        .Q(sum3[7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum3_reg[7]_i_1 
       (.CI(\sum3_reg[3]_i_1_n_0 ),
        .CO({\sum3_reg[7]_i_1_n_0 ,\sum3_reg[7]_i_1_n_1 ,\sum3_reg[7]_i_1_n_2 ,\sum3_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum3[7]_i_2_n_0 ,\sum3[7]_i_3_n_0 ,\sum3[7]_i_4_n_0 ,\sum3[7]_i_5_n_0 }),
        .O(sum3_new[7:4]),
        .S({\sum3[7]_i_6_n_0 ,\sum3[7]_i_7_n_0 ,\sum3[7]_i_8_n_0 ,\sum3[7]_i_9_n_0 }));
  FDRE \sum3_reg[8] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[8]),
        .Q(sum3[8]),
        .R(p_0_in));
  FDRE \sum3_reg[9] 
       (.C(aclk),
        .CE(sr3),
        .D(sum3_new[9]),
        .Q(sum3[9]),
        .R(p_0_in));
  FDRE v1_reg
       (.C(aclk),
        .CE(last3_reg_1),
        .D(s_axis_tvalid),
        .Q(v1),
        .R(p_0_in));
  FDRE v2_reg
       (.C(aclk),
        .CE(last3_reg_1),
        .D(v1),
        .Q(v2),
        .R(p_0_in));
  FDRE v3_reg
       (.C(aclk),
        .CE(last3_reg_1),
        .D(v2),
        .Q(bp_v),
        .R(p_0_in));
endmodule

(* ORIG_REF_NAME = "ecg_classifier" *) 
module ecg_system_ecg_pt_chain_1_0_ecg_classifier
   (m_axis_tlast,
    busy_reg_0,
    m_axis_tvalid_reg_0,
    v1_reg,
    sel,
    sr1,
    bp_r,
    v3_reg,
    v2_reg,
    sr,
    v1_reg_0,
    last1_reg,
    v1_reg_1,
    CO,
    Q,
    m_axis_tdata,
    sq_r,
    E,
    p_0_in,
    aclk,
    det_l,
    mwi_v,
    m_axis_tready,
    det_v,
    \learn_count_reg[0] ,
    bp_v,
    s_axis_tvalid,
    m_axis_tvalid,
    mwi_l,
    peak,
    aresetn,
    \pending_class_reg[0]_0 ,
    D,
    m_axis_tvalid_reg_1,
    \pending_mwi_reg[19]_0 ,
    v1);
  output m_axis_tlast;
  output busy_reg_0;
  output m_axis_tvalid_reg_0;
  output v1_reg;
  output sel;
  output [0:0]sr1;
  output bp_r;
  output v3_reg;
  output v2_reg;
  output [0:0]sr;
  output v1_reg_0;
  output last1_reg;
  output v1_reg_1;
  output [0:0]CO;
  output [19:0]Q;
  output [31:0]m_axis_tdata;
  output [0:0]sq_r;
  output [0:0]E;
  input p_0_in;
  input aclk;
  input det_l;
  input mwi_v;
  input m_axis_tready;
  input det_v;
  input \learn_count_reg[0] ;
  input bp_v;
  input s_axis_tvalid;
  input m_axis_tvalid;
  input mwi_l;
  input peak;
  input aresetn;
  input \pending_class_reg[0]_0 ;
  input [19:0]D;
  input m_axis_tvalid_reg_1;
  input [19:0]\pending_mwi_reg[19]_0 ;
  input v1;

  wire [0:0]CO;
  wire [19:0]D;
  wire [0:0]E;
  wire [19:0]Q;
  wire aclk;
  wire aresetn;
  wire bp_r;
  wire bp_v;
  wire [8:0]bpm_r;
  wire \bpm_r[0]_i_1_n_0 ;
  wire \bpm_r[1]_i_1_n_0 ;
  wire \bpm_r[2]_i_1_n_0 ;
  wire \bpm_r[3]_i_1_n_0 ;
  wire \bpm_r[4]_i_1_n_0 ;
  wire \bpm_r[5]_i_1_n_0 ;
  wire \bpm_r[6]_i_1_n_0 ;
  wire \bpm_r[7]_i_1_n_0 ;
  wire \bpm_r[8]_i_2_n_0 ;
  wire busy_i_1_n_0;
  wire busy_reg_0;
  wire [1:0]class_next;
  wire [0:0]class_r;
  wire \class_r_reg_n_0_[0] ;
  wire \class_r_reg_n_0_[1] ;
  wire det_l;
  wire det_v;
  wire \dividend[10]_i_1_n_0 ;
  wire \dividend[12]_i_1_n_0 ;
  wire \dividend[14]_i_1_n_0 ;
  wire \dividend[14]_i_2_n_0 ;
  wire \dividend[6]_i_1_n_0 ;
  wire \dividend_reg_n_0_[10] ;
  wire \dividend_reg_n_0_[11] ;
  wire \dividend_reg_n_0_[12] ;
  wire \dividend_reg_n_0_[13] ;
  wire \dividend_reg_n_0_[5] ;
  wire \dividend_reg_n_0_[6] ;
  wire \dividend_reg_n_0_[7] ;
  wire \dividend_reg_n_0_[8] ;
  wire \dividend_reg_n_0_[9] ;
  wire \divisor[31]_i_1_n_0 ;
  wire \divisor[31]_i_2_n_0 ;
  wire \divisor[31]_i_3_n_0 ;
  wire \divisor[31]_i_4_n_0 ;
  wire \divisor[31]_i_5_n_0 ;
  wire \divisor[31]_i_6_n_0 ;
  wire \divisor[31]_i_7_n_0 ;
  wire \divisor[31]_i_8_n_0 ;
  wire \divisor[31]_i_9_n_0 ;
  wire [31:0]divisor__0;
  wire have_beat_reg_n_0;
  wire last1_reg;
  wire \learn_count_reg[0] ;
  wire [31:0]m_axis_tdata;
  wire \m_axis_tdata[28]_i_2_n_0 ;
  wire \m_axis_tdata[31]_i_2_n_0 ;
  wire m_axis_tlast;
  wire m_axis_tlast_i_1__0_n_0;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire m_axis_tvalid_i_1__0_n_0;
  wire m_axis_tvalid_reg_0;
  wire m_axis_tvalid_reg_1;
  wire mwi_l;
  wire mwi_v;
  wire p_0_in;
  wire [31:0]p_0_in_0;
  wire [3:1]p_0_in__0;
  wire [30:20]p_2_in;
  wire peak;
  wire [1:0]pending_class;
  wire \pending_class[0]_i_2_n_0 ;
  wire \pending_class[1]_i_10_n_0 ;
  wire \pending_class[1]_i_11_n_0 ;
  wire \pending_class[1]_i_14_n_0 ;
  wire \pending_class[1]_i_15_n_0 ;
  wire \pending_class[1]_i_16_n_0 ;
  wire \pending_class[1]_i_17_n_0 ;
  wire \pending_class[1]_i_18_n_0 ;
  wire \pending_class[1]_i_19_n_0 ;
  wire \pending_class[1]_i_20_n_0 ;
  wire \pending_class[1]_i_21_n_0 ;
  wire \pending_class[1]_i_23_n_0 ;
  wire \pending_class[1]_i_24_n_0 ;
  wire \pending_class[1]_i_25_n_0 ;
  wire \pending_class[1]_i_26_n_0 ;
  wire \pending_class[1]_i_27_n_0 ;
  wire \pending_class[1]_i_28_n_0 ;
  wire \pending_class[1]_i_29_n_0 ;
  wire \pending_class[1]_i_2_n_0 ;
  wire \pending_class[1]_i_30_n_0 ;
  wire \pending_class[1]_i_32_n_0 ;
  wire \pending_class[1]_i_33_n_0 ;
  wire \pending_class[1]_i_34_n_0 ;
  wire \pending_class[1]_i_35_n_0 ;
  wire \pending_class[1]_i_36_n_0 ;
  wire \pending_class[1]_i_37_n_0 ;
  wire \pending_class[1]_i_38_n_0 ;
  wire \pending_class[1]_i_39_n_0 ;
  wire \pending_class[1]_i_41_n_0 ;
  wire \pending_class[1]_i_42_n_0 ;
  wire \pending_class[1]_i_43_n_0 ;
  wire \pending_class[1]_i_44_n_0 ;
  wire \pending_class[1]_i_45_n_0 ;
  wire \pending_class[1]_i_46_n_0 ;
  wire \pending_class[1]_i_47_n_0 ;
  wire \pending_class[1]_i_48_n_0 ;
  wire \pending_class[1]_i_50_n_0 ;
  wire \pending_class[1]_i_51_n_0 ;
  wire \pending_class[1]_i_52_n_0 ;
  wire \pending_class[1]_i_53_n_0 ;
  wire \pending_class[1]_i_54_n_0 ;
  wire \pending_class[1]_i_55_n_0 ;
  wire \pending_class[1]_i_56_n_0 ;
  wire \pending_class[1]_i_57_n_0 ;
  wire \pending_class[1]_i_59_n_0 ;
  wire \pending_class[1]_i_60_n_0 ;
  wire \pending_class[1]_i_61_n_0 ;
  wire \pending_class[1]_i_62_n_0 ;
  wire \pending_class[1]_i_63_n_0 ;
  wire \pending_class[1]_i_64_n_0 ;
  wire \pending_class[1]_i_65_n_0 ;
  wire \pending_class[1]_i_66_n_0 ;
  wire \pending_class[1]_i_68_n_0 ;
  wire \pending_class[1]_i_69_n_0 ;
  wire \pending_class[1]_i_70_n_0 ;
  wire \pending_class[1]_i_71_n_0 ;
  wire \pending_class[1]_i_72_n_0 ;
  wire \pending_class[1]_i_73_n_0 ;
  wire \pending_class[1]_i_74_n_0 ;
  wire \pending_class[1]_i_75_n_0 ;
  wire \pending_class[1]_i_76_n_0 ;
  wire \pending_class[1]_i_77_n_0 ;
  wire \pending_class[1]_i_78_n_0 ;
  wire \pending_class[1]_i_79_n_0 ;
  wire \pending_class[1]_i_80_n_0 ;
  wire \pending_class[1]_i_81_n_0 ;
  wire \pending_class[1]_i_82_n_0 ;
  wire \pending_class[1]_i_8_n_0 ;
  wire \pending_class[1]_i_9_n_0 ;
  wire \pending_class_reg[0]_0 ;
  wire \pending_class_reg[1]_i_13_n_0 ;
  wire \pending_class_reg[1]_i_13_n_1 ;
  wire \pending_class_reg[1]_i_13_n_2 ;
  wire \pending_class_reg[1]_i_13_n_3 ;
  wire \pending_class_reg[1]_i_22_n_0 ;
  wire \pending_class_reg[1]_i_22_n_1 ;
  wire \pending_class_reg[1]_i_22_n_2 ;
  wire \pending_class_reg[1]_i_22_n_3 ;
  wire \pending_class_reg[1]_i_31_n_0 ;
  wire \pending_class_reg[1]_i_31_n_1 ;
  wire \pending_class_reg[1]_i_31_n_2 ;
  wire \pending_class_reg[1]_i_31_n_3 ;
  wire \pending_class_reg[1]_i_40_n_0 ;
  wire \pending_class_reg[1]_i_40_n_1 ;
  wire \pending_class_reg[1]_i_40_n_2 ;
  wire \pending_class_reg[1]_i_40_n_3 ;
  wire \pending_class_reg[1]_i_49_n_0 ;
  wire \pending_class_reg[1]_i_49_n_1 ;
  wire \pending_class_reg[1]_i_49_n_2 ;
  wire \pending_class_reg[1]_i_49_n_3 ;
  wire \pending_class_reg[1]_i_4_n_3 ;
  wire \pending_class_reg[1]_i_58_n_0 ;
  wire \pending_class_reg[1]_i_58_n_1 ;
  wire \pending_class_reg[1]_i_58_n_2 ;
  wire \pending_class_reg[1]_i_58_n_3 ;
  wire \pending_class_reg[1]_i_67_n_0 ;
  wire \pending_class_reg[1]_i_67_n_1 ;
  wire \pending_class_reg[1]_i_67_n_2 ;
  wire \pending_class_reg[1]_i_67_n_3 ;
  wire \pending_class_reg[1]_i_7_n_0 ;
  wire \pending_class_reg[1]_i_7_n_1 ;
  wire \pending_class_reg[1]_i_7_n_2 ;
  wire \pending_class_reg[1]_i_7_n_3 ;
  wire pending_last;
  wire [19:0]\pending_mwi_reg[19]_0 ;
  wire [13:0]quotient;
  wire \quotient[0]_i_10_n_0 ;
  wire \quotient[0]_i_11_n_0 ;
  wire \quotient[0]_i_12_n_0 ;
  wire \quotient[0]_i_14_n_0 ;
  wire \quotient[0]_i_15_n_0 ;
  wire \quotient[0]_i_16_n_0 ;
  wire \quotient[0]_i_17_n_0 ;
  wire \quotient[0]_i_18_n_0 ;
  wire \quotient[0]_i_19_n_0 ;
  wire \quotient[0]_i_20_n_0 ;
  wire \quotient[0]_i_21_n_0 ;
  wire \quotient[0]_i_23_n_0 ;
  wire \quotient[0]_i_24_n_0 ;
  wire \quotient[0]_i_25_n_0 ;
  wire \quotient[0]_i_26_n_0 ;
  wire \quotient[0]_i_27_n_0 ;
  wire \quotient[0]_i_28_n_0 ;
  wire \quotient[0]_i_29_n_0 ;
  wire \quotient[0]_i_30_n_0 ;
  wire \quotient[0]_i_31_n_0 ;
  wire \quotient[0]_i_32_n_0 ;
  wire \quotient[0]_i_33_n_0 ;
  wire \quotient[0]_i_34_n_0 ;
  wire \quotient[0]_i_35_n_0 ;
  wire \quotient[0]_i_36_n_0 ;
  wire \quotient[0]_i_37_n_0 ;
  wire \quotient[0]_i_38_n_0 ;
  wire \quotient[0]_i_3_n_0 ;
  wire \quotient[0]_i_5_n_0 ;
  wire \quotient[0]_i_6_n_0 ;
  wire \quotient[0]_i_7_n_0 ;
  wire \quotient[0]_i_8_n_0 ;
  wire \quotient[0]_i_9_n_0 ;
  wire \quotient_reg[0]_i_13_n_0 ;
  wire \quotient_reg[0]_i_13_n_1 ;
  wire \quotient_reg[0]_i_13_n_2 ;
  wire \quotient_reg[0]_i_13_n_3 ;
  wire \quotient_reg[0]_i_22_n_0 ;
  wire \quotient_reg[0]_i_22_n_1 ;
  wire \quotient_reg[0]_i_22_n_2 ;
  wire \quotient_reg[0]_i_22_n_3 ;
  wire \quotient_reg[0]_i_2_n_0 ;
  wire \quotient_reg[0]_i_2_n_1 ;
  wire \quotient_reg[0]_i_2_n_2 ;
  wire \quotient_reg[0]_i_2_n_3 ;
  wire \quotient_reg[0]_i_4_n_0 ;
  wire \quotient_reg[0]_i_4_n_1 ;
  wire \quotient_reg[0]_i_4_n_2 ;
  wire \quotient_reg[0]_i_4_n_3 ;
  wire [0:0]remainder_r;
  wire [31:0]remainder_r1;
  wire \remainder_r[0]_i_1_n_0 ;
  wire \remainder_r[10]_i_1_n_0 ;
  wire \remainder_r[11]_i_1_n_0 ;
  wire \remainder_r[11]_i_3_n_0 ;
  wire \remainder_r[11]_i_4_n_0 ;
  wire \remainder_r[11]_i_5_n_0 ;
  wire \remainder_r[11]_i_6_n_0 ;
  wire \remainder_r[12]_i_1_n_0 ;
  wire \remainder_r[13]_i_1_n_0 ;
  wire \remainder_r[14]_i_1_n_0 ;
  wire \remainder_r[15]_i_1_n_0 ;
  wire \remainder_r[15]_i_3_n_0 ;
  wire \remainder_r[15]_i_4_n_0 ;
  wire \remainder_r[15]_i_5_n_0 ;
  wire \remainder_r[15]_i_6_n_0 ;
  wire \remainder_r[16]_i_1_n_0 ;
  wire \remainder_r[17]_i_1_n_0 ;
  wire \remainder_r[18]_i_1_n_0 ;
  wire \remainder_r[19]_i_1_n_0 ;
  wire \remainder_r[19]_i_3_n_0 ;
  wire \remainder_r[19]_i_4_n_0 ;
  wire \remainder_r[19]_i_5_n_0 ;
  wire \remainder_r[19]_i_6_n_0 ;
  wire \remainder_r[1]_i_1_n_0 ;
  wire \remainder_r[20]_i_1_n_0 ;
  wire \remainder_r[21]_i_1_n_0 ;
  wire \remainder_r[22]_i_1_n_0 ;
  wire \remainder_r[23]_i_1_n_0 ;
  wire \remainder_r[23]_i_3_n_0 ;
  wire \remainder_r[23]_i_4_n_0 ;
  wire \remainder_r[23]_i_5_n_0 ;
  wire \remainder_r[23]_i_6_n_0 ;
  wire \remainder_r[24]_i_1_n_0 ;
  wire \remainder_r[25]_i_1_n_0 ;
  wire \remainder_r[26]_i_1_n_0 ;
  wire \remainder_r[27]_i_1_n_0 ;
  wire \remainder_r[27]_i_3_n_0 ;
  wire \remainder_r[27]_i_4_n_0 ;
  wire \remainder_r[27]_i_5_n_0 ;
  wire \remainder_r[27]_i_6_n_0 ;
  wire \remainder_r[28]_i_1_n_0 ;
  wire \remainder_r[29]_i_1_n_0 ;
  wire \remainder_r[2]_i_1_n_0 ;
  wire \remainder_r[30]_i_1_n_0 ;
  wire \remainder_r[31]_i_1_n_0 ;
  wire \remainder_r[31]_i_3_n_0 ;
  wire \remainder_r[31]_i_4_n_0 ;
  wire \remainder_r[31]_i_5_n_0 ;
  wire \remainder_r[31]_i_6_n_0 ;
  wire \remainder_r[3]_i_1_n_0 ;
  wire \remainder_r[3]_i_3_n_0 ;
  wire \remainder_r[3]_i_4_n_0 ;
  wire \remainder_r[3]_i_5_n_0 ;
  wire \remainder_r[3]_i_6_n_0 ;
  wire \remainder_r[4]_i_1_n_0 ;
  wire \remainder_r[5]_i_1_n_0 ;
  wire \remainder_r[6]_i_1_n_0 ;
  wire \remainder_r[7]_i_1_n_0 ;
  wire \remainder_r[7]_i_3_n_0 ;
  wire \remainder_r[7]_i_4_n_0 ;
  wire \remainder_r[7]_i_5_n_0 ;
  wire \remainder_r[7]_i_6_n_0 ;
  wire \remainder_r[8]_i_1_n_0 ;
  wire \remainder_r[9]_i_1_n_0 ;
  wire \remainder_r_reg[11]_i_2_n_0 ;
  wire \remainder_r_reg[11]_i_2_n_1 ;
  wire \remainder_r_reg[11]_i_2_n_2 ;
  wire \remainder_r_reg[11]_i_2_n_3 ;
  wire \remainder_r_reg[15]_i_2_n_0 ;
  wire \remainder_r_reg[15]_i_2_n_1 ;
  wire \remainder_r_reg[15]_i_2_n_2 ;
  wire \remainder_r_reg[15]_i_2_n_3 ;
  wire \remainder_r_reg[19]_i_2_n_0 ;
  wire \remainder_r_reg[19]_i_2_n_1 ;
  wire \remainder_r_reg[19]_i_2_n_2 ;
  wire \remainder_r_reg[19]_i_2_n_3 ;
  wire \remainder_r_reg[23]_i_2_n_0 ;
  wire \remainder_r_reg[23]_i_2_n_1 ;
  wire \remainder_r_reg[23]_i_2_n_2 ;
  wire \remainder_r_reg[23]_i_2_n_3 ;
  wire \remainder_r_reg[27]_i_2_n_0 ;
  wire \remainder_r_reg[27]_i_2_n_1 ;
  wire \remainder_r_reg[27]_i_2_n_2 ;
  wire \remainder_r_reg[27]_i_2_n_3 ;
  wire \remainder_r_reg[31]_i_2_n_1 ;
  wire \remainder_r_reg[31]_i_2_n_2 ;
  wire \remainder_r_reg[31]_i_2_n_3 ;
  wire \remainder_r_reg[3]_i_2_n_0 ;
  wire \remainder_r_reg[3]_i_2_n_1 ;
  wire \remainder_r_reg[3]_i_2_n_2 ;
  wire \remainder_r_reg[3]_i_2_n_3 ;
  wire \remainder_r_reg[7]_i_2_n_0 ;
  wire \remainder_r_reg[7]_i_2_n_1 ;
  wire \remainder_r_reg[7]_i_2_n_2 ;
  wire \remainder_r_reg[7]_i_2_n_3 ;
  wire [0:0]rr_count;
  wire \rr_count[0]_i_10_n_0 ;
  wire \rr_count[0]_i_11_n_0 ;
  wire \rr_count[0]_i_12_n_0 ;
  wire \rr_count[0]_i_3_n_0 ;
  wire \rr_count[0]_i_4_n_0 ;
  wire \rr_count[0]_i_5_n_0 ;
  wire \rr_count[0]_i_6_n_0 ;
  wire \rr_count[0]_i_7_n_0 ;
  wire \rr_count[0]_i_8_n_0 ;
  wire \rr_count[0]_i_9_n_0 ;
  wire [31:0]rr_count_reg;
  wire \rr_count_reg[0]_i_2_n_0 ;
  wire \rr_count_reg[0]_i_2_n_1 ;
  wire \rr_count_reg[0]_i_2_n_2 ;
  wire \rr_count_reg[0]_i_2_n_3 ;
  wire \rr_count_reg[0]_i_2_n_4 ;
  wire \rr_count_reg[0]_i_2_n_5 ;
  wire \rr_count_reg[0]_i_2_n_6 ;
  wire \rr_count_reg[0]_i_2_n_7 ;
  wire \rr_count_reg[12]_i_1_n_0 ;
  wire \rr_count_reg[12]_i_1_n_1 ;
  wire \rr_count_reg[12]_i_1_n_2 ;
  wire \rr_count_reg[12]_i_1_n_3 ;
  wire \rr_count_reg[12]_i_1_n_4 ;
  wire \rr_count_reg[12]_i_1_n_5 ;
  wire \rr_count_reg[12]_i_1_n_6 ;
  wire \rr_count_reg[12]_i_1_n_7 ;
  wire \rr_count_reg[16]_i_1_n_0 ;
  wire \rr_count_reg[16]_i_1_n_1 ;
  wire \rr_count_reg[16]_i_1_n_2 ;
  wire \rr_count_reg[16]_i_1_n_3 ;
  wire \rr_count_reg[16]_i_1_n_4 ;
  wire \rr_count_reg[16]_i_1_n_5 ;
  wire \rr_count_reg[16]_i_1_n_6 ;
  wire \rr_count_reg[16]_i_1_n_7 ;
  wire \rr_count_reg[20]_i_1_n_0 ;
  wire \rr_count_reg[20]_i_1_n_1 ;
  wire \rr_count_reg[20]_i_1_n_2 ;
  wire \rr_count_reg[20]_i_1_n_3 ;
  wire \rr_count_reg[20]_i_1_n_4 ;
  wire \rr_count_reg[20]_i_1_n_5 ;
  wire \rr_count_reg[20]_i_1_n_6 ;
  wire \rr_count_reg[20]_i_1_n_7 ;
  wire \rr_count_reg[24]_i_1_n_0 ;
  wire \rr_count_reg[24]_i_1_n_1 ;
  wire \rr_count_reg[24]_i_1_n_2 ;
  wire \rr_count_reg[24]_i_1_n_3 ;
  wire \rr_count_reg[24]_i_1_n_4 ;
  wire \rr_count_reg[24]_i_1_n_5 ;
  wire \rr_count_reg[24]_i_1_n_6 ;
  wire \rr_count_reg[24]_i_1_n_7 ;
  wire \rr_count_reg[28]_i_1_n_1 ;
  wire \rr_count_reg[28]_i_1_n_2 ;
  wire \rr_count_reg[28]_i_1_n_3 ;
  wire \rr_count_reg[28]_i_1_n_4 ;
  wire \rr_count_reg[28]_i_1_n_5 ;
  wire \rr_count_reg[28]_i_1_n_6 ;
  wire \rr_count_reg[28]_i_1_n_7 ;
  wire \rr_count_reg[4]_i_1_n_0 ;
  wire \rr_count_reg[4]_i_1_n_1 ;
  wire \rr_count_reg[4]_i_1_n_2 ;
  wire \rr_count_reg[4]_i_1_n_3 ;
  wire \rr_count_reg[4]_i_1_n_4 ;
  wire \rr_count_reg[4]_i_1_n_5 ;
  wire \rr_count_reg[4]_i_1_n_6 ;
  wire \rr_count_reg[4]_i_1_n_7 ;
  wire \rr_count_reg[8]_i_1_n_0 ;
  wire \rr_count_reg[8]_i_1_n_1 ;
  wire \rr_count_reg[8]_i_1_n_2 ;
  wire \rr_count_reg[8]_i_1_n_3 ;
  wire \rr_count_reg[8]_i_1_n_4 ;
  wire \rr_count_reg[8]_i_1_n_5 ;
  wire \rr_count_reg[8]_i_1_n_6 ;
  wire \rr_count_reg[8]_i_1_n_7 ;
  wire [0:0]rr_hist;
  wire \rr_hist_reg[5][0]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][10]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][12]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][13]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][14]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][16]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][17]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][18]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][1]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][20]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][21]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][22]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][24]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][25]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][26]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][28]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][29]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][2]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][30]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_3_n_0 ;
  wire \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][4]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][5]_srl6____inst_u_cls_rr_hist_reg_s_136_n_0 ;
  wire \rr_hist_reg[5][6]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ;
  wire \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ;
  wire \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ;
  wire \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 ;
  wire \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[5][8]_srl6____inst_u_cls_rr_hist_reg_s_136_n_0 ;
  wire \rr_hist_reg[5][9]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ;
  wire \rr_hist_reg[6][0]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][10]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][11]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][12]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][13]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][14]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][15]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][16]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][17]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][18]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][19]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][1]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][20]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][21]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][22]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][23]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][24]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][25]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][26]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][27]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][28]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][29]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][2]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][30]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][31]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][3]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][4]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][5]_inst_u_cls_rr_hist_reg_s_137_n_0 ;
  wire \rr_hist_reg[6][6]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][7]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire \rr_hist_reg[6][8]_inst_u_cls_rr_hist_reg_s_137_n_0 ;
  wire \rr_hist_reg[6][9]_inst_u_cls_rr_hist_reg_r_131_n_0 ;
  wire [31:0]\rr_hist_reg[7]_5 ;
  wire rr_hist_reg_gate__0_n_0;
  wire rr_hist_reg_gate__10_n_0;
  wire rr_hist_reg_gate__11_n_0;
  wire rr_hist_reg_gate__12_n_0;
  wire rr_hist_reg_gate__13_n_0;
  wire rr_hist_reg_gate__14_n_0;
  wire rr_hist_reg_gate__15_n_0;
  wire rr_hist_reg_gate__16_n_0;
  wire rr_hist_reg_gate__17_n_0;
  wire rr_hist_reg_gate__18_n_0;
  wire rr_hist_reg_gate__19_n_0;
  wire rr_hist_reg_gate__1_n_0;
  wire rr_hist_reg_gate__20_n_0;
  wire rr_hist_reg_gate__21_n_0;
  wire rr_hist_reg_gate__22_n_0;
  wire rr_hist_reg_gate__23_n_0;
  wire rr_hist_reg_gate__24_n_0;
  wire rr_hist_reg_gate__25_n_0;
  wire rr_hist_reg_gate__26_n_0;
  wire rr_hist_reg_gate__27_n_0;
  wire rr_hist_reg_gate__28_n_0;
  wire rr_hist_reg_gate__29_n_0;
  wire rr_hist_reg_gate__2_n_0;
  wire rr_hist_reg_gate__30_n_0;
  wire rr_hist_reg_gate__3_n_0;
  wire rr_hist_reg_gate__4_n_0;
  wire rr_hist_reg_gate__5_n_0;
  wire rr_hist_reg_gate__6_n_0;
  wire rr_hist_reg_gate__7_n_0;
  wire rr_hist_reg_gate__8_n_0;
  wire rr_hist_reg_gate__9_n_0;
  wire rr_hist_reg_gate_n_0;
  wire rr_hist_reg_r_126_n_0;
  wire rr_hist_reg_r_127_n_0;
  wire rr_hist_reg_r_128_n_0;
  wire rr_hist_reg_r_129_n_0;
  wire rr_hist_reg_r_130_n_0;
  wire rr_hist_reg_r_131_n_0;
  wire rr_hist_reg_r_n_0;
  wire rr_hist_reg_s_132_n_0;
  wire rr_hist_reg_s_133_n_0;
  wire rr_hist_reg_s_134_n_0;
  wire rr_hist_reg_s_135_n_0;
  wire rr_hist_reg_s_136_n_0;
  wire rr_hist_reg_s_137_n_0;
  wire rr_hist_reg_s_n_0;
  wire [31:0]rr_now0;
  wire [34:0]rr_sum;
  wire \rr_sum[11]_i_10_n_0 ;
  wire \rr_sum[11]_i_11_n_0 ;
  wire \rr_sum[11]_i_12_n_0 ;
  wire \rr_sum[11]_i_2_n_0 ;
  wire \rr_sum[11]_i_3_n_0 ;
  wire \rr_sum[11]_i_4_n_0 ;
  wire \rr_sum[11]_i_5_n_0 ;
  wire \rr_sum[11]_i_6_n_0 ;
  wire \rr_sum[11]_i_7_n_0 ;
  wire \rr_sum[11]_i_8_n_0 ;
  wire \rr_sum[11]_i_9_n_0 ;
  wire \rr_sum[15]_i_10_n_0 ;
  wire \rr_sum[15]_i_11_n_0 ;
  wire \rr_sum[15]_i_12_n_0 ;
  wire \rr_sum[15]_i_13_n_0 ;
  wire \rr_sum[15]_i_2_n_0 ;
  wire \rr_sum[15]_i_3_n_0 ;
  wire \rr_sum[15]_i_4_n_0 ;
  wire \rr_sum[15]_i_5_n_0 ;
  wire \rr_sum[15]_i_6_n_0 ;
  wire \rr_sum[15]_i_7_n_0 ;
  wire \rr_sum[15]_i_8_n_0 ;
  wire \rr_sum[15]_i_9_n_0 ;
  wire \rr_sum[19]_i_10_n_0 ;
  wire \rr_sum[19]_i_11_n_0 ;
  wire \rr_sum[19]_i_12_n_0 ;
  wire \rr_sum[19]_i_13_n_0 ;
  wire \rr_sum[19]_i_2_n_0 ;
  wire \rr_sum[19]_i_3_n_0 ;
  wire \rr_sum[19]_i_4_n_0 ;
  wire \rr_sum[19]_i_5_n_0 ;
  wire \rr_sum[19]_i_6_n_0 ;
  wire \rr_sum[19]_i_7_n_0 ;
  wire \rr_sum[19]_i_8_n_0 ;
  wire \rr_sum[19]_i_9_n_0 ;
  wire \rr_sum[23]_i_10_n_0 ;
  wire \rr_sum[23]_i_11_n_0 ;
  wire \rr_sum[23]_i_12_n_0 ;
  wire \rr_sum[23]_i_13_n_0 ;
  wire \rr_sum[23]_i_2_n_0 ;
  wire \rr_sum[23]_i_3_n_0 ;
  wire \rr_sum[23]_i_4_n_0 ;
  wire \rr_sum[23]_i_5_n_0 ;
  wire \rr_sum[23]_i_6_n_0 ;
  wire \rr_sum[23]_i_7_n_0 ;
  wire \rr_sum[23]_i_8_n_0 ;
  wire \rr_sum[23]_i_9_n_0 ;
  wire \rr_sum[27]_i_10_n_0 ;
  wire \rr_sum[27]_i_11_n_0 ;
  wire \rr_sum[27]_i_12_n_0 ;
  wire \rr_sum[27]_i_13_n_0 ;
  wire \rr_sum[27]_i_2_n_0 ;
  wire \rr_sum[27]_i_3_n_0 ;
  wire \rr_sum[27]_i_4_n_0 ;
  wire \rr_sum[27]_i_5_n_0 ;
  wire \rr_sum[27]_i_6_n_0 ;
  wire \rr_sum[27]_i_7_n_0 ;
  wire \rr_sum[27]_i_8_n_0 ;
  wire \rr_sum[27]_i_9_n_0 ;
  wire \rr_sum[31]_i_10_n_0 ;
  wire \rr_sum[31]_i_11_n_0 ;
  wire \rr_sum[31]_i_12_n_0 ;
  wire \rr_sum[31]_i_13_n_0 ;
  wire \rr_sum[31]_i_14_n_0 ;
  wire \rr_sum[31]_i_2_n_0 ;
  wire \rr_sum[31]_i_3_n_0 ;
  wire \rr_sum[31]_i_4_n_0 ;
  wire \rr_sum[31]_i_5_n_0 ;
  wire \rr_sum[31]_i_6_n_0 ;
  wire \rr_sum[31]_i_7_n_0 ;
  wire \rr_sum[31]_i_8_n_0 ;
  wire \rr_sum[31]_i_9_n_0 ;
  wire \rr_sum[34]_i_2_n_0 ;
  wire \rr_sum[34]_i_3_n_0 ;
  wire \rr_sum[34]_i_4_n_0 ;
  wire \rr_sum[34]_i_5_n_0 ;
  wire \rr_sum[3]_i_10_n_0 ;
  wire \rr_sum[3]_i_2_n_0 ;
  wire \rr_sum[3]_i_3_n_0 ;
  wire \rr_sum[3]_i_4_n_0 ;
  wire \rr_sum[3]_i_5_n_0 ;
  wire \rr_sum[3]_i_6_n_0 ;
  wire \rr_sum[3]_i_7_n_0 ;
  wire \rr_sum[3]_i_8_n_0 ;
  wire \rr_sum[3]_i_9_n_0 ;
  wire \rr_sum[7]_i_10_n_0 ;
  wire \rr_sum[7]_i_11_n_0 ;
  wire \rr_sum[7]_i_12_n_0 ;
  wire \rr_sum[7]_i_2_n_0 ;
  wire \rr_sum[7]_i_3_n_0 ;
  wire \rr_sum[7]_i_4_n_0 ;
  wire \rr_sum[7]_i_5_n_0 ;
  wire \rr_sum[7]_i_6_n_0 ;
  wire \rr_sum[7]_i_7_n_0 ;
  wire \rr_sum[7]_i_8_n_0 ;
  wire \rr_sum[7]_i_9_n_0 ;
  wire \rr_sum_reg[11]_i_1_n_0 ;
  wire \rr_sum_reg[11]_i_1_n_1 ;
  wire \rr_sum_reg[11]_i_1_n_2 ;
  wire \rr_sum_reg[11]_i_1_n_3 ;
  wire \rr_sum_reg[15]_i_1_n_0 ;
  wire \rr_sum_reg[15]_i_1_n_1 ;
  wire \rr_sum_reg[15]_i_1_n_2 ;
  wire \rr_sum_reg[15]_i_1_n_3 ;
  wire \rr_sum_reg[19]_i_1_n_0 ;
  wire \rr_sum_reg[19]_i_1_n_1 ;
  wire \rr_sum_reg[19]_i_1_n_2 ;
  wire \rr_sum_reg[19]_i_1_n_3 ;
  wire \rr_sum_reg[23]_i_1_n_0 ;
  wire \rr_sum_reg[23]_i_1_n_1 ;
  wire \rr_sum_reg[23]_i_1_n_2 ;
  wire \rr_sum_reg[23]_i_1_n_3 ;
  wire \rr_sum_reg[27]_i_1_n_0 ;
  wire \rr_sum_reg[27]_i_1_n_1 ;
  wire \rr_sum_reg[27]_i_1_n_2 ;
  wire \rr_sum_reg[27]_i_1_n_3 ;
  wire \rr_sum_reg[31]_i_1_n_0 ;
  wire \rr_sum_reg[31]_i_1_n_1 ;
  wire \rr_sum_reg[31]_i_1_n_2 ;
  wire \rr_sum_reg[31]_i_1_n_3 ;
  wire \rr_sum_reg[34]_i_1_n_2 ;
  wire \rr_sum_reg[34]_i_1_n_3 ;
  wire \rr_sum_reg[3]_i_1_n_0 ;
  wire \rr_sum_reg[3]_i_1_n_1 ;
  wire \rr_sum_reg[3]_i_1_n_2 ;
  wire \rr_sum_reg[3]_i_1_n_3 ;
  wire \rr_sum_reg[3]_i_1_n_5 ;
  wire \rr_sum_reg[3]_i_1_n_6 ;
  wire \rr_sum_reg[3]_i_1_n_7 ;
  wire \rr_sum_reg[7]_i_1_n_0 ;
  wire \rr_sum_reg[7]_i_1_n_1 ;
  wire \rr_sum_reg[7]_i_1_n_2 ;
  wire \rr_sum_reg[7]_i_1_n_3 ;
  wire [33:2]rr_times50;
  wire s_axis_tvalid;
  wire sel;
  wire [0:0]sq_r;
  wire [0:0]sr;
  wire [0:0]sr1;
  wire [0:0]steps;
  wire \steps[0]_i_1_n_0 ;
  wire [3:0]steps_reg;
  wire subtract;
  wire [32:0]trial;
  wire v1;
  wire v1_reg;
  wire v1_reg_0;
  wire v1_reg_1;
  wire v2_reg;
  wire v3_reg;
  wire [3:0]\NLW_pending_class_reg[1]_i_13_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_22_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_31_O_UNCONNECTED ;
  wire [3:2]\NLW_pending_class_reg[1]_i_4_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_40_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_49_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_58_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_67_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_class_reg[1]_i_7_O_UNCONNECTED ;
  wire [3:1]\NLW_quotient_reg[0]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_quotient_reg[0]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_quotient_reg[0]_i_13_O_UNCONNECTED ;
  wire [3:0]\NLW_quotient_reg[0]_i_2_O_UNCONNECTED ;
  wire [3:0]\NLW_quotient_reg[0]_i_22_O_UNCONNECTED ;
  wire [3:0]\NLW_quotient_reg[0]_i_4_O_UNCONNECTED ;
  wire [3:3]\NLW_remainder_r_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_rr_count_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_CO_UNCONNECTED ;
  wire [3:2]\NLW_rr_sum_reg[34]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_rr_sum_reg[34]_i_1_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[0]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(subtract),
        .O(\bpm_r[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[1]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[0]),
        .O(\bpm_r[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[2]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[1]),
        .O(\bpm_r[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[3]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[2]),
        .O(\bpm_r[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[4]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[3]),
        .O(\bpm_r[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[5]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[4]),
        .O(\bpm_r[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[6]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[5]),
        .O(\bpm_r[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[7]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[6]),
        .O(\bpm_r[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \bpm_r[8]_i_1 
       (.I0(busy_reg_0),
        .I1(steps_reg[1]),
        .I2(steps_reg[2]),
        .I3(steps_reg[0]),
        .I4(steps_reg[3]),
        .O(class_r));
  LUT2 #(
    .INIT(4'hE)) 
    \bpm_r[8]_i_2 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(quotient[7]),
        .O(\bpm_r[8]_i_2_n_0 ));
  FDSE \bpm_r_reg[0] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[0]_i_1_n_0 ),
        .Q(bpm_r[0]),
        .S(p_0_in));
  FDSE \bpm_r_reg[1] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[1]_i_1_n_0 ),
        .Q(bpm_r[1]),
        .S(p_0_in));
  FDRE \bpm_r_reg[2] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[2]_i_1_n_0 ),
        .Q(bpm_r[2]),
        .R(p_0_in));
  FDSE \bpm_r_reg[3] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[3]_i_1_n_0 ),
        .Q(bpm_r[3]),
        .S(p_0_in));
  FDRE \bpm_r_reg[4] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[4]_i_1_n_0 ),
        .Q(bpm_r[4]),
        .R(p_0_in));
  FDRE \bpm_r_reg[5] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[5]_i_1_n_0 ),
        .Q(bpm_r[5]),
        .R(p_0_in));
  FDSE \bpm_r_reg[6] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[6]_i_1_n_0 ),
        .Q(bpm_r[6]),
        .S(p_0_in));
  FDRE \bpm_r_reg[7] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[7]_i_1_n_0 ),
        .Q(bpm_r[7]),
        .R(p_0_in));
  FDRE \bpm_r_reg[8] 
       (.C(aclk),
        .CE(class_r),
        .D(\bpm_r[8]_i_2_n_0 ),
        .Q(bpm_r[8]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'h56020000)) 
    busy_i_1
       (.I0(busy_reg_0),
        .I1(rr_hist),
        .I2(class_r),
        .I3(peak),
        .I4(aresetn),
        .O(busy_i_1_n_0));
  FDRE busy_reg
       (.C(aclk),
        .CE(1'b1),
        .D(busy_i_1_n_0),
        .Q(busy_reg_0),
        .R(1'b0));
  FDRE \class_r_reg[0] 
       (.C(aclk),
        .CE(class_r),
        .D(pending_class[0]),
        .Q(\class_r_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \class_r_reg[1] 
       (.C(aclk),
        .CE(class_r),
        .D(pending_class[1]),
        .Q(\class_r_reg_n_0_[1] ),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dividend[10]_i_1 
       (.I0(\dividend_reg_n_0_[9] ),
        .I1(rr_hist),
        .O(\dividend[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dividend[12]_i_1 
       (.I0(\dividend_reg_n_0_[11] ),
        .I1(rr_hist),
        .O(\dividend[12]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \dividend[13]_i_1 
       (.I0(rr_hist),
        .I1(aresetn),
        .O(remainder_r));
  LUT2 #(
    .INIT(4'hE)) 
    \dividend[14]_i_1 
       (.I0(busy_reg_0),
        .I1(rr_hist),
        .O(\dividend[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dividend[14]_i_2 
       (.I0(\dividend_reg_n_0_[13] ),
        .I1(rr_hist),
        .O(\dividend[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dividend[6]_i_1 
       (.I0(\dividend_reg_n_0_[5] ),
        .I1(rr_hist),
        .O(\dividend[6]_i_1_n_0 ));
  FDRE \dividend_reg[10] 
       (.C(aclk),
        .CE(\dividend[14]_i_1_n_0 ),
        .D(\dividend[10]_i_1_n_0 ),
        .Q(\dividend_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \dividend_reg[11] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\dividend_reg_n_0_[10] ),
        .Q(\dividend_reg_n_0_[11] ),
        .R(remainder_r));
  FDRE \dividend_reg[12] 
       (.C(aclk),
        .CE(\dividend[14]_i_1_n_0 ),
        .D(\dividend[12]_i_1_n_0 ),
        .Q(\dividend_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \dividend_reg[13] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\dividend_reg_n_0_[12] ),
        .Q(\dividend_reg_n_0_[13] ),
        .R(remainder_r));
  FDRE \dividend_reg[14] 
       (.C(aclk),
        .CE(\dividend[14]_i_1_n_0 ),
        .D(\dividend[14]_i_2_n_0 ),
        .Q(trial[0]),
        .R(p_0_in));
  FDRE \dividend_reg[5] 
       (.C(aclk),
        .CE(\dividend[14]_i_1_n_0 ),
        .D(rr_hist),
        .Q(\dividend_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \dividend_reg[6] 
       (.C(aclk),
        .CE(\dividend[14]_i_1_n_0 ),
        .D(\dividend[6]_i_1_n_0 ),
        .Q(\dividend_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \dividend_reg[7] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\dividend_reg_n_0_[6] ),
        .Q(\dividend_reg_n_0_[7] ),
        .R(remainder_r));
  FDRE \dividend_reg[8] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\dividend_reg_n_0_[7] ),
        .Q(\dividend_reg_n_0_[8] ),
        .R(remainder_r));
  FDRE \dividend_reg[9] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\dividend_reg_n_0_[8] ),
        .Q(\dividend_reg_n_0_[9] ),
        .R(remainder_r));
  LUT5 #(
    .INIT(32'h1000FFFF)) 
    \divisor[31]_i_1 
       (.I0(\divisor[31]_i_2_n_0 ),
        .I1(\divisor[31]_i_3_n_0 ),
        .I2(rr_hist),
        .I3(\divisor[31]_i_4_n_0 ),
        .I4(aresetn),
        .O(\divisor[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \divisor[31]_i_2 
       (.I0(\divisor[31]_i_5_n_0 ),
        .I1(p_0_in_0[9]),
        .I2(p_0_in_0[30]),
        .I3(p_0_in_0[31]),
        .I4(\divisor[31]_i_6_n_0 ),
        .I5(\divisor[31]_i_7_n_0 ),
        .O(\divisor[31]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \divisor[31]_i_3 
       (.I0(p_0_in_0[2]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .O(\divisor[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \divisor[31]_i_4 
       (.I0(p_0_in_0[5]),
        .I1(p_0_in_0[6]),
        .I2(p_0_in_0[3]),
        .I3(p_0_in_0[4]),
        .I4(p_0_in_0[8]),
        .I5(p_0_in_0[7]),
        .O(\divisor[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \divisor[31]_i_5 
       (.I0(p_0_in_0[27]),
        .I1(p_0_in_0[26]),
        .I2(p_0_in_0[29]),
        .I3(p_0_in_0[28]),
        .O(\divisor[31]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \divisor[31]_i_6 
       (.I0(p_0_in_0[20]),
        .I1(p_0_in_0[21]),
        .I2(p_0_in_0[18]),
        .I3(p_0_in_0[19]),
        .I4(\divisor[31]_i_8_n_0 ),
        .O(\divisor[31]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \divisor[31]_i_7 
       (.I0(p_0_in_0[12]),
        .I1(p_0_in_0[13]),
        .I2(p_0_in_0[10]),
        .I3(p_0_in_0[11]),
        .I4(\divisor[31]_i_9_n_0 ),
        .O(\divisor[31]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \divisor[31]_i_8 
       (.I0(p_0_in_0[23]),
        .I1(p_0_in_0[22]),
        .I2(p_0_in_0[25]),
        .I3(p_0_in_0[24]),
        .O(\divisor[31]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \divisor[31]_i_9 
       (.I0(p_0_in_0[15]),
        .I1(p_0_in_0[14]),
        .I2(p_0_in_0[17]),
        .I3(p_0_in_0[16]),
        .O(\divisor[31]_i_9_n_0 ));
  FDSE \divisor_reg[0] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[0]),
        .Q(divisor__0[0]),
        .S(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[10] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[10]),
        .Q(divisor__0[10]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[11] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[11]),
        .Q(divisor__0[11]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[12] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[12]),
        .Q(divisor__0[12]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[13] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[13]),
        .Q(divisor__0[13]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[14] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[14]),
        .Q(divisor__0[14]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[15] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[15]),
        .Q(divisor__0[15]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[16] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[16]),
        .Q(divisor__0[16]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[17] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[17]),
        .Q(divisor__0[17]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[18] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[18]),
        .Q(divisor__0[18]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[19] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[19]),
        .Q(divisor__0[19]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[1] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[1]),
        .Q(divisor__0[1]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[20] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[20]),
        .Q(divisor__0[20]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[21] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[21]),
        .Q(divisor__0[21]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[22] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[22]),
        .Q(divisor__0[22]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[23] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[23]),
        .Q(divisor__0[23]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[24] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[24]),
        .Q(divisor__0[24]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[25] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[25]),
        .Q(divisor__0[25]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[26] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[26]),
        .Q(divisor__0[26]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[27] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[27]),
        .Q(divisor__0[27]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[28] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[28]),
        .Q(divisor__0[28]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[29] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[29]),
        .Q(divisor__0[29]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[2] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[2]),
        .Q(divisor__0[2]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[30] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[30]),
        .Q(divisor__0[30]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[31] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[31]),
        .Q(divisor__0[31]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[3] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[3]),
        .Q(divisor__0[3]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[4] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[4]),
        .Q(divisor__0[4]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[5] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[5]),
        .Q(divisor__0[5]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[6] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[6]),
        .Q(divisor__0[6]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[7] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[7]),
        .Q(divisor__0[7]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[8] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[8]),
        .Q(divisor__0[8]),
        .R(\divisor[31]_i_1_n_0 ));
  FDRE \divisor_reg[9] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[9]),
        .Q(divisor__0[9]),
        .R(\divisor[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00B00000)) 
    have_beat_i_1__0
       (.I0(m_axis_tready),
        .I1(m_axis_tvalid_reg_0),
        .I2(det_v),
        .I3(busy_reg_0),
        .I4(peak),
        .O(rr_hist));
  FDRE have_beat_reg
       (.C(aclk),
        .CE(rr_hist),
        .D(1'b1),
        .Q(have_beat_reg_n_0),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'h55F7FFFF)) 
    last1_i_2
       (.I0(mwi_v),
        .I1(m_axis_tvalid_reg_0),
        .I2(m_axis_tready),
        .I3(busy_reg_0),
        .I4(det_v),
        .O(v1_reg));
  LUT6 #(
    .INIT(64'h0DFF000000000000)) 
    \learn_count[0]_i_1 
       (.I0(m_axis_tvalid_reg_0),
        .I1(m_axis_tready),
        .I2(busy_reg_0),
        .I3(det_v),
        .I4(\learn_count_reg[0] ),
        .I5(mwi_v),
        .O(sel));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[20]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[0]),
        .I2(busy_reg_0),
        .I3(subtract),
        .O(p_2_in[20]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[21]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[1]),
        .I2(busy_reg_0),
        .I3(quotient[0]),
        .O(p_2_in[21]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[22]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[2]),
        .I2(busy_reg_0),
        .I3(quotient[1]),
        .O(p_2_in[22]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[23]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[3]),
        .I2(busy_reg_0),
        .I3(quotient[2]),
        .O(p_2_in[23]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[24]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[4]),
        .I2(busy_reg_0),
        .I3(quotient[3]),
        .O(p_2_in[24]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[25]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[5]),
        .I2(busy_reg_0),
        .I3(quotient[4]),
        .O(p_2_in[25]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[26]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[6]),
        .I2(busy_reg_0),
        .I3(quotient[5]),
        .O(p_2_in[26]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[27]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[7]),
        .I2(busy_reg_0),
        .I3(quotient[6]),
        .O(p_2_in[27]));
  LUT4 #(
    .INIT(16'hFCAC)) 
    \m_axis_tdata[28]_i_1 
       (.I0(\m_axis_tdata[28]_i_2_n_0 ),
        .I1(bpm_r[8]),
        .I2(busy_reg_0),
        .I3(quotient[7]),
        .O(p_2_in[28]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \m_axis_tdata[28]_i_2 
       (.I0(quotient[12]),
        .I1(quotient[13]),
        .I2(quotient[10]),
        .I3(quotient[11]),
        .I4(quotient[9]),
        .I5(quotient[8]),
        .O(\m_axis_tdata[28]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_tdata[29]_i_1 
       (.I0(pending_class[0]),
        .I1(busy_reg_0),
        .I2(\class_r_reg_n_0_[0] ),
        .O(p_2_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_tdata[30]_i_1 
       (.I0(pending_class[1]),
        .I1(busy_reg_0),
        .I2(\class_r_reg_n_0_[1] ),
        .O(p_2_in[30]));
  LUT6 #(
    .INIT(64'hABAAABAAAAAAABAA)) 
    \m_axis_tdata[31]_i_2 
       (.I0(class_r),
        .I1(peak),
        .I2(busy_reg_0),
        .I3(det_v),
        .I4(m_axis_tvalid_reg_0),
        .I5(m_axis_tready),
        .O(\m_axis_tdata[31]_i_2_n_0 ));
  FDRE \m_axis_tdata_reg[0] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[0]),
        .Q(m_axis_tdata[0]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[10] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[10]),
        .Q(m_axis_tdata[10]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[11] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[11]),
        .Q(m_axis_tdata[11]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[12] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[12]),
        .Q(m_axis_tdata[12]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[13] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[13]),
        .Q(m_axis_tdata[13]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[14] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[14]),
        .Q(m_axis_tdata[14]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[15] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[15]),
        .Q(m_axis_tdata[15]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[16] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[16]),
        .Q(m_axis_tdata[16]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[17] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[17]),
        .Q(m_axis_tdata[17]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[18] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[18]),
        .Q(m_axis_tdata[18]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[19] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[19]),
        .Q(m_axis_tdata[19]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[1] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[1]),
        .Q(m_axis_tdata[1]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[20] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[20]),
        .Q(m_axis_tdata[20]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[21] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[21]),
        .Q(m_axis_tdata[21]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[22] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[22]),
        .Q(m_axis_tdata[22]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[23] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[23]),
        .Q(m_axis_tdata[23]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[24] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[24]),
        .Q(m_axis_tdata[24]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[25] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[25]),
        .Q(m_axis_tdata[25]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[26] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[26]),
        .Q(m_axis_tdata[26]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[27] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[27]),
        .Q(m_axis_tdata[27]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[28] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[28]),
        .Q(m_axis_tdata[28]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[29] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[29]),
        .Q(m_axis_tdata[29]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[2] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[2]),
        .Q(m_axis_tdata[2]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[30] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(p_2_in[30]),
        .Q(m_axis_tdata[30]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[31] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(busy_reg_0),
        .Q(m_axis_tdata[31]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[3] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[3]),
        .Q(m_axis_tdata[3]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[4] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[4]),
        .Q(m_axis_tdata[4]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[5] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[5]),
        .Q(m_axis_tdata[5]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[6] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[6]),
        .Q(m_axis_tdata[6]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[7] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[7]),
        .Q(m_axis_tdata[7]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[8] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[8]),
        .Q(m_axis_tdata[8]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[9] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(D[9]),
        .Q(m_axis_tdata[9]),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'hFFAEAAAA00A2AAAA)) 
    m_axis_tlast_i_1
       (.I0(mwi_l),
        .I1(m_axis_tvalid_reg_0),
        .I2(m_axis_tready),
        .I3(busy_reg_0),
        .I4(det_v),
        .I5(det_l),
        .O(last1_reg));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    m_axis_tlast_i_1__0
       (.I0(pending_last),
        .I1(busy_reg_0),
        .I2(det_l),
        .O(m_axis_tlast_i_1__0_n_0));
  FDRE m_axis_tlast_reg
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_2_n_0 ),
        .D(m_axis_tlast_i_1__0_n_0),
        .Q(m_axis_tlast),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hFFAEAAAA)) 
    m_axis_tvalid_i_1
       (.I0(mwi_v),
        .I1(m_axis_tvalid_reg_0),
        .I2(m_axis_tready),
        .I3(busy_reg_0),
        .I4(det_v),
        .O(v1_reg_1));
  LUT6 #(
    .INIT(64'hBBAAFBFA00000000)) 
    m_axis_tvalid_i_1__0
       (.I0(class_r),
        .I1(m_axis_tready),
        .I2(m_axis_tvalid_reg_1),
        .I3(m_axis_tvalid_reg_0),
        .I4(peak),
        .I5(aresetn),
        .O(m_axis_tvalid_i_1__0_n_0));
  FDRE m_axis_tvalid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tvalid_i_1__0_n_0),
        .Q(m_axis_tvalid_reg_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFFFFF8)) 
    \pending_class[0]_i_1 
       (.I0(p_0_in_0[7]),
        .I1(p_0_in_0[8]),
        .I2(\pending_class[0]_i_2_n_0 ),
        .I3(\pending_class_reg[0]_0 ),
        .I4(\divisor[31]_i_2_n_0 ),
        .O(class_next[0]));
  LUT6 #(
    .INIT(64'h8080800080008000)) 
    \pending_class[0]_i_2 
       (.I0(p_0_in_0[8]),
        .I1(p_0_in_0[5]),
        .I2(p_0_in_0[6]),
        .I3(p_0_in_0[4]),
        .I4(\divisor[31]_i_3_n_0 ),
        .I5(p_0_in_0[3]),
        .O(\pending_class[0]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hF4)) 
    \pending_class[1]_i_1 
       (.I0(\divisor[31]_i_2_n_0 ),
        .I1(\pending_class[1]_i_2_n_0 ),
        .I2(\pending_class_reg[0]_0 ),
        .O(class_next[1]));
  LUT3 #(
    .INIT(8'hF7)) 
    \pending_class[1]_i_10 
       (.I0(rr_now0[31]),
        .I1(have_beat_reg_n_0),
        .I2(p_0_in_0[31]),
        .O(\pending_class[1]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hB40F4B0F)) 
    \pending_class[1]_i_11 
       (.I0(p_0_in_0[30]),
        .I1(rr_now0[30]),
        .I2(p_0_in_0[31]),
        .I3(have_beat_reg_n_0),
        .I4(rr_now0[31]),
        .O(\pending_class[1]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_14 
       (.I0(rr_now0[31]),
        .I1(p_0_in_0[29]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[29]),
        .O(\pending_class[1]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_15 
       (.I0(rr_now0[30]),
        .I1(p_0_in_0[28]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[28]),
        .O(\pending_class[1]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_16 
       (.I0(rr_now0[27]),
        .I1(p_0_in_0[27]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[29]),
        .O(\pending_class[1]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_17 
       (.I0(rr_now0[26]),
        .I1(p_0_in_0[26]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[28]),
        .O(\pending_class[1]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h4DB200FFB24D00FF)) 
    \pending_class[1]_i_18 
       (.I0(rr_now0[29]),
        .I1(p_0_in_0[29]),
        .I2(rr_now0[31]),
        .I3(p_0_in_0[30]),
        .I4(have_beat_reg_n_0),
        .I5(rr_now0[30]),
        .O(\pending_class[1]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_19 
       (.I0(\pending_class[1]_i_15_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[29]),
        .I3(rr_now0[31]),
        .I4(p_0_in_0[29]),
        .O(\pending_class[1]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0000000077777FFF)) 
    \pending_class[1]_i_2 
       (.I0(p_0_in_0[6]),
        .I1(p_0_in_0[7]),
        .I2(p_0_in_0[4]),
        .I3(p_0_in_0[3]),
        .I4(p_0_in_0[5]),
        .I5(p_0_in_0[8]),
        .O(\pending_class[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_20 
       (.I0(\pending_class[1]_i_16_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[28]),
        .I3(rr_now0[30]),
        .I4(p_0_in_0[28]),
        .O(\pending_class[1]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_21 
       (.I0(\pending_class[1]_i_17_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[29]),
        .I3(rr_now0[27]),
        .I4(p_0_in_0[27]),
        .O(\pending_class[1]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_23 
       (.I0(rr_now0[27]),
        .I1(p_0_in_0[25]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[25]),
        .O(\pending_class[1]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_24 
       (.I0(rr_now0[26]),
        .I1(p_0_in_0[24]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[24]),
        .O(\pending_class[1]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_25 
       (.I0(rr_now0[23]),
        .I1(p_0_in_0[23]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[25]),
        .O(\pending_class[1]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_26 
       (.I0(rr_now0[22]),
        .I1(p_0_in_0[22]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[24]),
        .O(\pending_class[1]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_27 
       (.I0(\pending_class[1]_i_23_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[28]),
        .I3(rr_now0[26]),
        .I4(p_0_in_0[26]),
        .O(\pending_class[1]_i_27_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_28 
       (.I0(\pending_class[1]_i_24_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[25]),
        .I3(rr_now0[27]),
        .I4(p_0_in_0[25]),
        .O(\pending_class[1]_i_28_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_29 
       (.I0(\pending_class[1]_i_25_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[24]),
        .I3(rr_now0[26]),
        .I4(p_0_in_0[24]),
        .O(\pending_class[1]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_30 
       (.I0(\pending_class[1]_i_26_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[25]),
        .I3(rr_now0[23]),
        .I4(p_0_in_0[23]),
        .O(\pending_class[1]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_32 
       (.I0(rr_now0[23]),
        .I1(p_0_in_0[21]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[21]),
        .O(\pending_class[1]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_33 
       (.I0(rr_now0[22]),
        .I1(p_0_in_0[20]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[20]),
        .O(\pending_class[1]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_34 
       (.I0(rr_now0[19]),
        .I1(p_0_in_0[19]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[21]),
        .O(\pending_class[1]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_35 
       (.I0(rr_now0[18]),
        .I1(p_0_in_0[18]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[20]),
        .O(\pending_class[1]_i_35_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_36 
       (.I0(\pending_class[1]_i_32_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[24]),
        .I3(rr_now0[22]),
        .I4(p_0_in_0[22]),
        .O(\pending_class[1]_i_36_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_37 
       (.I0(\pending_class[1]_i_33_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[21]),
        .I3(rr_now0[23]),
        .I4(p_0_in_0[21]),
        .O(\pending_class[1]_i_37_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_38 
       (.I0(\pending_class[1]_i_34_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[20]),
        .I3(rr_now0[22]),
        .I4(p_0_in_0[20]),
        .O(\pending_class[1]_i_38_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_39 
       (.I0(\pending_class[1]_i_35_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[21]),
        .I3(rr_now0[19]),
        .I4(p_0_in_0[19]),
        .O(\pending_class[1]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_41 
       (.I0(rr_now0[19]),
        .I1(p_0_in_0[17]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[17]),
        .O(\pending_class[1]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_42 
       (.I0(rr_now0[18]),
        .I1(p_0_in_0[16]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[16]),
        .O(\pending_class[1]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_43 
       (.I0(rr_now0[15]),
        .I1(p_0_in_0[15]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[17]),
        .O(\pending_class[1]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_44 
       (.I0(rr_now0[14]),
        .I1(p_0_in_0[14]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[16]),
        .O(\pending_class[1]_i_44_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_45 
       (.I0(\pending_class[1]_i_41_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[20]),
        .I3(rr_now0[18]),
        .I4(p_0_in_0[18]),
        .O(\pending_class[1]_i_45_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_46 
       (.I0(\pending_class[1]_i_42_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[17]),
        .I3(rr_now0[19]),
        .I4(p_0_in_0[17]),
        .O(\pending_class[1]_i_46_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_47 
       (.I0(\pending_class[1]_i_43_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[16]),
        .I3(rr_now0[18]),
        .I4(p_0_in_0[16]),
        .O(\pending_class[1]_i_47_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_48 
       (.I0(\pending_class[1]_i_44_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[17]),
        .I3(rr_now0[15]),
        .I4(p_0_in_0[15]),
        .O(\pending_class[1]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_50 
       (.I0(rr_now0[15]),
        .I1(p_0_in_0[13]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[13]),
        .O(\pending_class[1]_i_50_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_51 
       (.I0(rr_now0[14]),
        .I1(p_0_in_0[12]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[12]),
        .O(\pending_class[1]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_52 
       (.I0(rr_now0[11]),
        .I1(p_0_in_0[11]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[13]),
        .O(\pending_class[1]_i_52_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_53 
       (.I0(rr_now0[12]),
        .I1(p_0_in_0[10]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[10]),
        .O(\pending_class[1]_i_53_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_54 
       (.I0(\pending_class[1]_i_50_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[16]),
        .I3(rr_now0[14]),
        .I4(p_0_in_0[14]),
        .O(\pending_class[1]_i_54_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_55 
       (.I0(\pending_class[1]_i_51_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[13]),
        .I3(rr_now0[15]),
        .I4(p_0_in_0[13]),
        .O(\pending_class[1]_i_55_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_56 
       (.I0(\pending_class[1]_i_52_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[12]),
        .I3(rr_now0[14]),
        .I4(p_0_in_0[12]),
        .O(\pending_class[1]_i_56_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_57 
       (.I0(\pending_class[1]_i_53_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[13]),
        .I3(rr_now0[11]),
        .I4(p_0_in_0[11]),
        .O(\pending_class[1]_i_57_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_59 
       (.I0(rr_now0[11]),
        .I1(p_0_in_0[9]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[9]),
        .O(\pending_class[1]_i_59_n_0 ));
  LUT4 #(
    .INIT(16'hD551)) 
    \pending_class[1]_i_60 
       (.I0(p_0_in_0[8]),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[8]),
        .I3(rr_now0[10]),
        .O(\pending_class[1]_i_60_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_61 
       (.I0(rr_now0[9]),
        .I1(p_0_in_0[7]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[7]),
        .O(\pending_class[1]_i_61_n_0 ));
  LUT4 #(
    .INIT(16'hD551)) 
    \pending_class[1]_i_62 
       (.I0(p_0_in_0[6]),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[8]),
        .I3(rr_now0[6]),
        .O(\pending_class[1]_i_62_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_63 
       (.I0(\pending_class[1]_i_59_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[10]),
        .I3(rr_now0[12]),
        .I4(p_0_in_0[10]),
        .O(\pending_class[1]_i_63_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_64 
       (.I0(\pending_class[1]_i_60_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[9]),
        .I3(rr_now0[11]),
        .I4(p_0_in_0[9]),
        .O(\pending_class[1]_i_64_n_0 ));
  LUT5 #(
    .INIT(32'h96666696)) 
    \pending_class[1]_i_65 
       (.I0(\pending_class[1]_i_61_n_0 ),
        .I1(p_0_in_0[8]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[8]),
        .I4(rr_now0[10]),
        .O(\pending_class[1]_i_65_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_66 
       (.I0(\pending_class[1]_i_62_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[7]),
        .I3(rr_now0[9]),
        .I4(p_0_in_0[7]),
        .O(\pending_class[1]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'hD551)) 
    \pending_class[1]_i_68 
       (.I0(p_0_in_0[5]),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[5]),
        .I3(rr_now0[7]),
        .O(\pending_class[1]_i_68_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_69 
       (.I0(rr_now0[6]),
        .I1(p_0_in_0[4]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[4]),
        .O(\pending_class[1]_i_69_n_0 ));
  LUT4 #(
    .INIT(16'hD551)) 
    \pending_class[1]_i_70 
       (.I0(p_0_in_0[3]),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[5]),
        .I3(rr_now0[3]),
        .O(\pending_class[1]_i_70_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_71 
       (.I0(rr_now0[2]),
        .I1(p_0_in_0[2]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[4]),
        .O(\pending_class[1]_i_71_n_0 ));
  LUT5 #(
    .INIT(32'h96666696)) 
    \pending_class[1]_i_72 
       (.I0(\pending_class[1]_i_68_n_0 ),
        .I1(p_0_in_0[6]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[8]),
        .I4(rr_now0[6]),
        .O(\pending_class[1]_i_72_n_0 ));
  LUT5 #(
    .INIT(32'h96666696)) 
    \pending_class[1]_i_73 
       (.I0(\pending_class[1]_i_69_n_0 ),
        .I1(p_0_in_0[5]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[5]),
        .I4(rr_now0[7]),
        .O(\pending_class[1]_i_73_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_74 
       (.I0(\pending_class[1]_i_70_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[4]),
        .I3(rr_now0[6]),
        .I4(p_0_in_0[4]),
        .O(\pending_class[1]_i_74_n_0 ));
  LUT5 #(
    .INIT(32'h96666696)) 
    \pending_class[1]_i_75 
       (.I0(\pending_class[1]_i_71_n_0 ),
        .I1(p_0_in_0[3]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[5]),
        .I4(rr_now0[3]),
        .O(\pending_class[1]_i_75_n_0 ));
  LUT4 #(
    .INIT(16'hB020)) 
    \pending_class[1]_i_76 
       (.I0(rr_now0[3]),
        .I1(p_0_in_0[1]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[1]),
        .O(\pending_class[1]_i_76_n_0 ));
  LUT3 #(
    .INIT(8'h8F)) 
    \pending_class[1]_i_77 
       (.I0(rr_now0[2]),
        .I1(have_beat_reg_n_0),
        .I2(p_0_in_0[0]),
        .O(\pending_class[1]_i_77_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \pending_class[1]_i_78 
       (.I0(rr_now0[2]),
        .I1(have_beat_reg_n_0),
        .I2(p_0_in_0[0]),
        .O(\pending_class[1]_i_78_n_0 ));
  LUT5 #(
    .INIT(32'hA66A5995)) 
    \pending_class[1]_i_79 
       (.I0(\pending_class[1]_i_76_n_0 ),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[4]),
        .I3(rr_now0[2]),
        .I4(p_0_in_0[2]),
        .O(\pending_class[1]_i_79_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \pending_class[1]_i_8 
       (.I0(p_0_in_0[31]),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[31]),
        .O(\pending_class[1]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hD52525D52ADADA2A)) 
    \pending_class[1]_i_80 
       (.I0(p_0_in_0[0]),
        .I1(rr_now0[2]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[1]),
        .I4(rr_now0[3]),
        .I5(p_0_in_0[1]),
        .O(\pending_class[1]_i_80_n_0 ));
  LUT4 #(
    .INIT(16'h96AA)) 
    \pending_class[1]_i_81 
       (.I0(p_0_in_0[0]),
        .I1(rr_now0[2]),
        .I2(rr_now0[0]),
        .I3(have_beat_reg_n_0),
        .O(\pending_class[1]_i_81_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pending_class[1]_i_82 
       (.I0(rr_now0[1]),
        .I1(have_beat_reg_n_0),
        .O(\pending_class[1]_i_82_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \pending_class[1]_i_9 
       (.I0(rr_now0[30]),
        .I1(have_beat_reg_n_0),
        .I2(p_0_in_0[30]),
        .O(\pending_class[1]_i_9_n_0 ));
  FDRE \pending_class_reg[0] 
       (.C(aclk),
        .CE(rr_hist),
        .D(class_next[0]),
        .Q(pending_class[0]),
        .R(p_0_in));
  FDRE \pending_class_reg[1] 
       (.C(aclk),
        .CE(rr_hist),
        .D(class_next[1]),
        .Q(pending_class[1]),
        .R(p_0_in));
  CARRY4 \pending_class_reg[1]_i_13 
       (.CI(\pending_class_reg[1]_i_22_n_0 ),
        .CO({\pending_class_reg[1]_i_13_n_0 ,\pending_class_reg[1]_i_13_n_1 ,\pending_class_reg[1]_i_13_n_2 ,\pending_class_reg[1]_i_13_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_23_n_0 ,\pending_class[1]_i_24_n_0 ,\pending_class[1]_i_25_n_0 ,\pending_class[1]_i_26_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_13_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_27_n_0 ,\pending_class[1]_i_28_n_0 ,\pending_class[1]_i_29_n_0 ,\pending_class[1]_i_30_n_0 }));
  CARRY4 \pending_class_reg[1]_i_22 
       (.CI(\pending_class_reg[1]_i_31_n_0 ),
        .CO({\pending_class_reg[1]_i_22_n_0 ,\pending_class_reg[1]_i_22_n_1 ,\pending_class_reg[1]_i_22_n_2 ,\pending_class_reg[1]_i_22_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_32_n_0 ,\pending_class[1]_i_33_n_0 ,\pending_class[1]_i_34_n_0 ,\pending_class[1]_i_35_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_22_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_36_n_0 ,\pending_class[1]_i_37_n_0 ,\pending_class[1]_i_38_n_0 ,\pending_class[1]_i_39_n_0 }));
  CARRY4 \pending_class_reg[1]_i_31 
       (.CI(\pending_class_reg[1]_i_40_n_0 ),
        .CO({\pending_class_reg[1]_i_31_n_0 ,\pending_class_reg[1]_i_31_n_1 ,\pending_class_reg[1]_i_31_n_2 ,\pending_class_reg[1]_i_31_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_41_n_0 ,\pending_class[1]_i_42_n_0 ,\pending_class[1]_i_43_n_0 ,\pending_class[1]_i_44_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_31_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_45_n_0 ,\pending_class[1]_i_46_n_0 ,\pending_class[1]_i_47_n_0 ,\pending_class[1]_i_48_n_0 }));
  CARRY4 \pending_class_reg[1]_i_4 
       (.CI(\pending_class_reg[1]_i_7_n_0 ),
        .CO({\NLW_pending_class_reg[1]_i_4_CO_UNCONNECTED [3:2],CO,\pending_class_reg[1]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\pending_class[1]_i_8_n_0 ,\pending_class[1]_i_9_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_4_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,\pending_class[1]_i_10_n_0 ,\pending_class[1]_i_11_n_0 }));
  CARRY4 \pending_class_reg[1]_i_40 
       (.CI(\pending_class_reg[1]_i_49_n_0 ),
        .CO({\pending_class_reg[1]_i_40_n_0 ,\pending_class_reg[1]_i_40_n_1 ,\pending_class_reg[1]_i_40_n_2 ,\pending_class_reg[1]_i_40_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_50_n_0 ,\pending_class[1]_i_51_n_0 ,\pending_class[1]_i_52_n_0 ,\pending_class[1]_i_53_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_40_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_54_n_0 ,\pending_class[1]_i_55_n_0 ,\pending_class[1]_i_56_n_0 ,\pending_class[1]_i_57_n_0 }));
  CARRY4 \pending_class_reg[1]_i_49 
       (.CI(\pending_class_reg[1]_i_58_n_0 ),
        .CO({\pending_class_reg[1]_i_49_n_0 ,\pending_class_reg[1]_i_49_n_1 ,\pending_class_reg[1]_i_49_n_2 ,\pending_class_reg[1]_i_49_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_59_n_0 ,\pending_class[1]_i_60_n_0 ,\pending_class[1]_i_61_n_0 ,\pending_class[1]_i_62_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_49_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_63_n_0 ,\pending_class[1]_i_64_n_0 ,\pending_class[1]_i_65_n_0 ,\pending_class[1]_i_66_n_0 }));
  CARRY4 \pending_class_reg[1]_i_58 
       (.CI(\pending_class_reg[1]_i_67_n_0 ),
        .CO({\pending_class_reg[1]_i_58_n_0 ,\pending_class_reg[1]_i_58_n_1 ,\pending_class_reg[1]_i_58_n_2 ,\pending_class_reg[1]_i_58_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_68_n_0 ,\pending_class[1]_i_69_n_0 ,\pending_class[1]_i_70_n_0 ,\pending_class[1]_i_71_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_58_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_72_n_0 ,\pending_class[1]_i_73_n_0 ,\pending_class[1]_i_74_n_0 ,\pending_class[1]_i_75_n_0 }));
  CARRY4 \pending_class_reg[1]_i_67 
       (.CI(1'b0),
        .CO({\pending_class_reg[1]_i_67_n_0 ,\pending_class_reg[1]_i_67_n_1 ,\pending_class_reg[1]_i_67_n_2 ,\pending_class_reg[1]_i_67_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_76_n_0 ,\pending_class[1]_i_77_n_0 ,\pending_class[1]_i_78_n_0 ,1'b0}),
        .O(\NLW_pending_class_reg[1]_i_67_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_79_n_0 ,\pending_class[1]_i_80_n_0 ,\pending_class[1]_i_81_n_0 ,\pending_class[1]_i_82_n_0 }));
  CARRY4 \pending_class_reg[1]_i_7 
       (.CI(\pending_class_reg[1]_i_13_n_0 ),
        .CO({\pending_class_reg[1]_i_7_n_0 ,\pending_class_reg[1]_i_7_n_1 ,\pending_class_reg[1]_i_7_n_2 ,\pending_class_reg[1]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({\pending_class[1]_i_14_n_0 ,\pending_class[1]_i_15_n_0 ,\pending_class[1]_i_16_n_0 ,\pending_class[1]_i_17_n_0 }),
        .O(\NLW_pending_class_reg[1]_i_7_O_UNCONNECTED [3:0]),
        .S({\pending_class[1]_i_18_n_0 ,\pending_class[1]_i_19_n_0 ,\pending_class[1]_i_20_n_0 ,\pending_class[1]_i_21_n_0 }));
  FDRE pending_last_reg
       (.C(aclk),
        .CE(rr_hist),
        .D(det_l),
        .Q(pending_last),
        .R(p_0_in));
  FDRE \pending_mwi_reg[0] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [0]),
        .Q(Q[0]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[10] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [10]),
        .Q(Q[10]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[11] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [11]),
        .Q(Q[11]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[12] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [12]),
        .Q(Q[12]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[13] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [13]),
        .Q(Q[13]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[14] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [14]),
        .Q(Q[14]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[15] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [15]),
        .Q(Q[15]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[16] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [16]),
        .Q(Q[16]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[17] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [17]),
        .Q(Q[17]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[18] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [18]),
        .Q(Q[18]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[19] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [19]),
        .Q(Q[19]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[1] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [1]),
        .Q(Q[1]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[2] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [2]),
        .Q(Q[2]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[3] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [3]),
        .Q(Q[3]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[4] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [4]),
        .Q(Q[4]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[5] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [5]),
        .Q(Q[5]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[6] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [6]),
        .Q(Q[6]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[7] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [7]),
        .Q(Q[7]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[8] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [8]),
        .Q(Q[8]),
        .R(p_0_in));
  FDRE \pending_mwi_reg[9] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\pending_mwi_reg[19]_0 [9]),
        .Q(Q[9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'h00A2AAAA)) 
    \prev1[29]_i_1 
       (.I0(mwi_v),
        .I1(m_axis_tvalid_reg_0),
        .I2(m_axis_tready),
        .I3(busy_reg_0),
        .I4(det_v),
        .O(v1_reg_0));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_10 
       (.I0(divisor__0[29]),
        .I1(trial[29]),
        .I2(divisor__0[28]),
        .I3(trial[28]),
        .O(\quotient[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_11 
       (.I0(divisor__0[27]),
        .I1(trial[27]),
        .I2(divisor__0[26]),
        .I3(trial[26]),
        .O(\quotient[0]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_12 
       (.I0(divisor__0[25]),
        .I1(trial[25]),
        .I2(divisor__0[24]),
        .I3(trial[24]),
        .O(\quotient[0]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_14 
       (.I0(trial[23]),
        .I1(divisor__0[23]),
        .I2(trial[22]),
        .I3(divisor__0[22]),
        .O(\quotient[0]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_15 
       (.I0(trial[21]),
        .I1(divisor__0[21]),
        .I2(trial[20]),
        .I3(divisor__0[20]),
        .O(\quotient[0]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_16 
       (.I0(trial[19]),
        .I1(divisor__0[19]),
        .I2(trial[18]),
        .I3(divisor__0[18]),
        .O(\quotient[0]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_17 
       (.I0(trial[17]),
        .I1(divisor__0[17]),
        .I2(trial[16]),
        .I3(divisor__0[16]),
        .O(\quotient[0]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_18 
       (.I0(divisor__0[23]),
        .I1(trial[23]),
        .I2(divisor__0[22]),
        .I3(trial[22]),
        .O(\quotient[0]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_19 
       (.I0(divisor__0[21]),
        .I1(trial[21]),
        .I2(divisor__0[20]),
        .I3(trial[20]),
        .O(\quotient[0]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_20 
       (.I0(divisor__0[19]),
        .I1(trial[19]),
        .I2(divisor__0[18]),
        .I3(trial[18]),
        .O(\quotient[0]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_21 
       (.I0(divisor__0[17]),
        .I1(trial[17]),
        .I2(divisor__0[16]),
        .I3(trial[16]),
        .O(\quotient[0]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_23 
       (.I0(trial[15]),
        .I1(divisor__0[15]),
        .I2(trial[14]),
        .I3(divisor__0[14]),
        .O(\quotient[0]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_24 
       (.I0(trial[13]),
        .I1(divisor__0[13]),
        .I2(trial[12]),
        .I3(divisor__0[12]),
        .O(\quotient[0]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_25 
       (.I0(trial[11]),
        .I1(divisor__0[11]),
        .I2(trial[10]),
        .I3(divisor__0[10]),
        .O(\quotient[0]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_26 
       (.I0(trial[9]),
        .I1(divisor__0[9]),
        .I2(trial[8]),
        .I3(divisor__0[8]),
        .O(\quotient[0]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_27 
       (.I0(divisor__0[15]),
        .I1(trial[15]),
        .I2(divisor__0[14]),
        .I3(trial[14]),
        .O(\quotient[0]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_28 
       (.I0(divisor__0[13]),
        .I1(trial[13]),
        .I2(divisor__0[12]),
        .I3(trial[12]),
        .O(\quotient[0]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_29 
       (.I0(divisor__0[11]),
        .I1(trial[11]),
        .I2(divisor__0[10]),
        .I3(trial[10]),
        .O(\quotient[0]_i_29_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \quotient[0]_i_3 
       (.I0(trial[32]),
        .O(\quotient[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_30 
       (.I0(divisor__0[9]),
        .I1(trial[9]),
        .I2(divisor__0[8]),
        .I3(trial[8]),
        .O(\quotient[0]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_31 
       (.I0(trial[7]),
        .I1(divisor__0[7]),
        .I2(trial[6]),
        .I3(divisor__0[6]),
        .O(\quotient[0]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_32 
       (.I0(trial[5]),
        .I1(divisor__0[5]),
        .I2(trial[4]),
        .I3(divisor__0[4]),
        .O(\quotient[0]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_33 
       (.I0(trial[3]),
        .I1(divisor__0[3]),
        .I2(trial[2]),
        .I3(divisor__0[2]),
        .O(\quotient[0]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_34 
       (.I0(trial[1]),
        .I1(divisor__0[1]),
        .I2(trial[0]),
        .I3(divisor__0[0]),
        .O(\quotient[0]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_35 
       (.I0(divisor__0[7]),
        .I1(trial[7]),
        .I2(divisor__0[6]),
        .I3(trial[6]),
        .O(\quotient[0]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_36 
       (.I0(divisor__0[5]),
        .I1(trial[5]),
        .I2(divisor__0[4]),
        .I3(trial[4]),
        .O(\quotient[0]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_37 
       (.I0(divisor__0[3]),
        .I1(trial[3]),
        .I2(divisor__0[2]),
        .I3(trial[2]),
        .O(\quotient[0]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_38 
       (.I0(divisor__0[1]),
        .I1(trial[1]),
        .I2(divisor__0[0]),
        .I3(trial[0]),
        .O(\quotient[0]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_5 
       (.I0(trial[31]),
        .I1(divisor__0[31]),
        .I2(trial[30]),
        .I3(divisor__0[30]),
        .O(\quotient[0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_6 
       (.I0(trial[29]),
        .I1(divisor__0[29]),
        .I2(trial[28]),
        .I3(divisor__0[28]),
        .O(\quotient[0]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_7 
       (.I0(trial[27]),
        .I1(divisor__0[27]),
        .I2(trial[26]),
        .I3(divisor__0[26]),
        .O(\quotient[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \quotient[0]_i_8 
       (.I0(trial[25]),
        .I1(divisor__0[25]),
        .I2(trial[24]),
        .I3(divisor__0[24]),
        .O(\quotient[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \quotient[0]_i_9 
       (.I0(divisor__0[31]),
        .I1(trial[31]),
        .I2(divisor__0[30]),
        .I3(trial[30]),
        .O(\quotient[0]_i_9_n_0 ));
  FDRE \quotient_reg[0] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(subtract),
        .Q(quotient[0]),
        .R(remainder_r));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \quotient_reg[0]_i_1 
       (.CI(\quotient_reg[0]_i_2_n_0 ),
        .CO({\NLW_quotient_reg[0]_i_1_CO_UNCONNECTED [3:1],subtract}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,trial[32]}),
        .O(\NLW_quotient_reg[0]_i_1_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,\quotient[0]_i_3_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \quotient_reg[0]_i_13 
       (.CI(\quotient_reg[0]_i_22_n_0 ),
        .CO({\quotient_reg[0]_i_13_n_0 ,\quotient_reg[0]_i_13_n_1 ,\quotient_reg[0]_i_13_n_2 ,\quotient_reg[0]_i_13_n_3 }),
        .CYINIT(1'b0),
        .DI({\quotient[0]_i_23_n_0 ,\quotient[0]_i_24_n_0 ,\quotient[0]_i_25_n_0 ,\quotient[0]_i_26_n_0 }),
        .O(\NLW_quotient_reg[0]_i_13_O_UNCONNECTED [3:0]),
        .S({\quotient[0]_i_27_n_0 ,\quotient[0]_i_28_n_0 ,\quotient[0]_i_29_n_0 ,\quotient[0]_i_30_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \quotient_reg[0]_i_2 
       (.CI(\quotient_reg[0]_i_4_n_0 ),
        .CO({\quotient_reg[0]_i_2_n_0 ,\quotient_reg[0]_i_2_n_1 ,\quotient_reg[0]_i_2_n_2 ,\quotient_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\quotient[0]_i_5_n_0 ,\quotient[0]_i_6_n_0 ,\quotient[0]_i_7_n_0 ,\quotient[0]_i_8_n_0 }),
        .O(\NLW_quotient_reg[0]_i_2_O_UNCONNECTED [3:0]),
        .S({\quotient[0]_i_9_n_0 ,\quotient[0]_i_10_n_0 ,\quotient[0]_i_11_n_0 ,\quotient[0]_i_12_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \quotient_reg[0]_i_22 
       (.CI(1'b0),
        .CO({\quotient_reg[0]_i_22_n_0 ,\quotient_reg[0]_i_22_n_1 ,\quotient_reg[0]_i_22_n_2 ,\quotient_reg[0]_i_22_n_3 }),
        .CYINIT(1'b1),
        .DI({\quotient[0]_i_31_n_0 ,\quotient[0]_i_32_n_0 ,\quotient[0]_i_33_n_0 ,\quotient[0]_i_34_n_0 }),
        .O(\NLW_quotient_reg[0]_i_22_O_UNCONNECTED [3:0]),
        .S({\quotient[0]_i_35_n_0 ,\quotient[0]_i_36_n_0 ,\quotient[0]_i_37_n_0 ,\quotient[0]_i_38_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \quotient_reg[0]_i_4 
       (.CI(\quotient_reg[0]_i_13_n_0 ),
        .CO({\quotient_reg[0]_i_4_n_0 ,\quotient_reg[0]_i_4_n_1 ,\quotient_reg[0]_i_4_n_2 ,\quotient_reg[0]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({\quotient[0]_i_14_n_0 ,\quotient[0]_i_15_n_0 ,\quotient[0]_i_16_n_0 ,\quotient[0]_i_17_n_0 }),
        .O(\NLW_quotient_reg[0]_i_4_O_UNCONNECTED [3:0]),
        .S({\quotient[0]_i_18_n_0 ,\quotient[0]_i_19_n_0 ,\quotient[0]_i_20_n_0 ,\quotient[0]_i_21_n_0 }));
  FDRE \quotient_reg[10] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[9]),
        .Q(quotient[10]),
        .R(remainder_r));
  FDRE \quotient_reg[11] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[10]),
        .Q(quotient[11]),
        .R(remainder_r));
  FDRE \quotient_reg[12] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[11]),
        .Q(quotient[12]),
        .R(remainder_r));
  FDRE \quotient_reg[13] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[12]),
        .Q(quotient[13]),
        .R(remainder_r));
  FDRE \quotient_reg[1] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[0]),
        .Q(quotient[1]),
        .R(remainder_r));
  FDRE \quotient_reg[2] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[1]),
        .Q(quotient[2]),
        .R(remainder_r));
  FDRE \quotient_reg[3] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[2]),
        .Q(quotient[3]),
        .R(remainder_r));
  FDRE \quotient_reg[4] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[3]),
        .Q(quotient[4]),
        .R(remainder_r));
  FDRE \quotient_reg[5] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[4]),
        .Q(quotient[5]),
        .R(remainder_r));
  FDRE \quotient_reg[6] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[5]),
        .Q(quotient[6]),
        .R(remainder_r));
  FDRE \quotient_reg[7] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[6]),
        .Q(quotient[7]),
        .R(remainder_r));
  FDRE \quotient_reg[8] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[7]),
        .Q(quotient[8]),
        .R(remainder_r));
  FDRE \quotient_reg[9] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(quotient[8]),
        .Q(quotient[9]),
        .R(remainder_r));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[0]_i_1 
       (.I0(remainder_r1[0]),
        .I1(subtract),
        .I2(trial[0]),
        .O(\remainder_r[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[10]_i_1 
       (.I0(remainder_r1[10]),
        .I1(subtract),
        .I2(trial[10]),
        .O(\remainder_r[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[11]_i_1 
       (.I0(remainder_r1[11]),
        .I1(subtract),
        .I2(trial[11]),
        .O(\remainder_r[11]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[11]_i_3 
       (.I0(trial[11]),
        .I1(divisor__0[11]),
        .O(\remainder_r[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[11]_i_4 
       (.I0(trial[10]),
        .I1(divisor__0[10]),
        .O(\remainder_r[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[11]_i_5 
       (.I0(trial[9]),
        .I1(divisor__0[9]),
        .O(\remainder_r[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[11]_i_6 
       (.I0(trial[8]),
        .I1(divisor__0[8]),
        .O(\remainder_r[11]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[12]_i_1 
       (.I0(remainder_r1[12]),
        .I1(subtract),
        .I2(trial[12]),
        .O(\remainder_r[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[13]_i_1 
       (.I0(remainder_r1[13]),
        .I1(subtract),
        .I2(trial[13]),
        .O(\remainder_r[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[14]_i_1 
       (.I0(remainder_r1[14]),
        .I1(subtract),
        .I2(trial[14]),
        .O(\remainder_r[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[15]_i_1 
       (.I0(remainder_r1[15]),
        .I1(subtract),
        .I2(trial[15]),
        .O(\remainder_r[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[15]_i_3 
       (.I0(trial[15]),
        .I1(divisor__0[15]),
        .O(\remainder_r[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[15]_i_4 
       (.I0(trial[14]),
        .I1(divisor__0[14]),
        .O(\remainder_r[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[15]_i_5 
       (.I0(trial[13]),
        .I1(divisor__0[13]),
        .O(\remainder_r[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[15]_i_6 
       (.I0(trial[12]),
        .I1(divisor__0[12]),
        .O(\remainder_r[15]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[16]_i_1 
       (.I0(remainder_r1[16]),
        .I1(subtract),
        .I2(trial[16]),
        .O(\remainder_r[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[17]_i_1 
       (.I0(remainder_r1[17]),
        .I1(subtract),
        .I2(trial[17]),
        .O(\remainder_r[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[18]_i_1 
       (.I0(remainder_r1[18]),
        .I1(subtract),
        .I2(trial[18]),
        .O(\remainder_r[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[19]_i_1 
       (.I0(remainder_r1[19]),
        .I1(subtract),
        .I2(trial[19]),
        .O(\remainder_r[19]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[19]_i_3 
       (.I0(trial[19]),
        .I1(divisor__0[19]),
        .O(\remainder_r[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[19]_i_4 
       (.I0(trial[18]),
        .I1(divisor__0[18]),
        .O(\remainder_r[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[19]_i_5 
       (.I0(trial[17]),
        .I1(divisor__0[17]),
        .O(\remainder_r[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[19]_i_6 
       (.I0(trial[16]),
        .I1(divisor__0[16]),
        .O(\remainder_r[19]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[1]_i_1 
       (.I0(remainder_r1[1]),
        .I1(subtract),
        .I2(trial[1]),
        .O(\remainder_r[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[20]_i_1 
       (.I0(remainder_r1[20]),
        .I1(subtract),
        .I2(trial[20]),
        .O(\remainder_r[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[21]_i_1 
       (.I0(remainder_r1[21]),
        .I1(subtract),
        .I2(trial[21]),
        .O(\remainder_r[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[22]_i_1 
       (.I0(remainder_r1[22]),
        .I1(subtract),
        .I2(trial[22]),
        .O(\remainder_r[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[23]_i_1 
       (.I0(remainder_r1[23]),
        .I1(subtract),
        .I2(trial[23]),
        .O(\remainder_r[23]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[23]_i_3 
       (.I0(trial[23]),
        .I1(divisor__0[23]),
        .O(\remainder_r[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[23]_i_4 
       (.I0(trial[22]),
        .I1(divisor__0[22]),
        .O(\remainder_r[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[23]_i_5 
       (.I0(trial[21]),
        .I1(divisor__0[21]),
        .O(\remainder_r[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[23]_i_6 
       (.I0(trial[20]),
        .I1(divisor__0[20]),
        .O(\remainder_r[23]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[24]_i_1 
       (.I0(remainder_r1[24]),
        .I1(subtract),
        .I2(trial[24]),
        .O(\remainder_r[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[25]_i_1 
       (.I0(remainder_r1[25]),
        .I1(subtract),
        .I2(trial[25]),
        .O(\remainder_r[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[26]_i_1 
       (.I0(remainder_r1[26]),
        .I1(subtract),
        .I2(trial[26]),
        .O(\remainder_r[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[27]_i_1 
       (.I0(remainder_r1[27]),
        .I1(subtract),
        .I2(trial[27]),
        .O(\remainder_r[27]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[27]_i_3 
       (.I0(trial[27]),
        .I1(divisor__0[27]),
        .O(\remainder_r[27]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[27]_i_4 
       (.I0(trial[26]),
        .I1(divisor__0[26]),
        .O(\remainder_r[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[27]_i_5 
       (.I0(trial[25]),
        .I1(divisor__0[25]),
        .O(\remainder_r[27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[27]_i_6 
       (.I0(trial[24]),
        .I1(divisor__0[24]),
        .O(\remainder_r[27]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[28]_i_1 
       (.I0(remainder_r1[28]),
        .I1(subtract),
        .I2(trial[28]),
        .O(\remainder_r[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[29]_i_1 
       (.I0(remainder_r1[29]),
        .I1(subtract),
        .I2(trial[29]),
        .O(\remainder_r[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[2]_i_1 
       (.I0(remainder_r1[2]),
        .I1(subtract),
        .I2(trial[2]),
        .O(\remainder_r[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[30]_i_1 
       (.I0(remainder_r1[30]),
        .I1(subtract),
        .I2(trial[30]),
        .O(\remainder_r[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[31]_i_1 
       (.I0(remainder_r1[31]),
        .I1(subtract),
        .I2(trial[31]),
        .O(\remainder_r[31]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[31]_i_3 
       (.I0(divisor__0[31]),
        .I1(trial[31]),
        .O(\remainder_r[31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[31]_i_4 
       (.I0(trial[30]),
        .I1(divisor__0[30]),
        .O(\remainder_r[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[31]_i_5 
       (.I0(trial[29]),
        .I1(divisor__0[29]),
        .O(\remainder_r[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[31]_i_6 
       (.I0(trial[28]),
        .I1(divisor__0[28]),
        .O(\remainder_r[31]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[3]_i_1 
       (.I0(remainder_r1[3]),
        .I1(subtract),
        .I2(trial[3]),
        .O(\remainder_r[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[3]_i_3 
       (.I0(trial[3]),
        .I1(divisor__0[3]),
        .O(\remainder_r[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[3]_i_4 
       (.I0(trial[2]),
        .I1(divisor__0[2]),
        .O(\remainder_r[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[3]_i_5 
       (.I0(trial[1]),
        .I1(divisor__0[1]),
        .O(\remainder_r[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[3]_i_6 
       (.I0(trial[0]),
        .I1(divisor__0[0]),
        .O(\remainder_r[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[4]_i_1 
       (.I0(remainder_r1[4]),
        .I1(subtract),
        .I2(trial[4]),
        .O(\remainder_r[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[5]_i_1 
       (.I0(remainder_r1[5]),
        .I1(subtract),
        .I2(trial[5]),
        .O(\remainder_r[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[6]_i_1 
       (.I0(remainder_r1[6]),
        .I1(subtract),
        .I2(trial[6]),
        .O(\remainder_r[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[7]_i_1 
       (.I0(remainder_r1[7]),
        .I1(subtract),
        .I2(trial[7]),
        .O(\remainder_r[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[7]_i_3 
       (.I0(trial[7]),
        .I1(divisor__0[7]),
        .O(\remainder_r[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[7]_i_4 
       (.I0(trial[6]),
        .I1(divisor__0[6]),
        .O(\remainder_r[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[7]_i_5 
       (.I0(trial[5]),
        .I1(divisor__0[5]),
        .O(\remainder_r[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \remainder_r[7]_i_6 
       (.I0(trial[4]),
        .I1(divisor__0[4]),
        .O(\remainder_r[7]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[8]_i_1 
       (.I0(remainder_r1[8]),
        .I1(subtract),
        .I2(trial[8]),
        .O(\remainder_r[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \remainder_r[9]_i_1 
       (.I0(remainder_r1[9]),
        .I1(subtract),
        .I2(trial[9]),
        .O(\remainder_r[9]_i_1_n_0 ));
  FDRE \remainder_r_reg[0] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[0]_i_1_n_0 ),
        .Q(trial[1]),
        .R(remainder_r));
  FDRE \remainder_r_reg[10] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[10]_i_1_n_0 ),
        .Q(trial[11]),
        .R(remainder_r));
  FDRE \remainder_r_reg[11] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[11]_i_1_n_0 ),
        .Q(trial[12]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[11]_i_2 
       (.CI(\remainder_r_reg[7]_i_2_n_0 ),
        .CO({\remainder_r_reg[11]_i_2_n_0 ,\remainder_r_reg[11]_i_2_n_1 ,\remainder_r_reg[11]_i_2_n_2 ,\remainder_r_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(trial[11:8]),
        .O(remainder_r1[11:8]),
        .S({\remainder_r[11]_i_3_n_0 ,\remainder_r[11]_i_4_n_0 ,\remainder_r[11]_i_5_n_0 ,\remainder_r[11]_i_6_n_0 }));
  FDRE \remainder_r_reg[12] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[12]_i_1_n_0 ),
        .Q(trial[13]),
        .R(remainder_r));
  FDRE \remainder_r_reg[13] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[13]_i_1_n_0 ),
        .Q(trial[14]),
        .R(remainder_r));
  FDRE \remainder_r_reg[14] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[14]_i_1_n_0 ),
        .Q(trial[15]),
        .R(remainder_r));
  FDRE \remainder_r_reg[15] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[15]_i_1_n_0 ),
        .Q(trial[16]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[15]_i_2 
       (.CI(\remainder_r_reg[11]_i_2_n_0 ),
        .CO({\remainder_r_reg[15]_i_2_n_0 ,\remainder_r_reg[15]_i_2_n_1 ,\remainder_r_reg[15]_i_2_n_2 ,\remainder_r_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(trial[15:12]),
        .O(remainder_r1[15:12]),
        .S({\remainder_r[15]_i_3_n_0 ,\remainder_r[15]_i_4_n_0 ,\remainder_r[15]_i_5_n_0 ,\remainder_r[15]_i_6_n_0 }));
  FDRE \remainder_r_reg[16] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[16]_i_1_n_0 ),
        .Q(trial[17]),
        .R(remainder_r));
  FDRE \remainder_r_reg[17] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[17]_i_1_n_0 ),
        .Q(trial[18]),
        .R(remainder_r));
  FDRE \remainder_r_reg[18] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[18]_i_1_n_0 ),
        .Q(trial[19]),
        .R(remainder_r));
  FDRE \remainder_r_reg[19] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[19]_i_1_n_0 ),
        .Q(trial[20]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[19]_i_2 
       (.CI(\remainder_r_reg[15]_i_2_n_0 ),
        .CO({\remainder_r_reg[19]_i_2_n_0 ,\remainder_r_reg[19]_i_2_n_1 ,\remainder_r_reg[19]_i_2_n_2 ,\remainder_r_reg[19]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(trial[19:16]),
        .O(remainder_r1[19:16]),
        .S({\remainder_r[19]_i_3_n_0 ,\remainder_r[19]_i_4_n_0 ,\remainder_r[19]_i_5_n_0 ,\remainder_r[19]_i_6_n_0 }));
  FDRE \remainder_r_reg[1] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[1]_i_1_n_0 ),
        .Q(trial[2]),
        .R(remainder_r));
  FDRE \remainder_r_reg[20] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[20]_i_1_n_0 ),
        .Q(trial[21]),
        .R(remainder_r));
  FDRE \remainder_r_reg[21] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[21]_i_1_n_0 ),
        .Q(trial[22]),
        .R(remainder_r));
  FDRE \remainder_r_reg[22] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[22]_i_1_n_0 ),
        .Q(trial[23]),
        .R(remainder_r));
  FDRE \remainder_r_reg[23] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[23]_i_1_n_0 ),
        .Q(trial[24]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[23]_i_2 
       (.CI(\remainder_r_reg[19]_i_2_n_0 ),
        .CO({\remainder_r_reg[23]_i_2_n_0 ,\remainder_r_reg[23]_i_2_n_1 ,\remainder_r_reg[23]_i_2_n_2 ,\remainder_r_reg[23]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(trial[23:20]),
        .O(remainder_r1[23:20]),
        .S({\remainder_r[23]_i_3_n_0 ,\remainder_r[23]_i_4_n_0 ,\remainder_r[23]_i_5_n_0 ,\remainder_r[23]_i_6_n_0 }));
  FDRE \remainder_r_reg[24] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[24]_i_1_n_0 ),
        .Q(trial[25]),
        .R(remainder_r));
  FDRE \remainder_r_reg[25] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[25]_i_1_n_0 ),
        .Q(trial[26]),
        .R(remainder_r));
  FDRE \remainder_r_reg[26] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[26]_i_1_n_0 ),
        .Q(trial[27]),
        .R(remainder_r));
  FDRE \remainder_r_reg[27] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[27]_i_1_n_0 ),
        .Q(trial[28]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[27]_i_2 
       (.CI(\remainder_r_reg[23]_i_2_n_0 ),
        .CO({\remainder_r_reg[27]_i_2_n_0 ,\remainder_r_reg[27]_i_2_n_1 ,\remainder_r_reg[27]_i_2_n_2 ,\remainder_r_reg[27]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(trial[27:24]),
        .O(remainder_r1[27:24]),
        .S({\remainder_r[27]_i_3_n_0 ,\remainder_r[27]_i_4_n_0 ,\remainder_r[27]_i_5_n_0 ,\remainder_r[27]_i_6_n_0 }));
  FDRE \remainder_r_reg[28] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[28]_i_1_n_0 ),
        .Q(trial[29]),
        .R(remainder_r));
  FDRE \remainder_r_reg[29] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[29]_i_1_n_0 ),
        .Q(trial[30]),
        .R(remainder_r));
  FDRE \remainder_r_reg[2] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[2]_i_1_n_0 ),
        .Q(trial[3]),
        .R(remainder_r));
  FDRE \remainder_r_reg[30] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[30]_i_1_n_0 ),
        .Q(trial[31]),
        .R(remainder_r));
  FDRE \remainder_r_reg[31] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[31]_i_1_n_0 ),
        .Q(trial[32]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[31]_i_2 
       (.CI(\remainder_r_reg[27]_i_2_n_0 ),
        .CO({\NLW_remainder_r_reg[31]_i_2_CO_UNCONNECTED [3],\remainder_r_reg[31]_i_2_n_1 ,\remainder_r_reg[31]_i_2_n_2 ,\remainder_r_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,trial[30:28]}),
        .O(remainder_r1[31:28]),
        .S({\remainder_r[31]_i_3_n_0 ,\remainder_r[31]_i_4_n_0 ,\remainder_r[31]_i_5_n_0 ,\remainder_r[31]_i_6_n_0 }));
  FDRE \remainder_r_reg[3] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[3]_i_1_n_0 ),
        .Q(trial[4]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\remainder_r_reg[3]_i_2_n_0 ,\remainder_r_reg[3]_i_2_n_1 ,\remainder_r_reg[3]_i_2_n_2 ,\remainder_r_reg[3]_i_2_n_3 }),
        .CYINIT(1'b1),
        .DI(trial[3:0]),
        .O(remainder_r1[3:0]),
        .S({\remainder_r[3]_i_3_n_0 ,\remainder_r[3]_i_4_n_0 ,\remainder_r[3]_i_5_n_0 ,\remainder_r[3]_i_6_n_0 }));
  FDRE \remainder_r_reg[4] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[4]_i_1_n_0 ),
        .Q(trial[5]),
        .R(remainder_r));
  FDRE \remainder_r_reg[5] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[5]_i_1_n_0 ),
        .Q(trial[6]),
        .R(remainder_r));
  FDRE \remainder_r_reg[6] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[6]_i_1_n_0 ),
        .Q(trial[7]),
        .R(remainder_r));
  FDRE \remainder_r_reg[7] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[7]_i_1_n_0 ),
        .Q(trial[8]),
        .R(remainder_r));
  CARRY4 \remainder_r_reg[7]_i_2 
       (.CI(\remainder_r_reg[3]_i_2_n_0 ),
        .CO({\remainder_r_reg[7]_i_2_n_0 ,\remainder_r_reg[7]_i_2_n_1 ,\remainder_r_reg[7]_i_2_n_2 ,\remainder_r_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(trial[7:4]),
        .O(remainder_r1[7:4]),
        .S({\remainder_r[7]_i_3_n_0 ,\remainder_r[7]_i_4_n_0 ,\remainder_r[7]_i_5_n_0 ,\remainder_r[7]_i_6_n_0 }));
  FDRE \remainder_r_reg[8] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[8]_i_1_n_0 ),
        .Q(trial[9]),
        .R(remainder_r));
  FDRE \remainder_r_reg[9] 
       (.C(aclk),
        .CE(busy_reg_0),
        .D(\remainder_r[9]_i_1_n_0 ),
        .Q(trial[10]),
        .R(remainder_r));
  LUT5 #(
    .INIT(32'h00008A00)) 
    \rr_count[0]_i_1 
       (.I0(\rr_count[0]_i_3_n_0 ),
        .I1(m_axis_tready),
        .I2(m_axis_tvalid_reg_0),
        .I3(det_v),
        .I4(busy_reg_0),
        .O(rr_count));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rr_count[0]_i_10 
       (.I0(rr_count_reg[5]),
        .I1(rr_count_reg[4]),
        .I2(rr_count_reg[7]),
        .I3(rr_count_reg[6]),
        .O(\rr_count[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rr_count[0]_i_11 
       (.I0(rr_count_reg[29]),
        .I1(rr_count_reg[28]),
        .I2(rr_count_reg[31]),
        .I3(rr_count_reg[30]),
        .O(\rr_count[0]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rr_count[0]_i_12 
       (.I0(rr_count_reg[21]),
        .I1(rr_count_reg[20]),
        .I2(rr_count_reg[23]),
        .I3(rr_count_reg[22]),
        .O(\rr_count[0]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \rr_count[0]_i_3 
       (.I0(\rr_count[0]_i_5_n_0 ),
        .I1(\rr_count[0]_i_6_n_0 ),
        .I2(\rr_count[0]_i_7_n_0 ),
        .I3(\rr_count[0]_i_8_n_0 ),
        .O(\rr_count[0]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rr_count[0]_i_4 
       (.I0(rr_count_reg[0]),
        .O(\rr_count[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \rr_count[0]_i_5 
       (.I0(rr_count_reg[10]),
        .I1(rr_count_reg[11]),
        .I2(rr_count_reg[8]),
        .I3(rr_count_reg[9]),
        .I4(\rr_count[0]_i_9_n_0 ),
        .O(\rr_count[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \rr_count[0]_i_6 
       (.I0(rr_count_reg[2]),
        .I1(rr_count_reg[3]),
        .I2(rr_count_reg[0]),
        .I3(rr_count_reg[1]),
        .I4(\rr_count[0]_i_10_n_0 ),
        .O(\rr_count[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \rr_count[0]_i_7 
       (.I0(rr_count_reg[26]),
        .I1(rr_count_reg[27]),
        .I2(rr_count_reg[24]),
        .I3(rr_count_reg[25]),
        .I4(\rr_count[0]_i_11_n_0 ),
        .O(\rr_count[0]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \rr_count[0]_i_8 
       (.I0(rr_count_reg[18]),
        .I1(rr_count_reg[19]),
        .I2(rr_count_reg[16]),
        .I3(rr_count_reg[17]),
        .I4(\rr_count[0]_i_12_n_0 ),
        .O(\rr_count[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rr_count[0]_i_9 
       (.I0(rr_count_reg[13]),
        .I1(rr_count_reg[12]),
        .I2(rr_count_reg[15]),
        .I3(rr_count_reg[14]),
        .O(\rr_count[0]_i_9_n_0 ));
  FDRE \rr_count_reg[0] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[0]_i_2_n_7 ),
        .Q(rr_count_reg[0]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\rr_count_reg[0]_i_2_n_0 ,\rr_count_reg[0]_i_2_n_1 ,\rr_count_reg[0]_i_2_n_2 ,\rr_count_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\rr_count_reg[0]_i_2_n_4 ,\rr_count_reg[0]_i_2_n_5 ,\rr_count_reg[0]_i_2_n_6 ,\rr_count_reg[0]_i_2_n_7 }),
        .S({rr_count_reg[3:1],\rr_count[0]_i_4_n_0 }));
  FDRE \rr_count_reg[10] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[8]_i_1_n_5 ),
        .Q(rr_count_reg[10]),
        .R(remainder_r));
  FDRE \rr_count_reg[11] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[8]_i_1_n_4 ),
        .Q(rr_count_reg[11]),
        .R(remainder_r));
  FDRE \rr_count_reg[12] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[12]_i_1_n_7 ),
        .Q(rr_count_reg[12]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[12]_i_1 
       (.CI(\rr_count_reg[8]_i_1_n_0 ),
        .CO({\rr_count_reg[12]_i_1_n_0 ,\rr_count_reg[12]_i_1_n_1 ,\rr_count_reg[12]_i_1_n_2 ,\rr_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[12]_i_1_n_4 ,\rr_count_reg[12]_i_1_n_5 ,\rr_count_reg[12]_i_1_n_6 ,\rr_count_reg[12]_i_1_n_7 }),
        .S(rr_count_reg[15:12]));
  FDRE \rr_count_reg[13] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[12]_i_1_n_6 ),
        .Q(rr_count_reg[13]),
        .R(remainder_r));
  FDRE \rr_count_reg[14] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[12]_i_1_n_5 ),
        .Q(rr_count_reg[14]),
        .R(remainder_r));
  FDRE \rr_count_reg[15] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[12]_i_1_n_4 ),
        .Q(rr_count_reg[15]),
        .R(remainder_r));
  FDRE \rr_count_reg[16] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[16]_i_1_n_7 ),
        .Q(rr_count_reg[16]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[16]_i_1 
       (.CI(\rr_count_reg[12]_i_1_n_0 ),
        .CO({\rr_count_reg[16]_i_1_n_0 ,\rr_count_reg[16]_i_1_n_1 ,\rr_count_reg[16]_i_1_n_2 ,\rr_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[16]_i_1_n_4 ,\rr_count_reg[16]_i_1_n_5 ,\rr_count_reg[16]_i_1_n_6 ,\rr_count_reg[16]_i_1_n_7 }),
        .S(rr_count_reg[19:16]));
  FDRE \rr_count_reg[17] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[16]_i_1_n_6 ),
        .Q(rr_count_reg[17]),
        .R(remainder_r));
  FDRE \rr_count_reg[18] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[16]_i_1_n_5 ),
        .Q(rr_count_reg[18]),
        .R(remainder_r));
  FDRE \rr_count_reg[19] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[16]_i_1_n_4 ),
        .Q(rr_count_reg[19]),
        .R(remainder_r));
  FDRE \rr_count_reg[1] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[0]_i_2_n_6 ),
        .Q(rr_count_reg[1]),
        .R(remainder_r));
  FDRE \rr_count_reg[20] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[20]_i_1_n_7 ),
        .Q(rr_count_reg[20]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[20]_i_1 
       (.CI(\rr_count_reg[16]_i_1_n_0 ),
        .CO({\rr_count_reg[20]_i_1_n_0 ,\rr_count_reg[20]_i_1_n_1 ,\rr_count_reg[20]_i_1_n_2 ,\rr_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[20]_i_1_n_4 ,\rr_count_reg[20]_i_1_n_5 ,\rr_count_reg[20]_i_1_n_6 ,\rr_count_reg[20]_i_1_n_7 }),
        .S(rr_count_reg[23:20]));
  FDRE \rr_count_reg[21] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[20]_i_1_n_6 ),
        .Q(rr_count_reg[21]),
        .R(remainder_r));
  FDRE \rr_count_reg[22] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[20]_i_1_n_5 ),
        .Q(rr_count_reg[22]),
        .R(remainder_r));
  FDRE \rr_count_reg[23] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[20]_i_1_n_4 ),
        .Q(rr_count_reg[23]),
        .R(remainder_r));
  FDRE \rr_count_reg[24] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[24]_i_1_n_7 ),
        .Q(rr_count_reg[24]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[24]_i_1 
       (.CI(\rr_count_reg[20]_i_1_n_0 ),
        .CO({\rr_count_reg[24]_i_1_n_0 ,\rr_count_reg[24]_i_1_n_1 ,\rr_count_reg[24]_i_1_n_2 ,\rr_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[24]_i_1_n_4 ,\rr_count_reg[24]_i_1_n_5 ,\rr_count_reg[24]_i_1_n_6 ,\rr_count_reg[24]_i_1_n_7 }),
        .S(rr_count_reg[27:24]));
  FDRE \rr_count_reg[25] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[24]_i_1_n_6 ),
        .Q(rr_count_reg[25]),
        .R(remainder_r));
  FDRE \rr_count_reg[26] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[24]_i_1_n_5 ),
        .Q(rr_count_reg[26]),
        .R(remainder_r));
  FDRE \rr_count_reg[27] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[24]_i_1_n_4 ),
        .Q(rr_count_reg[27]),
        .R(remainder_r));
  FDRE \rr_count_reg[28] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[28]_i_1_n_7 ),
        .Q(rr_count_reg[28]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[28]_i_1 
       (.CI(\rr_count_reg[24]_i_1_n_0 ),
        .CO({\NLW_rr_count_reg[28]_i_1_CO_UNCONNECTED [3],\rr_count_reg[28]_i_1_n_1 ,\rr_count_reg[28]_i_1_n_2 ,\rr_count_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[28]_i_1_n_4 ,\rr_count_reg[28]_i_1_n_5 ,\rr_count_reg[28]_i_1_n_6 ,\rr_count_reg[28]_i_1_n_7 }),
        .S(rr_count_reg[31:28]));
  FDRE \rr_count_reg[29] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[28]_i_1_n_6 ),
        .Q(rr_count_reg[29]),
        .R(remainder_r));
  FDRE \rr_count_reg[2] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[0]_i_2_n_5 ),
        .Q(rr_count_reg[2]),
        .R(remainder_r));
  FDRE \rr_count_reg[30] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[28]_i_1_n_5 ),
        .Q(rr_count_reg[30]),
        .R(remainder_r));
  FDRE \rr_count_reg[31] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[28]_i_1_n_4 ),
        .Q(rr_count_reg[31]),
        .R(remainder_r));
  FDRE \rr_count_reg[3] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[0]_i_2_n_4 ),
        .Q(rr_count_reg[3]),
        .R(remainder_r));
  FDRE \rr_count_reg[4] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[4]_i_1_n_7 ),
        .Q(rr_count_reg[4]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[4]_i_1 
       (.CI(\rr_count_reg[0]_i_2_n_0 ),
        .CO({\rr_count_reg[4]_i_1_n_0 ,\rr_count_reg[4]_i_1_n_1 ,\rr_count_reg[4]_i_1_n_2 ,\rr_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[4]_i_1_n_4 ,\rr_count_reg[4]_i_1_n_5 ,\rr_count_reg[4]_i_1_n_6 ,\rr_count_reg[4]_i_1_n_7 }),
        .S(rr_count_reg[7:4]));
  FDRE \rr_count_reg[5] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[4]_i_1_n_6 ),
        .Q(rr_count_reg[5]),
        .R(remainder_r));
  FDRE \rr_count_reg[6] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[4]_i_1_n_5 ),
        .Q(rr_count_reg[6]),
        .R(remainder_r));
  FDRE \rr_count_reg[7] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[4]_i_1_n_4 ),
        .Q(rr_count_reg[7]),
        .R(remainder_r));
  FDRE \rr_count_reg[8] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[8]_i_1_n_7 ),
        .Q(rr_count_reg[8]),
        .R(remainder_r));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_count_reg[8]_i_1 
       (.CI(\rr_count_reg[4]_i_1_n_0 ),
        .CO({\rr_count_reg[8]_i_1_n_0 ,\rr_count_reg[8]_i_1_n_1 ,\rr_count_reg[8]_i_1_n_2 ,\rr_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rr_count_reg[8]_i_1_n_4 ,\rr_count_reg[8]_i_1_n_5 ,\rr_count_reg[8]_i_1_n_6 ,\rr_count_reg[8]_i_1_n_7 }),
        .S(rr_count_reg[11:8]));
  FDRE \rr_count_reg[9] 
       (.C(aclk),
        .CE(rr_count),
        .D(\rr_count_reg[8]_i_1_n_6 ),
        .Q(rr_count_reg[9]),
        .R(remainder_r));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][0]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][0]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[2]),
        .Q(\rr_hist_reg[5][0]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][0]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[0]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[2]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][10]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][10]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[12]),
        .Q(\rr_hist_reg[5][10]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][10]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[10]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[12]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[13]),
        .Q(\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[11]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[11:8]),
        .S(rr_count_reg[11:8]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][12]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][12]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[14]),
        .Q(\rr_hist_reg[5][12]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][12]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[12]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[14]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][13]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][13]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[15]),
        .Q(\rr_hist_reg[5][13]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][13]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[13]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[15]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][14]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][14]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[16]),
        .Q(\rr_hist_reg[5][14]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][14]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[14]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[16]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[17]),
        .Q(\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[15]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[15:12]),
        .S(rr_count_reg[15:12]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][16]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][16]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[18]),
        .Q(\rr_hist_reg[5][16]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][16]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[16]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[18]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][17]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][17]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[19]),
        .Q(\rr_hist_reg[5][17]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][17]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[17]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[19]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][18]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][18]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[20]),
        .Q(\rr_hist_reg[5][18]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][18]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[18]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[20]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[21]),
        .Q(\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[19]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[21]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[19:16]),
        .S(rr_count_reg[19:16]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][1]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][1]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[3]),
        .Q(\rr_hist_reg[5][1]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][1]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[1]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[3]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][20]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][20]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[22]),
        .Q(\rr_hist_reg[5][20]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][20]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[20]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[22]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][21]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][21]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[23]),
        .Q(\rr_hist_reg[5][21]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][21]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[21]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[23]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][22]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][22]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[24]),
        .Q(\rr_hist_reg[5][22]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][22]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[22]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[24]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[25]),
        .Q(\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[23]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[25]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[23:20]),
        .S(rr_count_reg[23:20]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][24]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][24]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[26]),
        .Q(\rr_hist_reg[5][24]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][24]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[24]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[26]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][25]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][25]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[27]),
        .Q(\rr_hist_reg[5][25]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][25]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[25]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[27]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][26]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][26]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[28]),
        .Q(\rr_hist_reg[5][26]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][26]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[26]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[28]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[29]),
        .Q(\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[27]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[29]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[27:24]),
        .S(rr_count_reg[27:24]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][28]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][28]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[30]),
        .Q(\rr_hist_reg[5][28]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][28]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[28]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[30]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][29]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][29]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[31]),
        .Q(\rr_hist_reg[5][29]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][29]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[29]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[31]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][2]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][2]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[4]),
        .Q(\rr_hist_reg[5][2]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][2]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[2]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[4]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][30]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][30]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[32]),
        .Q(\rr_hist_reg[5][30]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][30]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[30]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[32]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[33]),
        .Q(\rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[31]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[33]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\NLW_rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_CO_UNCONNECTED [3],\rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[31:28]),
        .S(rr_count_reg[31:28]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[5]),
        .Q(\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[3]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(1'b0),
        .CO({\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,rr_count_reg[0]}),
        .O(rr_now0[3:0]),
        .S({rr_count_reg[3:1],\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_3_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_3 
       (.I0(rr_count_reg[0]),
        .I1(\rr_count[0]_i_3_n_0 ),
        .O(\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_3_n_0 ));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][4]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][4]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[6]),
        .Q(\rr_hist_reg[5][4]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][4]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[4]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[6]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][5]_srl6____inst_u_cls_rr_hist_reg_s_136 " *) 
  SRL16E \rr_hist_reg[5][5]_srl6____inst_u_cls_rr_hist_reg_s_136 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[7]),
        .Q(\rr_hist_reg[5][5]_srl6____inst_u_cls_rr_hist_reg_s_136_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rr_hist_reg[5][5]_srl6____inst_u_cls_rr_hist_reg_s_136_i_1 
       (.I0(rr_now0[5]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[7]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][6]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][6]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[8]),
        .Q(\rr_hist_reg[5][6]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][6]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[6]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[8]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[9]),
        .Q(\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[7]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2 
       (.CI(\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ),
        .CO({\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_0 ,\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_1 ,\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_2 ,\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rr_now0[7:4]),
        .S(rr_count_reg[7:4]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][8]_srl6____inst_u_cls_rr_hist_reg_s_136 " *) 
  SRL16E \rr_hist_reg[5][8]_srl6____inst_u_cls_rr_hist_reg_s_136 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[10]),
        .Q(\rr_hist_reg[5][8]_srl6____inst_u_cls_rr_hist_reg_s_136_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rr_hist_reg[5][8]_srl6____inst_u_cls_rr_hist_reg_s_136_i_1 
       (.I0(rr_now0[8]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[10]));
  (* srl_bus_name = "\\inst/u_cls/rr_hist_reg[5] " *) 
  (* srl_name = "\\inst/u_cls/rr_hist_reg[5][9]_srl6___inst_u_cls_rr_hist_reg_r_130 " *) 
  SRL16E \rr_hist_reg[5][9]_srl6___inst_u_cls_rr_hist_reg_r_130 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(rr_hist),
        .CLK(aclk),
        .D(rr_times50[11]),
        .Q(\rr_hist_reg[5][9]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rr_hist_reg[5][9]_srl6___inst_u_cls_rr_hist_reg_r_130_i_1 
       (.I0(rr_now0[9]),
        .I1(have_beat_reg_n_0),
        .O(rr_times50[11]));
  FDRE \rr_hist_reg[6][0]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][0]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][0]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][10]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][10]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][10]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][11]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][11]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][11]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][12]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][12]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][12]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][13]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][13]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][13]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][14]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][14]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][14]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][15]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][15]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][15]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][16]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][16]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][16]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][17]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][17]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][17]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][18]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][18]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][18]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][19]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][19]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][19]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][1]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][1]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][1]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][20]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][20]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][20]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][21]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][21]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][21]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][22]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][22]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][22]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][23]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][23]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][23]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][24]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][24]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][24]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][25]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][25]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][25]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][26]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][26]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][26]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][27]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][27]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][27]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][28]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][28]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][28]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][29]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][29]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][29]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][2]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][2]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][2]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][30]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][30]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][30]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][31]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][31]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][31]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][3]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][3]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][3]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][4]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][4]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][4]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][5]_inst_u_cls_rr_hist_reg_s_137 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][5]_srl6____inst_u_cls_rr_hist_reg_s_136_n_0 ),
        .Q(\rr_hist_reg[6][5]_inst_u_cls_rr_hist_reg_s_137_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][6]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][6]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][6]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][7]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][7]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][7]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][8]_inst_u_cls_rr_hist_reg_s_137 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][8]_srl6____inst_u_cls_rr_hist_reg_s_136_n_0 ),
        .Q(\rr_hist_reg[6][8]_inst_u_cls_rr_hist_reg_s_137_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[6][9]_inst_u_cls_rr_hist_reg_r_131 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_hist_reg[5][9]_srl6___inst_u_cls_rr_hist_reg_r_130_n_0 ),
        .Q(\rr_hist_reg[6][9]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .R(1'b0));
  FDRE \rr_hist_reg[7][0] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__28_n_0),
        .Q(\rr_hist_reg[7]_5 [0]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][10] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__20_n_0),
        .Q(\rr_hist_reg[7]_5 [10]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][11] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__19_n_0),
        .Q(\rr_hist_reg[7]_5 [11]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][12] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__18_n_0),
        .Q(\rr_hist_reg[7]_5 [12]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][13] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__17_n_0),
        .Q(\rr_hist_reg[7]_5 [13]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][14] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__16_n_0),
        .Q(\rr_hist_reg[7]_5 [14]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][15] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__15_n_0),
        .Q(\rr_hist_reg[7]_5 [15]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][16] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__14_n_0),
        .Q(\rr_hist_reg[7]_5 [16]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][17] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__13_n_0),
        .Q(\rr_hist_reg[7]_5 [17]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][18] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__12_n_0),
        .Q(\rr_hist_reg[7]_5 [18]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][19] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__11_n_0),
        .Q(\rr_hist_reg[7]_5 [19]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][1] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__27_n_0),
        .Q(\rr_hist_reg[7]_5 [1]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][20] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__10_n_0),
        .Q(\rr_hist_reg[7]_5 [20]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][21] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__9_n_0),
        .Q(\rr_hist_reg[7]_5 [21]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][22] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__8_n_0),
        .Q(\rr_hist_reg[7]_5 [22]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][23] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__7_n_0),
        .Q(\rr_hist_reg[7]_5 [23]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][24] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__6_n_0),
        .Q(\rr_hist_reg[7]_5 [24]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][25] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__5_n_0),
        .Q(\rr_hist_reg[7]_5 [25]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][26] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__4_n_0),
        .Q(\rr_hist_reg[7]_5 [26]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][27] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__3_n_0),
        .Q(\rr_hist_reg[7]_5 [27]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][28] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__2_n_0),
        .Q(\rr_hist_reg[7]_5 [28]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][29] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__1_n_0),
        .Q(\rr_hist_reg[7]_5 [29]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][2] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__26_n_0),
        .Q(\rr_hist_reg[7]_5 [2]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][30] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__0_n_0),
        .Q(\rr_hist_reg[7]_5 [30]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][31] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate_n_0),
        .Q(\rr_hist_reg[7]_5 [31]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][3] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__25_n_0),
        .Q(\rr_hist_reg[7]_5 [3]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][4] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__24_n_0),
        .Q(\rr_hist_reg[7]_5 [4]),
        .R(p_0_in));
  FDSE \rr_hist_reg[7][5] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__30_n_0),
        .Q(\rr_hist_reg[7]_5 [5]),
        .S(p_0_in));
  FDRE \rr_hist_reg[7][6] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__23_n_0),
        .Q(\rr_hist_reg[7]_5 [6]),
        .R(p_0_in));
  FDRE \rr_hist_reg[7][7] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__22_n_0),
        .Q(\rr_hist_reg[7]_5 [7]),
        .R(p_0_in));
  FDSE \rr_hist_reg[7][8] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__29_n_0),
        .Q(\rr_hist_reg[7]_5 [8]),
        .S(p_0_in));
  FDRE \rr_hist_reg[7][9] 
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_gate__21_n_0),
        .Q(\rr_hist_reg[7]_5 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate
       (.I0(\rr_hist_reg[6][31]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__0
       (.I0(\rr_hist_reg[6][30]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__1
       (.I0(\rr_hist_reg[6][29]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__10
       (.I0(\rr_hist_reg[6][20]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__11
       (.I0(\rr_hist_reg[6][19]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__12
       (.I0(\rr_hist_reg[6][18]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__13
       (.I0(\rr_hist_reg[6][17]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__14
       (.I0(\rr_hist_reg[6][16]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__15
       (.I0(\rr_hist_reg[6][15]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__16
       (.I0(\rr_hist_reg[6][14]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__17
       (.I0(\rr_hist_reg[6][13]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__18
       (.I0(\rr_hist_reg[6][12]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__19
       (.I0(\rr_hist_reg[6][11]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__2
       (.I0(\rr_hist_reg[6][28]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__20
       (.I0(\rr_hist_reg[6][10]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__20_n_0));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__21
       (.I0(\rr_hist_reg[6][9]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__21_n_0));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__22
       (.I0(\rr_hist_reg[6][7]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__22_n_0));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__23
       (.I0(\rr_hist_reg[6][6]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__23_n_0));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__24
       (.I0(\rr_hist_reg[6][4]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__24_n_0));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__25
       (.I0(\rr_hist_reg[6][3]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__25_n_0));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__26
       (.I0(\rr_hist_reg[6][2]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__26_n_0));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__27
       (.I0(\rr_hist_reg[6][1]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__27_n_0));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__28
       (.I0(\rr_hist_reg[6][0]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__28_n_0));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'hE)) 
    rr_hist_reg_gate__29
       (.I0(\rr_hist_reg[6][8]_inst_u_cls_rr_hist_reg_s_137_n_0 ),
        .I1(rr_hist_reg_s_137_n_0),
        .O(rr_hist_reg_gate__29_n_0));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__3
       (.I0(\rr_hist_reg[6][27]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'hE)) 
    rr_hist_reg_gate__30
       (.I0(\rr_hist_reg[6][5]_inst_u_cls_rr_hist_reg_s_137_n_0 ),
        .I1(rr_hist_reg_s_137_n_0),
        .O(rr_hist_reg_gate__30_n_0));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__4
       (.I0(\rr_hist_reg[6][26]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__5
       (.I0(\rr_hist_reg[6][25]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__6
       (.I0(\rr_hist_reg[6][24]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__7
       (.I0(\rr_hist_reg[6][23]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__8
       (.I0(\rr_hist_reg[6][22]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rr_hist_reg_gate__9
       (.I0(\rr_hist_reg[6][21]_inst_u_cls_rr_hist_reg_r_131_n_0 ),
        .I1(rr_hist_reg_r_131_n_0),
        .O(rr_hist_reg_gate__9_n_0));
  FDRE rr_hist_reg_r
       (.C(aclk),
        .CE(rr_hist),
        .D(1'b1),
        .Q(rr_hist_reg_r_n_0),
        .R(p_0_in));
  FDRE rr_hist_reg_r_126
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_r_n_0),
        .Q(rr_hist_reg_r_126_n_0),
        .R(p_0_in));
  FDRE rr_hist_reg_r_127
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_r_126_n_0),
        .Q(rr_hist_reg_r_127_n_0),
        .R(p_0_in));
  FDRE rr_hist_reg_r_128
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_r_127_n_0),
        .Q(rr_hist_reg_r_128_n_0),
        .R(p_0_in));
  FDRE rr_hist_reg_r_129
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_r_128_n_0),
        .Q(rr_hist_reg_r_129_n_0),
        .R(p_0_in));
  FDRE rr_hist_reg_r_130
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_r_129_n_0),
        .Q(rr_hist_reg_r_130_n_0),
        .R(p_0_in));
  FDRE rr_hist_reg_r_131
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_r_130_n_0),
        .Q(rr_hist_reg_r_131_n_0),
        .R(p_0_in));
  FDSE rr_hist_reg_s
       (.C(aclk),
        .CE(rr_hist),
        .D(1'b0),
        .Q(rr_hist_reg_s_n_0),
        .S(p_0_in));
  FDSE rr_hist_reg_s_132
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_s_n_0),
        .Q(rr_hist_reg_s_132_n_0),
        .S(p_0_in));
  FDSE rr_hist_reg_s_133
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_s_132_n_0),
        .Q(rr_hist_reg_s_133_n_0),
        .S(p_0_in));
  FDSE rr_hist_reg_s_134
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_s_133_n_0),
        .Q(rr_hist_reg_s_134_n_0),
        .S(p_0_in));
  FDSE rr_hist_reg_s_135
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_s_134_n_0),
        .Q(rr_hist_reg_s_135_n_0),
        .S(p_0_in));
  FDSE rr_hist_reg_s_136
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_s_135_n_0),
        .Q(rr_hist_reg_s_136_n_0),
        .S(p_0_in));
  FDSE rr_hist_reg_s_137
       (.C(aclk),
        .CE(rr_hist),
        .D(rr_hist_reg_s_136_n_0),
        .Q(rr_hist_reg_s_137_n_0),
        .S(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[11]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[10]),
        .O(\rr_sum[11]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[11]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[9]),
        .O(\rr_sum[11]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[11]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[7]),
        .O(\rr_sum[11]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[11]_i_2 
       (.I0(rr_sum[10]),
        .I1(\rr_hist_reg[7]_5 [10]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[10]),
        .O(\rr_sum[11]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[11]_i_3 
       (.I0(rr_sum[9]),
        .I1(\rr_hist_reg[7]_5 [9]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[9]),
        .O(\rr_sum[11]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB2BB)) 
    \rr_sum[11]_i_4 
       (.I0(rr_sum[8]),
        .I1(\rr_hist_reg[7]_5 [8]),
        .I2(rr_now0[8]),
        .I3(have_beat_reg_n_0),
        .O(\rr_sum[11]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[11]_i_5 
       (.I0(rr_sum[7]),
        .I1(\rr_hist_reg[7]_5 [7]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[7]),
        .O(\rr_sum[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[11]_i_6 
       (.I0(\rr_sum[11]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [10]),
        .I2(rr_sum[10]),
        .I3(\rr_sum[15]_i_13_n_0 ),
        .I4(\rr_hist_reg[7]_5 [11]),
        .I5(rr_sum[11]),
        .O(\rr_sum[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[11]_i_7 
       (.I0(\rr_sum[11]_i_11_n_0 ),
        .I1(\rr_hist_reg[7]_5 [9]),
        .I2(rr_sum[9]),
        .I3(\rr_sum[11]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [10]),
        .I5(rr_sum[10]),
        .O(\rr_sum[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h4DB2B24DB24D4DB2)) 
    \rr_sum[11]_i_8 
       (.I0(rr_times50[10]),
        .I1(\rr_hist_reg[7]_5 [8]),
        .I2(rr_sum[8]),
        .I3(\rr_sum[11]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [9]),
        .I5(rr_sum[9]),
        .O(\rr_sum[11]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h718E8E718E71718E)) 
    \rr_sum[11]_i_9 
       (.I0(\rr_sum[11]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [7]),
        .I2(rr_sum[7]),
        .I3(rr_times50[10]),
        .I4(\rr_hist_reg[7]_5 [8]),
        .I5(rr_sum[8]),
        .O(\rr_sum[11]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[15]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[14]),
        .O(\rr_sum[15]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[15]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[13]),
        .O(\rr_sum[15]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[15]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[12]),
        .O(\rr_sum[15]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[15]_i_13 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[11]),
        .O(\rr_sum[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[15]_i_2 
       (.I0(rr_sum[14]),
        .I1(\rr_hist_reg[7]_5 [14]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[14]),
        .O(\rr_sum[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[15]_i_3 
       (.I0(rr_sum[13]),
        .I1(\rr_hist_reg[7]_5 [13]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[13]),
        .O(\rr_sum[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[15]_i_4 
       (.I0(rr_sum[12]),
        .I1(\rr_hist_reg[7]_5 [12]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[12]),
        .O(\rr_sum[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[15]_i_5 
       (.I0(rr_sum[11]),
        .I1(\rr_hist_reg[7]_5 [11]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[11]),
        .O(\rr_sum[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[15]_i_6 
       (.I0(\rr_sum[15]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [14]),
        .I2(rr_sum[14]),
        .I3(\rr_sum[19]_i_13_n_0 ),
        .I4(\rr_hist_reg[7]_5 [15]),
        .I5(rr_sum[15]),
        .O(\rr_sum[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[15]_i_7 
       (.I0(\rr_sum[15]_i_11_n_0 ),
        .I1(\rr_hist_reg[7]_5 [13]),
        .I2(rr_sum[13]),
        .I3(\rr_sum[15]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [14]),
        .I5(rr_sum[14]),
        .O(\rr_sum[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[15]_i_8 
       (.I0(\rr_sum[15]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [12]),
        .I2(rr_sum[12]),
        .I3(\rr_sum[15]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [13]),
        .I5(rr_sum[13]),
        .O(\rr_sum[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[15]_i_9 
       (.I0(\rr_sum[15]_i_13_n_0 ),
        .I1(\rr_hist_reg[7]_5 [11]),
        .I2(rr_sum[11]),
        .I3(\rr_sum[15]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [12]),
        .I5(rr_sum[12]),
        .O(\rr_sum[15]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[19]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[18]),
        .O(\rr_sum[19]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[19]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[17]),
        .O(\rr_sum[19]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[19]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[16]),
        .O(\rr_sum[19]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[19]_i_13 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[15]),
        .O(\rr_sum[19]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[19]_i_2 
       (.I0(rr_sum[18]),
        .I1(\rr_hist_reg[7]_5 [18]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[18]),
        .O(\rr_sum[19]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[19]_i_3 
       (.I0(rr_sum[17]),
        .I1(\rr_hist_reg[7]_5 [17]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[17]),
        .O(\rr_sum[19]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[19]_i_4 
       (.I0(rr_sum[16]),
        .I1(\rr_hist_reg[7]_5 [16]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[16]),
        .O(\rr_sum[19]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[19]_i_5 
       (.I0(rr_sum[15]),
        .I1(\rr_hist_reg[7]_5 [15]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[15]),
        .O(\rr_sum[19]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[19]_i_6 
       (.I0(\rr_sum[19]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [18]),
        .I2(rr_sum[18]),
        .I3(\rr_sum[23]_i_13_n_0 ),
        .I4(\rr_hist_reg[7]_5 [19]),
        .I5(rr_sum[19]),
        .O(\rr_sum[19]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[19]_i_7 
       (.I0(\rr_sum[19]_i_11_n_0 ),
        .I1(\rr_hist_reg[7]_5 [17]),
        .I2(rr_sum[17]),
        .I3(\rr_sum[19]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [18]),
        .I5(rr_sum[18]),
        .O(\rr_sum[19]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[19]_i_8 
       (.I0(\rr_sum[19]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [16]),
        .I2(rr_sum[16]),
        .I3(\rr_sum[19]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [17]),
        .I5(rr_sum[17]),
        .O(\rr_sum[19]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[19]_i_9 
       (.I0(\rr_sum[19]_i_13_n_0 ),
        .I1(\rr_hist_reg[7]_5 [15]),
        .I2(rr_sum[15]),
        .I3(\rr_sum[19]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [16]),
        .I5(rr_sum[16]),
        .O(\rr_sum[19]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[23]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[22]),
        .O(\rr_sum[23]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[23]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[21]),
        .O(\rr_sum[23]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[23]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[20]),
        .O(\rr_sum[23]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[23]_i_13 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[19]),
        .O(\rr_sum[23]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[23]_i_2 
       (.I0(rr_sum[22]),
        .I1(\rr_hist_reg[7]_5 [22]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[22]),
        .O(\rr_sum[23]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[23]_i_3 
       (.I0(rr_sum[21]),
        .I1(\rr_hist_reg[7]_5 [21]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[21]),
        .O(\rr_sum[23]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[23]_i_4 
       (.I0(rr_sum[20]),
        .I1(\rr_hist_reg[7]_5 [20]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[20]),
        .O(\rr_sum[23]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[23]_i_5 
       (.I0(rr_sum[19]),
        .I1(\rr_hist_reg[7]_5 [19]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[19]),
        .O(\rr_sum[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[23]_i_6 
       (.I0(\rr_sum[23]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [22]),
        .I2(rr_sum[22]),
        .I3(\rr_sum[27]_i_13_n_0 ),
        .I4(\rr_hist_reg[7]_5 [23]),
        .I5(rr_sum[23]),
        .O(\rr_sum[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[23]_i_7 
       (.I0(\rr_sum[23]_i_11_n_0 ),
        .I1(\rr_hist_reg[7]_5 [21]),
        .I2(rr_sum[21]),
        .I3(\rr_sum[23]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [22]),
        .I5(rr_sum[22]),
        .O(\rr_sum[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[23]_i_8 
       (.I0(\rr_sum[23]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [20]),
        .I2(rr_sum[20]),
        .I3(\rr_sum[23]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [21]),
        .I5(rr_sum[21]),
        .O(\rr_sum[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[23]_i_9 
       (.I0(\rr_sum[23]_i_13_n_0 ),
        .I1(\rr_hist_reg[7]_5 [19]),
        .I2(rr_sum[19]),
        .I3(\rr_sum[23]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [20]),
        .I5(rr_sum[20]),
        .O(\rr_sum[23]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[27]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[26]),
        .O(\rr_sum[27]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[27]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[25]),
        .O(\rr_sum[27]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[27]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[24]),
        .O(\rr_sum[27]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[27]_i_13 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[23]),
        .O(\rr_sum[27]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[27]_i_2 
       (.I0(rr_sum[26]),
        .I1(\rr_hist_reg[7]_5 [26]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[26]),
        .O(\rr_sum[27]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[27]_i_3 
       (.I0(rr_sum[25]),
        .I1(\rr_hist_reg[7]_5 [25]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[25]),
        .O(\rr_sum[27]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[27]_i_4 
       (.I0(rr_sum[24]),
        .I1(\rr_hist_reg[7]_5 [24]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[24]),
        .O(\rr_sum[27]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[27]_i_5 
       (.I0(rr_sum[23]),
        .I1(\rr_hist_reg[7]_5 [23]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[23]),
        .O(\rr_sum[27]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[27]_i_6 
       (.I0(\rr_sum[27]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [26]),
        .I2(rr_sum[26]),
        .I3(\rr_sum[31]_i_14_n_0 ),
        .I4(\rr_hist_reg[7]_5 [27]),
        .I5(rr_sum[27]),
        .O(\rr_sum[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[27]_i_7 
       (.I0(\rr_sum[27]_i_11_n_0 ),
        .I1(\rr_hist_reg[7]_5 [25]),
        .I2(rr_sum[25]),
        .I3(\rr_sum[27]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [26]),
        .I5(rr_sum[26]),
        .O(\rr_sum[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[27]_i_8 
       (.I0(\rr_sum[27]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [24]),
        .I2(rr_sum[24]),
        .I3(\rr_sum[27]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [25]),
        .I5(rr_sum[25]),
        .O(\rr_sum[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[27]_i_9 
       (.I0(\rr_sum[27]_i_13_n_0 ),
        .I1(\rr_hist_reg[7]_5 [23]),
        .I2(rr_sum[23]),
        .I3(\rr_sum[27]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [24]),
        .I5(rr_sum[24]),
        .O(\rr_sum[27]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[31]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[30]),
        .O(\rr_sum[31]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[31]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[31]),
        .O(\rr_sum[31]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[31]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[29]),
        .O(\rr_sum[31]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[31]_i_13 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[28]),
        .O(\rr_sum[31]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[31]_i_14 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[27]),
        .O(\rr_sum[31]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[31]_i_2 
       (.I0(rr_sum[30]),
        .I1(\rr_hist_reg[7]_5 [30]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[30]),
        .O(\rr_sum[31]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[31]_i_3 
       (.I0(rr_sum[29]),
        .I1(\rr_hist_reg[7]_5 [29]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[29]),
        .O(\rr_sum[31]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[31]_i_4 
       (.I0(rr_sum[28]),
        .I1(\rr_hist_reg[7]_5 [28]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[28]),
        .O(\rr_sum[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[31]_i_5 
       (.I0(rr_sum[27]),
        .I1(\rr_hist_reg[7]_5 [27]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[27]),
        .O(\rr_sum[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[31]_i_6 
       (.I0(\rr_sum[31]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [30]),
        .I2(rr_sum[30]),
        .I3(\rr_sum[31]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [31]),
        .I5(rr_sum[31]),
        .O(\rr_sum[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[31]_i_7 
       (.I0(\rr_sum[31]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [29]),
        .I2(rr_sum[29]),
        .I3(\rr_sum[31]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [30]),
        .I5(rr_sum[30]),
        .O(\rr_sum[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[31]_i_8 
       (.I0(\rr_sum[31]_i_13_n_0 ),
        .I1(\rr_hist_reg[7]_5 [28]),
        .I2(rr_sum[28]),
        .I3(\rr_sum[31]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [29]),
        .I5(rr_sum[29]),
        .O(\rr_sum[31]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[31]_i_9 
       (.I0(\rr_sum[31]_i_14_n_0 ),
        .I1(\rr_hist_reg[7]_5 [27]),
        .I2(rr_sum[27]),
        .I3(\rr_sum[31]_i_13_n_0 ),
        .I4(\rr_hist_reg[7]_5 [28]),
        .I5(rr_sum[28]),
        .O(\rr_sum[31]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[34]_i_2 
       (.I0(rr_sum[31]),
        .I1(\rr_hist_reg[7]_5 [31]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[31]),
        .O(\rr_sum[34]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \rr_sum[34]_i_3 
       (.I0(rr_sum[33]),
        .I1(rr_sum[34]),
        .O(\rr_sum[34]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \rr_sum[34]_i_4 
       (.I0(rr_sum[32]),
        .I1(rr_sum[33]),
        .O(\rr_sum[34]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h8F0870F7)) 
    \rr_sum[34]_i_5 
       (.I0(rr_now0[31]),
        .I1(have_beat_reg_n_0),
        .I2(\rr_hist_reg[7]_5 [31]),
        .I3(rr_sum[31]),
        .I4(rr_sum[32]),
        .O(\rr_sum[34]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[3]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[1]),
        .O(\rr_sum[3]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[3]_i_2 
       (.I0(rr_sum[2]),
        .I1(\rr_hist_reg[7]_5 [2]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[2]),
        .O(\rr_sum[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[3]_i_3 
       (.I0(rr_sum[1]),
        .I1(\rr_hist_reg[7]_5 [1]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[1]),
        .O(\rr_sum[3]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h8F)) 
    \rr_sum[3]_i_4 
       (.I0(rr_now0[0]),
        .I1(have_beat_reg_n_0),
        .I2(\rr_hist_reg[7]_5 [0]),
        .O(\rr_sum[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[3]_i_5 
       (.I0(\rr_sum[3]_i_9_n_0 ),
        .I1(\rr_hist_reg[7]_5 [2]),
        .I2(rr_sum[2]),
        .I3(\rr_sum[7]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [3]),
        .I5(rr_sum[3]),
        .O(\rr_sum[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[3]_i_6 
       (.I0(\rr_sum[3]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [1]),
        .I2(rr_sum[1]),
        .I3(\rr_sum[3]_i_9_n_0 ),
        .I4(\rr_hist_reg[7]_5 [2]),
        .I5(rr_sum[2]),
        .O(\rr_sum[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hDA2A25D525D5DA2A)) 
    \rr_sum[3]_i_7 
       (.I0(\rr_hist_reg[7]_5 [0]),
        .I1(rr_now0[0]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[1]),
        .I4(\rr_hist_reg[7]_5 [1]),
        .I5(rr_sum[1]),
        .O(\rr_sum[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h956A)) 
    \rr_sum[3]_i_8 
       (.I0(\rr_hist_reg[7]_5 [0]),
        .I1(have_beat_reg_n_0),
        .I2(rr_now0[0]),
        .I3(rr_sum[0]),
        .O(\rr_sum[3]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[3]_i_9 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[2]),
        .O(\rr_sum[3]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[7]_i_10 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[6]),
        .O(\rr_sum[7]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[7]_i_11 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[4]),
        .O(\rr_sum[7]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rr_sum[7]_i_12 
       (.I0(have_beat_reg_n_0),
        .I1(rr_now0[3]),
        .O(\rr_sum[7]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[7]_i_2 
       (.I0(rr_sum[6]),
        .I1(\rr_hist_reg[7]_5 [6]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[6]),
        .O(\rr_sum[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB2BB)) 
    \rr_sum[7]_i_3 
       (.I0(rr_sum[5]),
        .I1(\rr_hist_reg[7]_5 [5]),
        .I2(rr_now0[5]),
        .I3(have_beat_reg_n_0),
        .O(\rr_sum[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[7]_i_4 
       (.I0(rr_sum[4]),
        .I1(\rr_hist_reg[7]_5 [4]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[4]),
        .O(\rr_sum[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hB222)) 
    \rr_sum[7]_i_5 
       (.I0(rr_sum[3]),
        .I1(\rr_hist_reg[7]_5 [3]),
        .I2(have_beat_reg_n_0),
        .I3(rr_now0[3]),
        .O(\rr_sum[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[7]_i_6 
       (.I0(\rr_sum[7]_i_10_n_0 ),
        .I1(\rr_hist_reg[7]_5 [6]),
        .I2(rr_sum[6]),
        .I3(\rr_sum[11]_i_12_n_0 ),
        .I4(\rr_hist_reg[7]_5 [7]),
        .I5(rr_sum[7]),
        .O(\rr_sum[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h4DB2B24DB24D4DB2)) 
    \rr_sum[7]_i_7 
       (.I0(rr_times50[7]),
        .I1(\rr_hist_reg[7]_5 [5]),
        .I2(rr_sum[5]),
        .I3(\rr_sum[7]_i_10_n_0 ),
        .I4(\rr_hist_reg[7]_5 [6]),
        .I5(rr_sum[6]),
        .O(\rr_sum[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h718E8E718E71718E)) 
    \rr_sum[7]_i_8 
       (.I0(\rr_sum[7]_i_11_n_0 ),
        .I1(\rr_hist_reg[7]_5 [4]),
        .I2(rr_sum[4]),
        .I3(rr_times50[7]),
        .I4(\rr_hist_reg[7]_5 [5]),
        .I5(rr_sum[5]),
        .O(\rr_sum[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8E71718E718E8E71)) 
    \rr_sum[7]_i_9 
       (.I0(\rr_sum[7]_i_12_n_0 ),
        .I1(\rr_hist_reg[7]_5 [3]),
        .I2(rr_sum[3]),
        .I3(\rr_sum[7]_i_11_n_0 ),
        .I4(\rr_hist_reg[7]_5 [4]),
        .I5(rr_sum[4]),
        .O(\rr_sum[7]_i_9_n_0 ));
  FDRE \rr_sum_reg[0] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_sum_reg[3]_i_1_n_7 ),
        .Q(rr_sum[0]),
        .R(p_0_in));
  FDRE \rr_sum_reg[10] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[7]),
        .Q(rr_sum[10]),
        .R(p_0_in));
  FDSE \rr_sum_reg[11] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[8]),
        .Q(rr_sum[11]),
        .S(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[11]_i_1 
       (.CI(\rr_sum_reg[7]_i_1_n_0 ),
        .CO({\rr_sum_reg[11]_i_1_n_0 ,\rr_sum_reg[11]_i_1_n_1 ,\rr_sum_reg[11]_i_1_n_2 ,\rr_sum_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[11]_i_2_n_0 ,\rr_sum[11]_i_3_n_0 ,\rr_sum[11]_i_4_n_0 ,\rr_sum[11]_i_5_n_0 }),
        .O(p_0_in_0[8:5]),
        .S({\rr_sum[11]_i_6_n_0 ,\rr_sum[11]_i_7_n_0 ,\rr_sum[11]_i_8_n_0 ,\rr_sum[11]_i_9_n_0 }));
  FDRE \rr_sum_reg[12] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[9]),
        .Q(rr_sum[12]),
        .R(p_0_in));
  FDRE \rr_sum_reg[13] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[10]),
        .Q(rr_sum[13]),
        .R(p_0_in));
  FDRE \rr_sum_reg[14] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[11]),
        .Q(rr_sum[14]),
        .R(p_0_in));
  FDRE \rr_sum_reg[15] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[12]),
        .Q(rr_sum[15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[15]_i_1 
       (.CI(\rr_sum_reg[11]_i_1_n_0 ),
        .CO({\rr_sum_reg[15]_i_1_n_0 ,\rr_sum_reg[15]_i_1_n_1 ,\rr_sum_reg[15]_i_1_n_2 ,\rr_sum_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[15]_i_2_n_0 ,\rr_sum[15]_i_3_n_0 ,\rr_sum[15]_i_4_n_0 ,\rr_sum[15]_i_5_n_0 }),
        .O(p_0_in_0[12:9]),
        .S({\rr_sum[15]_i_6_n_0 ,\rr_sum[15]_i_7_n_0 ,\rr_sum[15]_i_8_n_0 ,\rr_sum[15]_i_9_n_0 }));
  FDRE \rr_sum_reg[16] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[13]),
        .Q(rr_sum[16]),
        .R(p_0_in));
  FDRE \rr_sum_reg[17] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[14]),
        .Q(rr_sum[17]),
        .R(p_0_in));
  FDRE \rr_sum_reg[18] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[15]),
        .Q(rr_sum[18]),
        .R(p_0_in));
  FDRE \rr_sum_reg[19] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[16]),
        .Q(rr_sum[19]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[19]_i_1 
       (.CI(\rr_sum_reg[15]_i_1_n_0 ),
        .CO({\rr_sum_reg[19]_i_1_n_0 ,\rr_sum_reg[19]_i_1_n_1 ,\rr_sum_reg[19]_i_1_n_2 ,\rr_sum_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[19]_i_2_n_0 ,\rr_sum[19]_i_3_n_0 ,\rr_sum[19]_i_4_n_0 ,\rr_sum[19]_i_5_n_0 }),
        .O(p_0_in_0[16:13]),
        .S({\rr_sum[19]_i_6_n_0 ,\rr_sum[19]_i_7_n_0 ,\rr_sum[19]_i_8_n_0 ,\rr_sum[19]_i_9_n_0 }));
  FDRE \rr_sum_reg[1] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_sum_reg[3]_i_1_n_6 ),
        .Q(rr_sum[1]),
        .R(p_0_in));
  FDRE \rr_sum_reg[20] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[17]),
        .Q(rr_sum[20]),
        .R(p_0_in));
  FDRE \rr_sum_reg[21] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[18]),
        .Q(rr_sum[21]),
        .R(p_0_in));
  FDRE \rr_sum_reg[22] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[19]),
        .Q(rr_sum[22]),
        .R(p_0_in));
  FDRE \rr_sum_reg[23] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[20]),
        .Q(rr_sum[23]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[23]_i_1 
       (.CI(\rr_sum_reg[19]_i_1_n_0 ),
        .CO({\rr_sum_reg[23]_i_1_n_0 ,\rr_sum_reg[23]_i_1_n_1 ,\rr_sum_reg[23]_i_1_n_2 ,\rr_sum_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[23]_i_2_n_0 ,\rr_sum[23]_i_3_n_0 ,\rr_sum[23]_i_4_n_0 ,\rr_sum[23]_i_5_n_0 }),
        .O(p_0_in_0[20:17]),
        .S({\rr_sum[23]_i_6_n_0 ,\rr_sum[23]_i_7_n_0 ,\rr_sum[23]_i_8_n_0 ,\rr_sum[23]_i_9_n_0 }));
  FDRE \rr_sum_reg[24] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[21]),
        .Q(rr_sum[24]),
        .R(p_0_in));
  FDRE \rr_sum_reg[25] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[22]),
        .Q(rr_sum[25]),
        .R(p_0_in));
  FDRE \rr_sum_reg[26] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[23]),
        .Q(rr_sum[26]),
        .R(p_0_in));
  FDRE \rr_sum_reg[27] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[24]),
        .Q(rr_sum[27]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[27]_i_1 
       (.CI(\rr_sum_reg[23]_i_1_n_0 ),
        .CO({\rr_sum_reg[27]_i_1_n_0 ,\rr_sum_reg[27]_i_1_n_1 ,\rr_sum_reg[27]_i_1_n_2 ,\rr_sum_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[27]_i_2_n_0 ,\rr_sum[27]_i_3_n_0 ,\rr_sum[27]_i_4_n_0 ,\rr_sum[27]_i_5_n_0 }),
        .O(p_0_in_0[24:21]),
        .S({\rr_sum[27]_i_6_n_0 ,\rr_sum[27]_i_7_n_0 ,\rr_sum[27]_i_8_n_0 ,\rr_sum[27]_i_9_n_0 }));
  FDRE \rr_sum_reg[28] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[25]),
        .Q(rr_sum[28]),
        .R(p_0_in));
  FDRE \rr_sum_reg[29] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[26]),
        .Q(rr_sum[29]),
        .R(p_0_in));
  FDRE \rr_sum_reg[2] 
       (.C(aclk),
        .CE(rr_hist),
        .D(\rr_sum_reg[3]_i_1_n_5 ),
        .Q(rr_sum[2]),
        .R(p_0_in));
  FDRE \rr_sum_reg[30] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[27]),
        .Q(rr_sum[30]),
        .R(p_0_in));
  FDRE \rr_sum_reg[31] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[28]),
        .Q(rr_sum[31]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[31]_i_1 
       (.CI(\rr_sum_reg[27]_i_1_n_0 ),
        .CO({\rr_sum_reg[31]_i_1_n_0 ,\rr_sum_reg[31]_i_1_n_1 ,\rr_sum_reg[31]_i_1_n_2 ,\rr_sum_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[31]_i_2_n_0 ,\rr_sum[31]_i_3_n_0 ,\rr_sum[31]_i_4_n_0 ,\rr_sum[31]_i_5_n_0 }),
        .O(p_0_in_0[28:25]),
        .S({\rr_sum[31]_i_6_n_0 ,\rr_sum[31]_i_7_n_0 ,\rr_sum[31]_i_8_n_0 ,\rr_sum[31]_i_9_n_0 }));
  FDRE \rr_sum_reg[32] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[29]),
        .Q(rr_sum[32]),
        .R(p_0_in));
  FDRE \rr_sum_reg[33] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[30]),
        .Q(rr_sum[33]),
        .R(p_0_in));
  FDRE \rr_sum_reg[34] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[31]),
        .Q(rr_sum[34]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[34]_i_1 
       (.CI(\rr_sum_reg[31]_i_1_n_0 ),
        .CO({\NLW_rr_sum_reg[34]_i_1_CO_UNCONNECTED [3:2],\rr_sum_reg[34]_i_1_n_2 ,\rr_sum_reg[34]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,rr_sum[32],\rr_sum[34]_i_2_n_0 }),
        .O({\NLW_rr_sum_reg[34]_i_1_O_UNCONNECTED [3],p_0_in_0[31:29]}),
        .S({1'b0,\rr_sum[34]_i_3_n_0 ,\rr_sum[34]_i_4_n_0 ,\rr_sum[34]_i_5_n_0 }));
  FDRE \rr_sum_reg[3] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[0]),
        .Q(rr_sum[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\rr_sum_reg[3]_i_1_n_0 ,\rr_sum_reg[3]_i_1_n_1 ,\rr_sum_reg[3]_i_1_n_2 ,\rr_sum_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[3]_i_2_n_0 ,\rr_sum[3]_i_3_n_0 ,\rr_sum[3]_i_4_n_0 ,rr_sum[0]}),
        .O({p_0_in_0[0],\rr_sum_reg[3]_i_1_n_5 ,\rr_sum_reg[3]_i_1_n_6 ,\rr_sum_reg[3]_i_1_n_7 }),
        .S({\rr_sum[3]_i_5_n_0 ,\rr_sum[3]_i_6_n_0 ,\rr_sum[3]_i_7_n_0 ,\rr_sum[3]_i_8_n_0 }));
  FDRE \rr_sum_reg[4] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[1]),
        .Q(rr_sum[4]),
        .R(p_0_in));
  FDRE \rr_sum_reg[5] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[2]),
        .Q(rr_sum[5]),
        .R(p_0_in));
  FDRE \rr_sum_reg[6] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[3]),
        .Q(rr_sum[6]),
        .R(p_0_in));
  FDRE \rr_sum_reg[7] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[4]),
        .Q(rr_sum[7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_sum_reg[7]_i_1 
       (.CI(\rr_sum_reg[3]_i_1_n_0 ),
        .CO({\rr_sum_reg[7]_i_1_n_0 ,\rr_sum_reg[7]_i_1_n_1 ,\rr_sum_reg[7]_i_1_n_2 ,\rr_sum_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_sum[7]_i_2_n_0 ,\rr_sum[7]_i_3_n_0 ,\rr_sum[7]_i_4_n_0 ,\rr_sum[7]_i_5_n_0 }),
        .O(p_0_in_0[4:1]),
        .S({\rr_sum[7]_i_6_n_0 ,\rr_sum[7]_i_7_n_0 ,\rr_sum[7]_i_8_n_0 ,\rr_sum[7]_i_9_n_0 }));
  FDSE \rr_sum_reg[8] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[5]),
        .Q(rr_sum[8]),
        .S(p_0_in));
  FDRE \rr_sum_reg[9] 
       (.C(aclk),
        .CE(rr_hist),
        .D(p_0_in_0[6]),
        .Q(rr_sum[9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'hB)) 
    s_axis_tready_INST_0
       (.I0(bp_r),
        .I1(bp_v),
        .O(v3_reg));
  LUT6 #(
    .INIT(64'h7577FFFFFFFFFFFF)) 
    s_axis_tready_INST_0_i_1
       (.I0(det_v),
        .I1(busy_reg_0),
        .I2(m_axis_tready),
        .I3(m_axis_tvalid_reg_0),
        .I4(mwi_v),
        .I5(m_axis_tvalid),
        .O(bp_r));
  LUT2 #(
    .INIT(4'h8)) 
    sq_r_reg_i_1
       (.I0(bp_r),
        .I1(v1),
        .O(sq_r));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \steps[0]_i_1 
       (.I0(steps_reg[0]),
        .O(\steps[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \steps[1]_i_1 
       (.I0(steps_reg[0]),
        .I1(steps_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \steps[2]_i_1 
       (.I0(steps_reg[1]),
        .I1(steps_reg[0]),
        .I2(steps_reg[2]),
        .O(p_0_in__0[2]));
  LUT5 #(
    .INIT(32'hF7FF0000)) 
    \steps[3]_i_1 
       (.I0(steps_reg[1]),
        .I1(steps_reg[2]),
        .I2(steps_reg[0]),
        .I3(steps_reg[3]),
        .I4(busy_reg_0),
        .O(steps));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h6CCC)) 
    \steps[3]_i_2 
       (.I0(steps_reg[0]),
        .I1(steps_reg[3]),
        .I2(steps_reg[1]),
        .I3(steps_reg[2]),
        .O(p_0_in__0[3]));
  FDRE \steps_reg[0] 
       (.C(aclk),
        .CE(steps),
        .D(\steps[0]_i_1_n_0 ),
        .Q(steps_reg[0]),
        .R(remainder_r));
  FDRE \steps_reg[1] 
       (.C(aclk),
        .CE(steps),
        .D(p_0_in__0[1]),
        .Q(steps_reg[1]),
        .R(remainder_r));
  FDRE \steps_reg[2] 
       (.C(aclk),
        .CE(steps),
        .D(p_0_in__0[2]),
        .Q(steps_reg[2]),
        .R(remainder_r));
  FDRE \steps_reg[3] 
       (.C(aclk),
        .CE(steps),
        .D(p_0_in__0[3]),
        .Q(steps_reg[3]),
        .R(remainder_r));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB0)) 
    \sum1[20]_i_1 
       (.I0(bp_r),
        .I1(bp_v),
        .I2(s_axis_tvalid),
        .O(sr1));
  LUT6 #(
    .INIT(64'h7577FFFF00000000)) 
    \sum[5]_i_1 
       (.I0(det_v),
        .I1(busy_reg_0),
        .I2(m_axis_tready),
        .I3(m_axis_tvalid_reg_0),
        .I4(mwi_v),
        .I5(m_axis_tvalid),
        .O(sr));
  LUT6 #(
    .INIT(64'hEEEEAAEAAAAAAAAA)) 
    v1_i_1
       (.I0(m_axis_tvalid),
        .I1(mwi_v),
        .I2(m_axis_tvalid_reg_0),
        .I3(m_axis_tready),
        .I4(busy_reg_0),
        .I5(det_v),
        .O(v2_reg));
  LUT2 #(
    .INIT(4'h8)) 
    \x1[15]_i_1 
       (.I0(bp_r),
        .I1(bp_v),
        .O(E));
endmodule

(* ORIG_REF_NAME = "ecg_deriv_square" *) 
module ecg_system_ecg_pt_chain_1_0_ecg_deriv_square
   (DI,
    m_axis_tdata,
    last2_reg_0,
    v1,
    m_axis_tvalid,
    bp,
    \sum_reg[3] ,
    last1_reg_0,
    mwi_l,
    p_0_in,
    I3,
    s_axis_tvalid,
    aclk,
    E,
    sq_r,
    s_axis_tlast);
  output [0:0]DI;
  output [31:0]m_axis_tdata;
  output last2_reg_0;
  output v1;
  output m_axis_tvalid;
  input [15:0]bp;
  input [0:0]\sum_reg[3] ;
  input last1_reg_0;
  input mwi_l;
  input p_0_in;
  input I3;
  input s_axis_tvalid;
  input aclk;
  input [0:0]E;
  input [0:0]sq_r;
  input s_axis_tlast;

  wire [15:0]B;
  wire [0:0]DI;
  wire [0:0]E;
  wire I3;
  wire aclk;
  wire [15:0]bp;
  wire last1;
  wire last1_reg_0;
  wire last2_reg_0;
  wire [31:0]m_axis_tdata;
  wire m_axis_tvalid;
  wire mwi_l;
  wire p_0_in;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire sq_l;
  wire [0:0]sq_r;
  wire sq_r_reg_i_10_n_0;
  wire sq_r_reg_i_11_n_0;
  wire sq_r_reg_i_12_n_0;
  wire sq_r_reg_i_13_n_0;
  wire sq_r_reg_i_14_n_0;
  wire sq_r_reg_i_15_n_0;
  wire sq_r_reg_i_16_n_0;
  wire sq_r_reg_i_17_n_0;
  wire sq_r_reg_i_18_n_0;
  wire sq_r_reg_i_19_n_0;
  wire sq_r_reg_i_20_n_0;
  wire sq_r_reg_i_21_n_0;
  wire sq_r_reg_i_22_n_0;
  wire sq_r_reg_i_23_n_0;
  wire sq_r_reg_i_24_n_0;
  wire sq_r_reg_i_25_n_0;
  wire sq_r_reg_i_26_n_0;
  wire sq_r_reg_i_27_n_0;
  wire sq_r_reg_i_28_n_0;
  wire sq_r_reg_i_29_n_0;
  wire sq_r_reg_i_2_n_2;
  wire sq_r_reg_i_2_n_3;
  wire sq_r_reg_i_30_n_0;
  wire sq_r_reg_i_31_n_0;
  wire sq_r_reg_i_32_n_0;
  wire sq_r_reg_i_33_n_0;
  wire sq_r_reg_i_34_n_0;
  wire sq_r_reg_i_35_n_0;
  wire sq_r_reg_i_36_n_0;
  wire sq_r_reg_i_37_n_0;
  wire sq_r_reg_i_38_n_0;
  wire sq_r_reg_i_39_n_0;
  wire sq_r_reg_i_3_n_0;
  wire sq_r_reg_i_3_n_1;
  wire sq_r_reg_i_3_n_2;
  wire sq_r_reg_i_3_n_3;
  wire sq_r_reg_i_40_n_0;
  wire sq_r_reg_i_41_n_0;
  wire sq_r_reg_i_42_n_0;
  wire sq_r_reg_i_43_n_0;
  wire sq_r_reg_i_44_n_0;
  wire sq_r_reg_i_45_n_0;
  wire sq_r_reg_i_46_n_0;
  wire sq_r_reg_i_47_n_0;
  wire sq_r_reg_i_48_n_0;
  wire sq_r_reg_i_49_n_0;
  wire sq_r_reg_i_4_n_0;
  wire sq_r_reg_i_4_n_1;
  wire sq_r_reg_i_4_n_2;
  wire sq_r_reg_i_4_n_3;
  wire sq_r_reg_i_50_n_0;
  wire sq_r_reg_i_51_n_0;
  wire sq_r_reg_i_52_n_0;
  wire sq_r_reg_i_53_n_0;
  wire sq_r_reg_i_54_n_0;
  wire sq_r_reg_i_55_n_0;
  wire sq_r_reg_i_5_n_0;
  wire sq_r_reg_i_5_n_1;
  wire sq_r_reg_i_5_n_2;
  wire sq_r_reg_i_5_n_3;
  wire sq_r_reg_i_6_n_0;
  wire sq_r_reg_i_6_n_1;
  wire sq_r_reg_i_6_n_2;
  wire sq_r_reg_i_6_n_3;
  wire sq_r_reg_i_7_n_0;
  wire sq_r_reg_i_8_n_0;
  wire sq_r_reg_i_9_n_0;
  wire [0:0]\sum_reg[3] ;
  wire v1;
  wire \x1_reg_n_0_[0] ;
  wire \x1_reg_n_0_[10] ;
  wire \x1_reg_n_0_[11] ;
  wire \x1_reg_n_0_[12] ;
  wire \x1_reg_n_0_[13] ;
  wire \x1_reg_n_0_[14] ;
  wire \x1_reg_n_0_[15] ;
  wire \x1_reg_n_0_[1] ;
  wire \x1_reg_n_0_[2] ;
  wire \x1_reg_n_0_[3] ;
  wire \x1_reg_n_0_[4] ;
  wire \x1_reg_n_0_[5] ;
  wire \x1_reg_n_0_[6] ;
  wire \x1_reg_n_0_[7] ;
  wire \x1_reg_n_0_[8] ;
  wire \x1_reg_n_0_[9] ;
  wire [15:0]x2;
  wire [15:0]x3;
  wire [15:0]x4;
  wire NLW_sq_r_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_sq_r_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_sq_r_reg_OVERFLOW_UNCONNECTED;
  wire NLW_sq_r_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_sq_r_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_sq_r_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_sq_r_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_sq_r_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_sq_r_reg_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_sq_r_reg_P_UNCONNECTED;
  wire [47:0]NLW_sq_r_reg_PCOUT_UNCONNECTED;
  wire [3:2]NLW_sq_r_reg_i_2_CO_UNCONNECTED;
  wire [3:3]NLW_sq_r_reg_i_2_O_UNCONNECTED;
  wire [2:0]NLW_sq_r_reg_i_6_O_UNCONNECTED;

  LUT3 #(
    .INIT(8'hB8)) 
    last1_i_1
       (.I0(sq_l),
        .I1(last1_reg_0),
        .I2(mwi_l),
        .O(last2_reg_0));
  FDRE last1_reg
       (.C(aclk),
        .CE(I3),
        .D(s_axis_tlast),
        .Q(last1),
        .R(p_0_in));
  FDRE last2_reg
       (.C(aclk),
        .CE(I3),
        .D(last1),
        .Q(sq_l),
        .R(p_0_in));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    sq_r_reg
       (.A({B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B[15],B}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_sq_r_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({B[15],B[15],B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_sq_r_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_sq_r_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_sq_r_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(E),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(E),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(sq_r),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_sq_r_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_sq_r_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_sq_r_reg_P_UNCONNECTED[47:32],m_axis_tdata}),
        .PATTERNBDETECT(NLW_sq_r_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_sq_r_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_sq_r_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(p_0_in),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(p_0_in),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(p_0_in),
        .UNDERFLOW(NLW_sq_r_reg_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_10
       (.I0(sq_r_reg_i_8_n_0),
        .I1(bp[15]),
        .I2(x4[15]),
        .I3(\x1_reg_n_0_[15] ),
        .I4(x3[15]),
        .I5(x4[14]),
        .O(sq_r_reg_i_10_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_11
       (.I0(bp[13]),
        .I1(sq_r_reg_i_43_n_0),
        .I2(x4[12]),
        .I3(\x1_reg_n_0_[13] ),
        .I4(x3[13]),
        .O(sq_r_reg_i_11_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_12
       (.I0(bp[12]),
        .I1(sq_r_reg_i_44_n_0),
        .I2(x4[11]),
        .I3(\x1_reg_n_0_[12] ),
        .I4(x3[12]),
        .O(sq_r_reg_i_12_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_13
       (.I0(bp[11]),
        .I1(sq_r_reg_i_45_n_0),
        .I2(x4[10]),
        .I3(\x1_reg_n_0_[11] ),
        .I4(x3[11]),
        .O(sq_r_reg_i_13_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_14
       (.I0(bp[10]),
        .I1(sq_r_reg_i_46_n_0),
        .I2(x4[9]),
        .I3(\x1_reg_n_0_[10] ),
        .I4(x3[10]),
        .O(sq_r_reg_i_14_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_15
       (.I0(sq_r_reg_i_11_n_0),
        .I1(sq_r_reg_i_42_n_0),
        .I2(bp[14]),
        .I3(x3[14]),
        .I4(\x1_reg_n_0_[14] ),
        .I5(x4[13]),
        .O(sq_r_reg_i_15_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_16
       (.I0(sq_r_reg_i_12_n_0),
        .I1(sq_r_reg_i_43_n_0),
        .I2(bp[13]),
        .I3(x3[13]),
        .I4(\x1_reg_n_0_[13] ),
        .I5(x4[12]),
        .O(sq_r_reg_i_16_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_17
       (.I0(sq_r_reg_i_13_n_0),
        .I1(sq_r_reg_i_44_n_0),
        .I2(bp[12]),
        .I3(x3[12]),
        .I4(\x1_reg_n_0_[12] ),
        .I5(x4[11]),
        .O(sq_r_reg_i_17_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_18
       (.I0(sq_r_reg_i_14_n_0),
        .I1(sq_r_reg_i_45_n_0),
        .I2(bp[11]),
        .I3(x3[11]),
        .I4(\x1_reg_n_0_[11] ),
        .I5(x4[10]),
        .O(sq_r_reg_i_18_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_19
       (.I0(bp[9]),
        .I1(sq_r_reg_i_47_n_0),
        .I2(x4[8]),
        .I3(\x1_reg_n_0_[9] ),
        .I4(x3[9]),
        .O(sq_r_reg_i_19_n_0));
  CARRY4 sq_r_reg_i_2
       (.CI(sq_r_reg_i_3_n_0),
        .CO({NLW_sq_r_reg_i_2_CO_UNCONNECTED[3:2],sq_r_reg_i_2_n_2,sq_r_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,sq_r_reg_i_7_n_0,sq_r_reg_i_8_n_0}),
        .O({NLW_sq_r_reg_i_2_O_UNCONNECTED[3],B[15:13]}),
        .S({1'b0,1'b1,sq_r_reg_i_9_n_0,sq_r_reg_i_10_n_0}));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_20
       (.I0(bp[8]),
        .I1(sq_r_reg_i_48_n_0),
        .I2(x4[7]),
        .I3(\x1_reg_n_0_[8] ),
        .I4(x3[8]),
        .O(sq_r_reg_i_20_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_21
       (.I0(bp[7]),
        .I1(sq_r_reg_i_49_n_0),
        .I2(x4[6]),
        .I3(\x1_reg_n_0_[7] ),
        .I4(x3[7]),
        .O(sq_r_reg_i_21_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_22
       (.I0(bp[6]),
        .I1(sq_r_reg_i_50_n_0),
        .I2(x4[5]),
        .I3(\x1_reg_n_0_[6] ),
        .I4(x3[6]),
        .O(sq_r_reg_i_22_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_23
       (.I0(sq_r_reg_i_19_n_0),
        .I1(sq_r_reg_i_46_n_0),
        .I2(bp[10]),
        .I3(x3[10]),
        .I4(\x1_reg_n_0_[10] ),
        .I5(x4[9]),
        .O(sq_r_reg_i_23_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_24
       (.I0(sq_r_reg_i_20_n_0),
        .I1(sq_r_reg_i_47_n_0),
        .I2(bp[9]),
        .I3(x3[9]),
        .I4(\x1_reg_n_0_[9] ),
        .I5(x4[8]),
        .O(sq_r_reg_i_24_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_25
       (.I0(sq_r_reg_i_21_n_0),
        .I1(sq_r_reg_i_48_n_0),
        .I2(bp[8]),
        .I3(x3[8]),
        .I4(\x1_reg_n_0_[8] ),
        .I5(x4[7]),
        .O(sq_r_reg_i_25_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_26
       (.I0(sq_r_reg_i_22_n_0),
        .I1(sq_r_reg_i_49_n_0),
        .I2(bp[7]),
        .I3(x3[7]),
        .I4(\x1_reg_n_0_[7] ),
        .I5(x4[6]),
        .O(sq_r_reg_i_26_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_27
       (.I0(bp[5]),
        .I1(sq_r_reg_i_51_n_0),
        .I2(x4[4]),
        .I3(\x1_reg_n_0_[5] ),
        .I4(x3[5]),
        .O(sq_r_reg_i_27_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_28
       (.I0(bp[4]),
        .I1(sq_r_reg_i_52_n_0),
        .I2(x4[3]),
        .I3(\x1_reg_n_0_[4] ),
        .I4(x3[4]),
        .O(sq_r_reg_i_28_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_29
       (.I0(bp[3]),
        .I1(sq_r_reg_i_53_n_0),
        .I2(x4[2]),
        .I3(\x1_reg_n_0_[3] ),
        .I4(x3[3]),
        .O(sq_r_reg_i_29_n_0));
  CARRY4 sq_r_reg_i_3
       (.CI(sq_r_reg_i_4_n_0),
        .CO({sq_r_reg_i_3_n_0,sq_r_reg_i_3_n_1,sq_r_reg_i_3_n_2,sq_r_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({sq_r_reg_i_11_n_0,sq_r_reg_i_12_n_0,sq_r_reg_i_13_n_0,sq_r_reg_i_14_n_0}),
        .O(B[12:9]),
        .S({sq_r_reg_i_15_n_0,sq_r_reg_i_16_n_0,sq_r_reg_i_17_n_0,sq_r_reg_i_18_n_0}));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_30
       (.I0(bp[2]),
        .I1(sq_r_reg_i_54_n_0),
        .I2(x4[1]),
        .I3(\x1_reg_n_0_[2] ),
        .I4(x3[2]),
        .O(sq_r_reg_i_30_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_31
       (.I0(sq_r_reg_i_27_n_0),
        .I1(sq_r_reg_i_50_n_0),
        .I2(bp[6]),
        .I3(x3[6]),
        .I4(\x1_reg_n_0_[6] ),
        .I5(x4[5]),
        .O(sq_r_reg_i_31_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_32
       (.I0(sq_r_reg_i_28_n_0),
        .I1(sq_r_reg_i_51_n_0),
        .I2(bp[5]),
        .I3(x3[5]),
        .I4(\x1_reg_n_0_[5] ),
        .I5(x4[4]),
        .O(sq_r_reg_i_32_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_33
       (.I0(sq_r_reg_i_29_n_0),
        .I1(sq_r_reg_i_52_n_0),
        .I2(bp[4]),
        .I3(x3[4]),
        .I4(\x1_reg_n_0_[4] ),
        .I5(x4[3]),
        .O(sq_r_reg_i_33_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_34
       (.I0(sq_r_reg_i_30_n_0),
        .I1(sq_r_reg_i_53_n_0),
        .I2(bp[3]),
        .I3(x3[3]),
        .I4(\x1_reg_n_0_[3] ),
        .I5(x4[2]),
        .O(sq_r_reg_i_34_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_35
       (.I0(bp[1]),
        .I1(sq_r_reg_i_55_n_0),
        .I2(x4[0]),
        .I3(\x1_reg_n_0_[1] ),
        .I4(x3[1]),
        .O(sq_r_reg_i_35_n_0));
  LUT6 #(
    .INIT(64'hEBBEEBBE8228EBBE)) 
    sq_r_reg_i_36
       (.I0(bp[0]),
        .I1(x3[1]),
        .I2(\x1_reg_n_0_[1] ),
        .I3(x4[0]),
        .I4(x3[0]),
        .I5(\x1_reg_n_0_[0] ),
        .O(sq_r_reg_i_36_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sq_r_reg_i_37
       (.I0(\x1_reg_n_0_[0] ),
        .I1(x3[0]),
        .O(sq_r_reg_i_37_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_38
       (.I0(sq_r_reg_i_35_n_0),
        .I1(sq_r_reg_i_54_n_0),
        .I2(bp[2]),
        .I3(x3[2]),
        .I4(\x1_reg_n_0_[2] ),
        .I5(x4[1]),
        .O(sq_r_reg_i_38_n_0));
  LUT6 #(
    .INIT(64'h9669969669699669)) 
    sq_r_reg_i_39
       (.I0(sq_r_reg_i_36_n_0),
        .I1(sq_r_reg_i_55_n_0),
        .I2(bp[1]),
        .I3(x3[1]),
        .I4(\x1_reg_n_0_[1] ),
        .I5(x4[0]),
        .O(sq_r_reg_i_39_n_0));
  CARRY4 sq_r_reg_i_4
       (.CI(sq_r_reg_i_5_n_0),
        .CO({sq_r_reg_i_4_n_0,sq_r_reg_i_4_n_1,sq_r_reg_i_4_n_2,sq_r_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({sq_r_reg_i_19_n_0,sq_r_reg_i_20_n_0,sq_r_reg_i_21_n_0,sq_r_reg_i_22_n_0}),
        .O(B[8:5]),
        .S({sq_r_reg_i_23_n_0,sq_r_reg_i_24_n_0,sq_r_reg_i_25_n_0,sq_r_reg_i_26_n_0}));
  LUT6 #(
    .INIT(64'hD22D2DD22DD2D22D)) 
    sq_r_reg_i_40
       (.I0(x3[0]),
        .I1(\x1_reg_n_0_[0] ),
        .I2(bp[0]),
        .I3(x4[0]),
        .I4(\x1_reg_n_0_[1] ),
        .I5(x3[1]),
        .O(sq_r_reg_i_40_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sq_r_reg_i_41
       (.I0(x3[0]),
        .I1(\x1_reg_n_0_[0] ),
        .O(sq_r_reg_i_41_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_42
       (.I0(x4[14]),
        .I1(\x1_reg_n_0_[15] ),
        .I2(x3[15]),
        .O(sq_r_reg_i_42_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_43
       (.I0(x4[13]),
        .I1(\x1_reg_n_0_[14] ),
        .I2(x3[14]),
        .O(sq_r_reg_i_43_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_44
       (.I0(x4[12]),
        .I1(\x1_reg_n_0_[13] ),
        .I2(x3[13]),
        .O(sq_r_reg_i_44_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_45
       (.I0(x4[11]),
        .I1(\x1_reg_n_0_[12] ),
        .I2(x3[12]),
        .O(sq_r_reg_i_45_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_46
       (.I0(x4[10]),
        .I1(\x1_reg_n_0_[11] ),
        .I2(x3[11]),
        .O(sq_r_reg_i_46_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_47
       (.I0(x4[9]),
        .I1(\x1_reg_n_0_[10] ),
        .I2(x3[10]),
        .O(sq_r_reg_i_47_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_48
       (.I0(x4[8]),
        .I1(\x1_reg_n_0_[9] ),
        .I2(x3[9]),
        .O(sq_r_reg_i_48_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_49
       (.I0(x4[7]),
        .I1(\x1_reg_n_0_[8] ),
        .I2(x3[8]),
        .O(sq_r_reg_i_49_n_0));
  CARRY4 sq_r_reg_i_5
       (.CI(sq_r_reg_i_6_n_0),
        .CO({sq_r_reg_i_5_n_0,sq_r_reg_i_5_n_1,sq_r_reg_i_5_n_2,sq_r_reg_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({sq_r_reg_i_27_n_0,sq_r_reg_i_28_n_0,sq_r_reg_i_29_n_0,sq_r_reg_i_30_n_0}),
        .O(B[4:1]),
        .S({sq_r_reg_i_31_n_0,sq_r_reg_i_32_n_0,sq_r_reg_i_33_n_0,sq_r_reg_i_34_n_0}));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_50
       (.I0(x4[6]),
        .I1(\x1_reg_n_0_[7] ),
        .I2(x3[7]),
        .O(sq_r_reg_i_50_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_51
       (.I0(x4[5]),
        .I1(\x1_reg_n_0_[6] ),
        .I2(x3[6]),
        .O(sq_r_reg_i_51_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_52
       (.I0(x4[4]),
        .I1(\x1_reg_n_0_[5] ),
        .I2(x3[5]),
        .O(sq_r_reg_i_52_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_53
       (.I0(x4[3]),
        .I1(\x1_reg_n_0_[4] ),
        .I2(x3[4]),
        .O(sq_r_reg_i_53_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_54
       (.I0(x4[2]),
        .I1(\x1_reg_n_0_[3] ),
        .I2(x3[3]),
        .O(sq_r_reg_i_54_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sq_r_reg_i_55
       (.I0(x4[1]),
        .I1(\x1_reg_n_0_[2] ),
        .I2(x3[2]),
        .O(sq_r_reg_i_55_n_0));
  CARRY4 sq_r_reg_i_6
       (.CI(1'b0),
        .CO({sq_r_reg_i_6_n_0,sq_r_reg_i_6_n_1,sq_r_reg_i_6_n_2,sq_r_reg_i_6_n_3}),
        .CYINIT(1'b1),
        .DI({sq_r_reg_i_35_n_0,sq_r_reg_i_36_n_0,1'b0,sq_r_reg_i_37_n_0}),
        .O({B[0],NLW_sq_r_reg_i_6_O_UNCONNECTED[2:0]}),
        .S({sq_r_reg_i_38_n_0,sq_r_reg_i_39_n_0,sq_r_reg_i_40_n_0,sq_r_reg_i_41_n_0}));
  LUT5 #(
    .INIT(32'h004D4D00)) 
    sq_r_reg_i_7
       (.I0(x4[14]),
        .I1(x3[15]),
        .I2(\x1_reg_n_0_[15] ),
        .I3(x4[15]),
        .I4(bp[15]),
        .O(sq_r_reg_i_7_n_0));
  LUT5 #(
    .INIT(32'h8E88EE8E)) 
    sq_r_reg_i_8
       (.I0(bp[14]),
        .I1(sq_r_reg_i_42_n_0),
        .I2(x4[13]),
        .I3(\x1_reg_n_0_[14] ),
        .I4(x3[14]),
        .O(sq_r_reg_i_8_n_0));
  LUT5 #(
    .INIT(32'hFFB24DFF)) 
    sq_r_reg_i_9
       (.I0(\x1_reg_n_0_[15] ),
        .I1(x3[15]),
        .I2(x4[14]),
        .I3(bp[15]),
        .I4(x4[15]),
        .O(sq_r_reg_i_9_n_0));
  (* HLUTNM = "lutpair81" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \sum[3]_i_4 
       (.I0(m_axis_tdata[0]),
        .I1(\sum_reg[3] ),
        .O(DI));
  FDRE v1_reg
       (.C(aclk),
        .CE(I3),
        .D(s_axis_tvalid),
        .Q(v1),
        .R(p_0_in));
  FDRE v2_reg
       (.C(aclk),
        .CE(I3),
        .D(v1),
        .Q(m_axis_tvalid),
        .R(p_0_in));
  FDRE \x1_reg[0] 
       (.C(aclk),
        .CE(E),
        .D(bp[0]),
        .Q(\x1_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \x1_reg[10] 
       (.C(aclk),
        .CE(E),
        .D(bp[10]),
        .Q(\x1_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \x1_reg[11] 
       (.C(aclk),
        .CE(E),
        .D(bp[11]),
        .Q(\x1_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \x1_reg[12] 
       (.C(aclk),
        .CE(E),
        .D(bp[12]),
        .Q(\x1_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \x1_reg[13] 
       (.C(aclk),
        .CE(E),
        .D(bp[13]),
        .Q(\x1_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \x1_reg[14] 
       (.C(aclk),
        .CE(E),
        .D(bp[14]),
        .Q(\x1_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \x1_reg[15] 
       (.C(aclk),
        .CE(E),
        .D(bp[15]),
        .Q(\x1_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \x1_reg[1] 
       (.C(aclk),
        .CE(E),
        .D(bp[1]),
        .Q(\x1_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \x1_reg[2] 
       (.C(aclk),
        .CE(E),
        .D(bp[2]),
        .Q(\x1_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \x1_reg[3] 
       (.C(aclk),
        .CE(E),
        .D(bp[3]),
        .Q(\x1_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \x1_reg[4] 
       (.C(aclk),
        .CE(E),
        .D(bp[4]),
        .Q(\x1_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \x1_reg[5] 
       (.C(aclk),
        .CE(E),
        .D(bp[5]),
        .Q(\x1_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \x1_reg[6] 
       (.C(aclk),
        .CE(E),
        .D(bp[6]),
        .Q(\x1_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \x1_reg[7] 
       (.C(aclk),
        .CE(E),
        .D(bp[7]),
        .Q(\x1_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \x1_reg[8] 
       (.C(aclk),
        .CE(E),
        .D(bp[8]),
        .Q(\x1_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \x1_reg[9] 
       (.C(aclk),
        .CE(E),
        .D(bp[9]),
        .Q(\x1_reg_n_0_[9] ),
        .R(p_0_in));
  FDRE \x2_reg[0] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[0] ),
        .Q(x2[0]),
        .R(p_0_in));
  FDRE \x2_reg[10] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[10] ),
        .Q(x2[10]),
        .R(p_0_in));
  FDRE \x2_reg[11] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[11] ),
        .Q(x2[11]),
        .R(p_0_in));
  FDRE \x2_reg[12] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[12] ),
        .Q(x2[12]),
        .R(p_0_in));
  FDRE \x2_reg[13] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[13] ),
        .Q(x2[13]),
        .R(p_0_in));
  FDRE \x2_reg[14] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[14] ),
        .Q(x2[14]),
        .R(p_0_in));
  FDRE \x2_reg[15] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[15] ),
        .Q(x2[15]),
        .R(p_0_in));
  FDRE \x2_reg[1] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[1] ),
        .Q(x2[1]),
        .R(p_0_in));
  FDRE \x2_reg[2] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[2] ),
        .Q(x2[2]),
        .R(p_0_in));
  FDRE \x2_reg[3] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[3] ),
        .Q(x2[3]),
        .R(p_0_in));
  FDRE \x2_reg[4] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[4] ),
        .Q(x2[4]),
        .R(p_0_in));
  FDRE \x2_reg[5] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[5] ),
        .Q(x2[5]),
        .R(p_0_in));
  FDRE \x2_reg[6] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[6] ),
        .Q(x2[6]),
        .R(p_0_in));
  FDRE \x2_reg[7] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[7] ),
        .Q(x2[7]),
        .R(p_0_in));
  FDRE \x2_reg[8] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[8] ),
        .Q(x2[8]),
        .R(p_0_in));
  FDRE \x2_reg[9] 
       (.C(aclk),
        .CE(E),
        .D(\x1_reg_n_0_[9] ),
        .Q(x2[9]),
        .R(p_0_in));
  FDRE \x3_reg[0] 
       (.C(aclk),
        .CE(E),
        .D(x2[0]),
        .Q(x3[0]),
        .R(p_0_in));
  FDRE \x3_reg[10] 
       (.C(aclk),
        .CE(E),
        .D(x2[10]),
        .Q(x3[10]),
        .R(p_0_in));
  FDRE \x3_reg[11] 
       (.C(aclk),
        .CE(E),
        .D(x2[11]),
        .Q(x3[11]),
        .R(p_0_in));
  FDRE \x3_reg[12] 
       (.C(aclk),
        .CE(E),
        .D(x2[12]),
        .Q(x3[12]),
        .R(p_0_in));
  FDRE \x3_reg[13] 
       (.C(aclk),
        .CE(E),
        .D(x2[13]),
        .Q(x3[13]),
        .R(p_0_in));
  FDRE \x3_reg[14] 
       (.C(aclk),
        .CE(E),
        .D(x2[14]),
        .Q(x3[14]),
        .R(p_0_in));
  FDRE \x3_reg[15] 
       (.C(aclk),
        .CE(E),
        .D(x2[15]),
        .Q(x3[15]),
        .R(p_0_in));
  FDRE \x3_reg[1] 
       (.C(aclk),
        .CE(E),
        .D(x2[1]),
        .Q(x3[1]),
        .R(p_0_in));
  FDRE \x3_reg[2] 
       (.C(aclk),
        .CE(E),
        .D(x2[2]),
        .Q(x3[2]),
        .R(p_0_in));
  FDRE \x3_reg[3] 
       (.C(aclk),
        .CE(E),
        .D(x2[3]),
        .Q(x3[3]),
        .R(p_0_in));
  FDRE \x3_reg[4] 
       (.C(aclk),
        .CE(E),
        .D(x2[4]),
        .Q(x3[4]),
        .R(p_0_in));
  FDRE \x3_reg[5] 
       (.C(aclk),
        .CE(E),
        .D(x2[5]),
        .Q(x3[5]),
        .R(p_0_in));
  FDRE \x3_reg[6] 
       (.C(aclk),
        .CE(E),
        .D(x2[6]),
        .Q(x3[6]),
        .R(p_0_in));
  FDRE \x3_reg[7] 
       (.C(aclk),
        .CE(E),
        .D(x2[7]),
        .Q(x3[7]),
        .R(p_0_in));
  FDRE \x3_reg[8] 
       (.C(aclk),
        .CE(E),
        .D(x2[8]),
        .Q(x3[8]),
        .R(p_0_in));
  FDRE \x3_reg[9] 
       (.C(aclk),
        .CE(E),
        .D(x2[9]),
        .Q(x3[9]),
        .R(p_0_in));
  FDRE \x4_reg[0] 
       (.C(aclk),
        .CE(E),
        .D(x3[0]),
        .Q(x4[0]),
        .R(p_0_in));
  FDRE \x4_reg[10] 
       (.C(aclk),
        .CE(E),
        .D(x3[10]),
        .Q(x4[10]),
        .R(p_0_in));
  FDRE \x4_reg[11] 
       (.C(aclk),
        .CE(E),
        .D(x3[11]),
        .Q(x4[11]),
        .R(p_0_in));
  FDRE \x4_reg[12] 
       (.C(aclk),
        .CE(E),
        .D(x3[12]),
        .Q(x4[12]),
        .R(p_0_in));
  FDRE \x4_reg[13] 
       (.C(aclk),
        .CE(E),
        .D(x3[13]),
        .Q(x4[13]),
        .R(p_0_in));
  FDRE \x4_reg[14] 
       (.C(aclk),
        .CE(E),
        .D(x3[14]),
        .Q(x4[14]),
        .R(p_0_in));
  FDRE \x4_reg[15] 
       (.C(aclk),
        .CE(E),
        .D(x3[15]),
        .Q(x4[15]),
        .R(p_0_in));
  FDRE \x4_reg[1] 
       (.C(aclk),
        .CE(E),
        .D(x3[1]),
        .Q(x4[1]),
        .R(p_0_in));
  FDRE \x4_reg[2] 
       (.C(aclk),
        .CE(E),
        .D(x3[2]),
        .Q(x4[2]),
        .R(p_0_in));
  FDRE \x4_reg[3] 
       (.C(aclk),
        .CE(E),
        .D(x3[3]),
        .Q(x4[3]),
        .R(p_0_in));
  FDRE \x4_reg[4] 
       (.C(aclk),
        .CE(E),
        .D(x3[4]),
        .Q(x4[4]),
        .R(p_0_in));
  FDRE \x4_reg[5] 
       (.C(aclk),
        .CE(E),
        .D(x3[5]),
        .Q(x4[5]),
        .R(p_0_in));
  FDRE \x4_reg[6] 
       (.C(aclk),
        .CE(E),
        .D(x3[6]),
        .Q(x4[6]),
        .R(p_0_in));
  FDRE \x4_reg[7] 
       (.C(aclk),
        .CE(E),
        .D(x3[7]),
        .Q(x4[7]),
        .R(p_0_in));
  FDRE \x4_reg[8] 
       (.C(aclk),
        .CE(E),
        .D(x3[8]),
        .Q(x4[8]),
        .R(p_0_in));
  FDRE \x4_reg[9] 
       (.C(aclk),
        .CE(E),
        .D(x3[9]),
        .Q(x4[9]),
        .R(p_0_in));
endmodule

(* ORIG_REF_NAME = "ecg_mwi" *) 
module ecg_system_ecg_pt_chain_1_0_ecg_mwi
   (\sr_reg[53][0]_0 ,
    mwi,
    mwi_v,
    mwi_l,
    aresetn_0,
    \out_r_reg[7]_0 ,
    \out_r_reg[15]_0 ,
    \out_r_reg[23]_0 ,
    \out_r_reg[29]_0 ,
    \out_r_reg[29]_1 ,
    CO,
    p_0_in,
    sr,
    aclk,
    m_axis_tdata,
    v1_reg_0,
    last1_reg_0,
    \width_run_reg[0] ,
    aresetn,
    Q,
    \learn_max_reg[29] ,
    \width_run_reg[0]_i_4_0 ,
    S,
    \learn_max_reg[29]_i_4_0 ,
    \learn_max_reg[29]_i_3_0 ,
    \learn_max_reg[29]_0 ,
    \width_run_reg[0]_i_17_0 ,
    \width_run_reg[0]_i_7_0 ,
    \width_run_reg[0]_i_4_1 ,
    \width_run_reg[0]_0 ,
    DI);
  output [0:0]\sr_reg[53][0]_0 ;
  output [29:0]mwi;
  output mwi_v;
  output mwi_l;
  output aresetn_0;
  output [3:0]\out_r_reg[7]_0 ;
  output [3:0]\out_r_reg[15]_0 ;
  output [3:0]\out_r_reg[23]_0 ;
  output [2:0]\out_r_reg[29]_0 ;
  output [29:0]\out_r_reg[29]_1 ;
  output [0:0]CO;
  input p_0_in;
  input [0:0]sr;
  input aclk;
  input [31:0]m_axis_tdata;
  input v1_reg_0;
  input last1_reg_0;
  input \width_run_reg[0] ;
  input aresetn;
  input [29:0]Q;
  input [29:0]\learn_max_reg[29] ;
  input [29:0]\width_run_reg[0]_i_4_0 ;
  input [3:0]S;
  input [3:0]\learn_max_reg[29]_i_4_0 ;
  input [3:0]\learn_max_reg[29]_i_3_0 ;
  input [2:0]\learn_max_reg[29]_0 ;
  input [3:0]\width_run_reg[0]_i_17_0 ;
  input [3:0]\width_run_reg[0]_i_7_0 ;
  input [3:0]\width_run_reg[0]_i_4_1 ;
  input [3:0]\width_run_reg[0]_0 ;
  input [0:0]DI;

  wire [0:0]CO;
  wire [0:0]DI;
  wire [29:0]Q;
  wire [3:0]S;
  wire aclk;
  wire aresetn;
  wire aresetn_0;
  wire last1_reg_0;
  wire \learn_max[29]_i_12_n_0 ;
  wire \learn_max[29]_i_13_n_0 ;
  wire \learn_max[29]_i_14_n_0 ;
  wire \learn_max[29]_i_15_n_0 ;
  wire \learn_max[29]_i_21_n_0 ;
  wire \learn_max[29]_i_22_n_0 ;
  wire \learn_max[29]_i_23_n_0 ;
  wire \learn_max[29]_i_24_n_0 ;
  wire \learn_max[29]_i_29_n_0 ;
  wire \learn_max[29]_i_30_n_0 ;
  wire \learn_max[29]_i_31_n_0 ;
  wire \learn_max[29]_i_32_n_0 ;
  wire \learn_max[29]_i_5_n_0 ;
  wire \learn_max[29]_i_6_n_0 ;
  wire \learn_max[29]_i_7_n_0 ;
  wire [29:0]\learn_max_reg[29] ;
  wire [2:0]\learn_max_reg[29]_0 ;
  wire \learn_max_reg[29]_i_11_n_0 ;
  wire \learn_max_reg[29]_i_11_n_1 ;
  wire \learn_max_reg[29]_i_11_n_2 ;
  wire \learn_max_reg[29]_i_11_n_3 ;
  wire \learn_max_reg[29]_i_20_n_0 ;
  wire \learn_max_reg[29]_i_20_n_1 ;
  wire \learn_max_reg[29]_i_20_n_2 ;
  wire \learn_max_reg[29]_i_20_n_3 ;
  wire [3:0]\learn_max_reg[29]_i_3_0 ;
  wire \learn_max_reg[29]_i_3_n_2 ;
  wire \learn_max_reg[29]_i_3_n_3 ;
  wire [3:0]\learn_max_reg[29]_i_4_0 ;
  wire \learn_max_reg[29]_i_4_n_0 ;
  wire \learn_max_reg[29]_i_4_n_1 ;
  wire \learn_max_reg[29]_i_4_n_2 ;
  wire \learn_max_reg[29]_i_4_n_3 ;
  wire [31:0]m_axis_tdata;
  wire [29:0]mwi;
  wire mwi_l;
  wire mwi_v;
  wire \out_r[10]_i_2_n_0 ;
  wire \out_r[10]_i_3_n_0 ;
  wire \out_r[10]_i_4_n_0 ;
  wire \out_r[10]_i_5_n_0 ;
  wire \out_r[10]_i_6_n_0 ;
  wire \out_r[10]_i_7_n_0 ;
  wire \out_r[10]_i_8_n_0 ;
  wire \out_r[10]_i_9_n_0 ;
  wire \out_r[14]_i_2_n_0 ;
  wire \out_r[14]_i_3_n_0 ;
  wire \out_r[14]_i_4_n_0 ;
  wire \out_r[14]_i_5_n_0 ;
  wire \out_r[14]_i_6_n_0 ;
  wire \out_r[14]_i_7_n_0 ;
  wire \out_r[14]_i_8_n_0 ;
  wire \out_r[14]_i_9_n_0 ;
  wire \out_r[18]_i_2_n_0 ;
  wire \out_r[18]_i_3_n_0 ;
  wire \out_r[18]_i_4_n_0 ;
  wire \out_r[18]_i_5_n_0 ;
  wire \out_r[18]_i_6_n_0 ;
  wire \out_r[18]_i_7_n_0 ;
  wire \out_r[18]_i_8_n_0 ;
  wire \out_r[18]_i_9_n_0 ;
  wire \out_r[22]_i_2_n_0 ;
  wire \out_r[22]_i_3_n_0 ;
  wire \out_r[22]_i_4_n_0 ;
  wire \out_r[22]_i_5_n_0 ;
  wire \out_r[22]_i_6_n_0 ;
  wire \out_r[22]_i_7_n_0 ;
  wire \out_r[22]_i_8_n_0 ;
  wire \out_r[22]_i_9_n_0 ;
  wire \out_r[29]_i_2_n_0 ;
  wire \out_r[29]_i_3_n_0 ;
  wire \out_r[29]_i_4_n_0 ;
  wire \out_r[29]_i_5_n_0 ;
  wire \out_r[29]_i_6_n_0 ;
  wire \out_r[2]_i_2_n_0 ;
  wire \out_r[2]_i_3_n_0 ;
  wire \out_r[2]_i_4_n_0 ;
  wire \out_r[2]_i_5_n_0 ;
  wire \out_r[2]_i_6_n_0 ;
  wire \out_r[2]_i_7_n_0 ;
  wire \out_r[2]_i_8_n_0 ;
  wire \out_r[2]_i_9_n_0 ;
  wire \out_r[6]_i_2_n_0 ;
  wire \out_r[6]_i_3_n_0 ;
  wire \out_r[6]_i_4_n_0 ;
  wire \out_r[6]_i_5_n_0 ;
  wire \out_r[6]_i_6_n_0 ;
  wire \out_r[6]_i_7_n_0 ;
  wire \out_r[6]_i_8_n_0 ;
  wire \out_r[6]_i_9_n_0 ;
  wire \out_r_reg[10]_i_1_n_0 ;
  wire \out_r_reg[10]_i_1_n_1 ;
  wire \out_r_reg[10]_i_1_n_2 ;
  wire \out_r_reg[10]_i_1_n_3 ;
  wire \out_r_reg[14]_i_1_n_0 ;
  wire \out_r_reg[14]_i_1_n_1 ;
  wire \out_r_reg[14]_i_1_n_2 ;
  wire \out_r_reg[14]_i_1_n_3 ;
  wire [3:0]\out_r_reg[15]_0 ;
  wire \out_r_reg[18]_i_1_n_0 ;
  wire \out_r_reg[18]_i_1_n_1 ;
  wire \out_r_reg[18]_i_1_n_2 ;
  wire \out_r_reg[18]_i_1_n_3 ;
  wire \out_r_reg[22]_i_1_n_0 ;
  wire \out_r_reg[22]_i_1_n_1 ;
  wire \out_r_reg[22]_i_1_n_2 ;
  wire \out_r_reg[22]_i_1_n_3 ;
  wire [3:0]\out_r_reg[23]_0 ;
  wire [2:0]\out_r_reg[29]_0 ;
  wire [29:0]\out_r_reg[29]_1 ;
  wire \out_r_reg[29]_i_1_n_1 ;
  wire \out_r_reg[29]_i_1_n_2 ;
  wire \out_r_reg[29]_i_1_n_3 ;
  wire \out_r_reg[2]_i_1_n_0 ;
  wire \out_r_reg[2]_i_1_n_1 ;
  wire \out_r_reg[2]_i_1_n_2 ;
  wire \out_r_reg[2]_i_1_n_3 ;
  wire \out_r_reg[6]_i_1_n_0 ;
  wire \out_r_reg[6]_i_1_n_1 ;
  wire \out_r_reg[6]_i_1_n_2 ;
  wire \out_r_reg[6]_i_1_n_3 ;
  wire [3:0]\out_r_reg[7]_0 ;
  wire p_0_in;
  wire [0:0]sr;
  wire \sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ;
  wire \sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ;
  wire \sr_reg[52][0]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][10]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][11]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][12]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][13]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][14]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][15]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][16]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][17]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][18]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][19]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][1]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][20]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][21]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][22]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][23]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][24]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][25]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][26]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][27]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][28]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][29]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][2]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][30]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][31]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][3]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][4]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][5]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][6]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][7]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][8]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire \sr_reg[52][9]_inst_u_mwi_sr_reg_r_125_n_0 ;
  wire [0:0]\sr_reg[53][0]_0 ;
  wire [31:1]\sr_reg[53]_4 ;
  wire sr_reg_gate__0_n_0;
  wire sr_reg_gate__10_n_0;
  wire sr_reg_gate__11_n_0;
  wire sr_reg_gate__12_n_0;
  wire sr_reg_gate__13_n_0;
  wire sr_reg_gate__14_n_0;
  wire sr_reg_gate__15_n_0;
  wire sr_reg_gate__16_n_0;
  wire sr_reg_gate__17_n_0;
  wire sr_reg_gate__18_n_0;
  wire sr_reg_gate__19_n_0;
  wire sr_reg_gate__1_n_0;
  wire sr_reg_gate__20_n_0;
  wire sr_reg_gate__21_n_0;
  wire sr_reg_gate__22_n_0;
  wire sr_reg_gate__23_n_0;
  wire sr_reg_gate__24_n_0;
  wire sr_reg_gate__25_n_0;
  wire sr_reg_gate__26_n_0;
  wire sr_reg_gate__27_n_0;
  wire sr_reg_gate__28_n_0;
  wire sr_reg_gate__29_n_0;
  wire sr_reg_gate__2_n_0;
  wire sr_reg_gate__30_n_0;
  wire sr_reg_gate__3_n_0;
  wire sr_reg_gate__4_n_0;
  wire sr_reg_gate__5_n_0;
  wire sr_reg_gate__6_n_0;
  wire sr_reg_gate__7_n_0;
  wire sr_reg_gate__8_n_0;
  wire sr_reg_gate__9_n_0;
  wire sr_reg_gate_n_0;
  wire sr_reg_r_100_n_0;
  wire sr_reg_r_101_n_0;
  wire sr_reg_r_102_n_0;
  wire sr_reg_r_103_n_0;
  wire sr_reg_r_104_n_0;
  wire sr_reg_r_105_n_0;
  wire sr_reg_r_106_n_0;
  wire sr_reg_r_107_n_0;
  wire sr_reg_r_108_n_0;
  wire sr_reg_r_109_n_0;
  wire sr_reg_r_110_n_0;
  wire sr_reg_r_111_n_0;
  wire sr_reg_r_112_n_0;
  wire sr_reg_r_113_n_0;
  wire sr_reg_r_114_n_0;
  wire sr_reg_r_115_n_0;
  wire sr_reg_r_116_n_0;
  wire sr_reg_r_117_n_0;
  wire sr_reg_r_118_n_0;
  wire sr_reg_r_119_n_0;
  wire sr_reg_r_120_n_0;
  wire sr_reg_r_121_n_0;
  wire sr_reg_r_122_n_0;
  wire sr_reg_r_123_n_0;
  wire sr_reg_r_124_n_0;
  wire sr_reg_r_125_n_0;
  wire sr_reg_r_74_n_0;
  wire sr_reg_r_75_n_0;
  wire sr_reg_r_76_n_0;
  wire sr_reg_r_77_n_0;
  wire sr_reg_r_78_n_0;
  wire sr_reg_r_79_n_0;
  wire sr_reg_r_80_n_0;
  wire sr_reg_r_81_n_0;
  wire sr_reg_r_82_n_0;
  wire sr_reg_r_83_n_0;
  wire sr_reg_r_84_n_0;
  wire sr_reg_r_85_n_0;
  wire sr_reg_r_86_n_0;
  wire sr_reg_r_87_n_0;
  wire sr_reg_r_88_n_0;
  wire sr_reg_r_89_n_0;
  wire sr_reg_r_90_n_0;
  wire sr_reg_r_91_n_0;
  wire sr_reg_r_92_n_0;
  wire sr_reg_r_93_n_0;
  wire sr_reg_r_94_n_0;
  wire sr_reg_r_95_n_0;
  wire sr_reg_r_96_n_0;
  wire sr_reg_r_97_n_0;
  wire sr_reg_r_98_n_0;
  wire sr_reg_r_99_n_0;
  wire sr_reg_r_n_0;
  wire [5:0]sum;
  wire \sum[3]_i_2_n_0 ;
  wire \sum[3]_i_3_n_0 ;
  wire \sum[3]_i_5_n_0 ;
  wire \sum[3]_i_6_n_0 ;
  wire \sum[3]_i_7_n_0 ;
  wire \sum[3]_i_8_n_0 ;
  wire \sum[5]_i_10_n_0 ;
  wire \sum[5]_i_3_n_0 ;
  wire \sum[5]_i_4_n_0 ;
  wire \sum[5]_i_5_n_0 ;
  wire \sum[5]_i_6_n_0 ;
  wire \sum[5]_i_7_n_0 ;
  wire \sum[5]_i_8_n_0 ;
  wire \sum[5]_i_9_n_0 ;
  wire [35:0]sum_new;
  wire \sum_reg[3]_i_1_n_0 ;
  wire \sum_reg[3]_i_1_n_1 ;
  wire \sum_reg[3]_i_1_n_2 ;
  wire \sum_reg[3]_i_1_n_3 ;
  wire \sum_reg[5]_i_2_n_0 ;
  wire \sum_reg[5]_i_2_n_1 ;
  wire \sum_reg[5]_i_2_n_2 ;
  wire \sum_reg[5]_i_2_n_3 ;
  wire v1_reg_0;
  wire \width_run[0]_i_10_n_0 ;
  wire \width_run[0]_i_18_n_0 ;
  wire \width_run[0]_i_19_n_0 ;
  wire \width_run[0]_i_20_n_0 ;
  wire \width_run[0]_i_21_n_0 ;
  wire \width_run[0]_i_28_n_0 ;
  wire \width_run[0]_i_29_n_0 ;
  wire \width_run[0]_i_30_n_0 ;
  wire \width_run[0]_i_31_n_0 ;
  wire \width_run[0]_i_36_n_0 ;
  wire \width_run[0]_i_37_n_0 ;
  wire \width_run[0]_i_38_n_0 ;
  wire \width_run[0]_i_39_n_0 ;
  wire \width_run[0]_i_8_n_0 ;
  wire \width_run[0]_i_9_n_0 ;
  wire \width_run_reg[0] ;
  wire [3:0]\width_run_reg[0]_0 ;
  wire [3:0]\width_run_reg[0]_i_17_0 ;
  wire \width_run_reg[0]_i_17_n_0 ;
  wire \width_run_reg[0]_i_17_n_1 ;
  wire \width_run_reg[0]_i_17_n_2 ;
  wire \width_run_reg[0]_i_17_n_3 ;
  wire \width_run_reg[0]_i_27_n_0 ;
  wire \width_run_reg[0]_i_27_n_1 ;
  wire \width_run_reg[0]_i_27_n_2 ;
  wire \width_run_reg[0]_i_27_n_3 ;
  wire [29:0]\width_run_reg[0]_i_4_0 ;
  wire [3:0]\width_run_reg[0]_i_4_1 ;
  wire \width_run_reg[0]_i_4_n_0 ;
  wire \width_run_reg[0]_i_4_n_1 ;
  wire \width_run_reg[0]_i_4_n_2 ;
  wire \width_run_reg[0]_i_4_n_3 ;
  wire [3:0]\width_run_reg[0]_i_7_0 ;
  wire \width_run_reg[0]_i_7_n_0 ;
  wire \width_run_reg[0]_i_7_n_1 ;
  wire \width_run_reg[0]_i_7_n_2 ;
  wire \width_run_reg[0]_i_7_n_3 ;
  wire [3:0]\NLW_learn_max_reg[29]_i_11_O_UNCONNECTED ;
  wire [3:0]\NLW_learn_max_reg[29]_i_20_O_UNCONNECTED ;
  wire [3:3]\NLW_learn_max_reg[29]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_learn_max_reg[29]_i_3_O_UNCONNECTED ;
  wire [3:0]\NLW_learn_max_reg[29]_i_4_O_UNCONNECTED ;
  wire [3:3]\NLW_out_r_reg[29]_i_1_CO_UNCONNECTED ;
  wire \NLW_sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ;
  wire \NLW_sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire \NLW_sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ;
  wire [3:0]\NLW_width_run_reg[0]_i_17_O_UNCONNECTED ;
  wire [3:0]\NLW_width_run_reg[0]_i_27_O_UNCONNECTED ;
  wire [3:0]\NLW_width_run_reg[0]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_width_run_reg[0]_i_7_O_UNCONNECTED ;

  FDRE last1_reg
       (.C(aclk),
        .CE(1'b1),
        .D(last1_reg_0),
        .Q(mwi_l),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[0]_i_1 
       (.I0(mwi[0]),
        .I1(CO),
        .I2(\learn_max_reg[29] [0]),
        .O(\out_r_reg[29]_1 [0]));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[10]_i_1 
       (.I0(mwi[10]),
        .I1(CO),
        .I2(\learn_max_reg[29] [10]),
        .O(\out_r_reg[29]_1 [10]));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[11]_i_1 
       (.I0(mwi[11]),
        .I1(CO),
        .I2(\learn_max_reg[29] [11]),
        .O(\out_r_reg[29]_1 [11]));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[12]_i_1 
       (.I0(mwi[12]),
        .I1(CO),
        .I2(\learn_max_reg[29] [12]),
        .O(\out_r_reg[29]_1 [12]));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[13]_i_1 
       (.I0(mwi[13]),
        .I1(CO),
        .I2(\learn_max_reg[29] [13]),
        .O(\out_r_reg[29]_1 [13]));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[14]_i_1 
       (.I0(mwi[14]),
        .I1(CO),
        .I2(\learn_max_reg[29] [14]),
        .O(\out_r_reg[29]_1 [14]));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[15]_i_1 
       (.I0(mwi[15]),
        .I1(CO),
        .I2(\learn_max_reg[29] [15]),
        .O(\out_r_reg[29]_1 [15]));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[16]_i_1 
       (.I0(mwi[16]),
        .I1(CO),
        .I2(\learn_max_reg[29] [16]),
        .O(\out_r_reg[29]_1 [16]));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[17]_i_1 
       (.I0(mwi[17]),
        .I1(CO),
        .I2(\learn_max_reg[29] [17]),
        .O(\out_r_reg[29]_1 [17]));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[18]_i_1 
       (.I0(mwi[18]),
        .I1(CO),
        .I2(\learn_max_reg[29] [18]),
        .O(\out_r_reg[29]_1 [18]));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[19]_i_1 
       (.I0(mwi[19]),
        .I1(CO),
        .I2(\learn_max_reg[29] [19]),
        .O(\out_r_reg[29]_1 [19]));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[1]_i_1 
       (.I0(mwi[1]),
        .I1(CO),
        .I2(\learn_max_reg[29] [1]),
        .O(\out_r_reg[29]_1 [1]));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[20]_i_1 
       (.I0(mwi[20]),
        .I1(CO),
        .I2(\learn_max_reg[29] [20]),
        .O(\out_r_reg[29]_1 [20]));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[21]_i_1 
       (.I0(mwi[21]),
        .I1(CO),
        .I2(\learn_max_reg[29] [21]),
        .O(\out_r_reg[29]_1 [21]));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[22]_i_1 
       (.I0(mwi[22]),
        .I1(CO),
        .I2(\learn_max_reg[29] [22]),
        .O(\out_r_reg[29]_1 [22]));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[23]_i_1 
       (.I0(mwi[23]),
        .I1(CO),
        .I2(\learn_max_reg[29] [23]),
        .O(\out_r_reg[29]_1 [23]));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[24]_i_1 
       (.I0(mwi[24]),
        .I1(CO),
        .I2(\learn_max_reg[29] [24]),
        .O(\out_r_reg[29]_1 [24]));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[25]_i_1 
       (.I0(mwi[25]),
        .I1(CO),
        .I2(\learn_max_reg[29] [25]),
        .O(\out_r_reg[29]_1 [25]));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[26]_i_1 
       (.I0(mwi[26]),
        .I1(CO),
        .I2(\learn_max_reg[29] [26]),
        .O(\out_r_reg[29]_1 [26]));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[27]_i_1 
       (.I0(mwi[27]),
        .I1(CO),
        .I2(\learn_max_reg[29] [27]),
        .O(\out_r_reg[29]_1 [27]));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[28]_i_1 
       (.I0(mwi[28]),
        .I1(CO),
        .I2(\learn_max_reg[29] [28]),
        .O(\out_r_reg[29]_1 [28]));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_12 
       (.I0(mwi[23]),
        .I1(\learn_max_reg[29] [23]),
        .I2(mwi[22]),
        .I3(\learn_max_reg[29] [22]),
        .O(\learn_max[29]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_13 
       (.I0(mwi[21]),
        .I1(\learn_max_reg[29] [21]),
        .I2(mwi[20]),
        .I3(\learn_max_reg[29] [20]),
        .O(\learn_max[29]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_14 
       (.I0(mwi[19]),
        .I1(\learn_max_reg[29] [19]),
        .I2(mwi[18]),
        .I3(\learn_max_reg[29] [18]),
        .O(\learn_max[29]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_15 
       (.I0(mwi[17]),
        .I1(\learn_max_reg[29] [17]),
        .I2(mwi[16]),
        .I3(\learn_max_reg[29] [16]),
        .O(\learn_max[29]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[29]_i_2 
       (.I0(mwi[29]),
        .I1(CO),
        .I2(\learn_max_reg[29] [29]),
        .O(\out_r_reg[29]_1 [29]));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_21 
       (.I0(mwi[15]),
        .I1(\learn_max_reg[29] [15]),
        .I2(mwi[14]),
        .I3(\learn_max_reg[29] [14]),
        .O(\learn_max[29]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_22 
       (.I0(mwi[13]),
        .I1(\learn_max_reg[29] [13]),
        .I2(mwi[12]),
        .I3(\learn_max_reg[29] [12]),
        .O(\learn_max[29]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_23 
       (.I0(mwi[11]),
        .I1(\learn_max_reg[29] [11]),
        .I2(mwi[10]),
        .I3(\learn_max_reg[29] [10]),
        .O(\learn_max[29]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_24 
       (.I0(mwi[9]),
        .I1(\learn_max_reg[29] [9]),
        .I2(mwi[8]),
        .I3(\learn_max_reg[29] [8]),
        .O(\learn_max[29]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_29 
       (.I0(mwi[7]),
        .I1(\learn_max_reg[29] [7]),
        .I2(mwi[6]),
        .I3(\learn_max_reg[29] [6]),
        .O(\learn_max[29]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_30 
       (.I0(mwi[5]),
        .I1(\learn_max_reg[29] [5]),
        .I2(mwi[4]),
        .I3(\learn_max_reg[29] [4]),
        .O(\learn_max[29]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_31 
       (.I0(mwi[3]),
        .I1(\learn_max_reg[29] [3]),
        .I2(mwi[2]),
        .I3(\learn_max_reg[29] [2]),
        .O(\learn_max[29]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_32 
       (.I0(mwi[1]),
        .I1(\learn_max_reg[29] [1]),
        .I2(mwi[0]),
        .I3(\learn_max_reg[29] [0]),
        .O(\learn_max[29]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_5 
       (.I0(mwi[29]),
        .I1(\learn_max_reg[29] [29]),
        .I2(mwi[28]),
        .I3(\learn_max_reg[29] [28]),
        .O(\learn_max[29]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_6 
       (.I0(mwi[27]),
        .I1(\learn_max_reg[29] [27]),
        .I2(mwi[26]),
        .I3(\learn_max_reg[29] [26]),
        .O(\learn_max[29]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \learn_max[29]_i_7 
       (.I0(mwi[25]),
        .I1(\learn_max_reg[29] [25]),
        .I2(mwi[24]),
        .I3(\learn_max_reg[29] [24]),
        .O(\learn_max[29]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[2]_i_1 
       (.I0(mwi[2]),
        .I1(CO),
        .I2(\learn_max_reg[29] [2]),
        .O(\out_r_reg[29]_1 [2]));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[3]_i_1 
       (.I0(mwi[3]),
        .I1(CO),
        .I2(\learn_max_reg[29] [3]),
        .O(\out_r_reg[29]_1 [3]));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[4]_i_1 
       (.I0(mwi[4]),
        .I1(CO),
        .I2(\learn_max_reg[29] [4]),
        .O(\out_r_reg[29]_1 [4]));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[5]_i_1 
       (.I0(mwi[5]),
        .I1(CO),
        .I2(\learn_max_reg[29] [5]),
        .O(\out_r_reg[29]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[6]_i_1 
       (.I0(mwi[6]),
        .I1(CO),
        .I2(\learn_max_reg[29] [6]),
        .O(\out_r_reg[29]_1 [6]));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[7]_i_1 
       (.I0(mwi[7]),
        .I1(CO),
        .I2(\learn_max_reg[29] [7]),
        .O(\out_r_reg[29]_1 [7]));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[8]_i_1 
       (.I0(mwi[8]),
        .I1(CO),
        .I2(\learn_max_reg[29] [8]),
        .O(\out_r_reg[29]_1 [8]));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \learn_max[9]_i_1 
       (.I0(mwi[9]),
        .I1(CO),
        .I2(\learn_max_reg[29] [9]),
        .O(\out_r_reg[29]_1 [9]));
  CARRY4 \learn_max_reg[29]_i_11 
       (.CI(\learn_max_reg[29]_i_20_n_0 ),
        .CO({\learn_max_reg[29]_i_11_n_0 ,\learn_max_reg[29]_i_11_n_1 ,\learn_max_reg[29]_i_11_n_2 ,\learn_max_reg[29]_i_11_n_3 }),
        .CYINIT(1'b0),
        .DI({\learn_max[29]_i_21_n_0 ,\learn_max[29]_i_22_n_0 ,\learn_max[29]_i_23_n_0 ,\learn_max[29]_i_24_n_0 }),
        .O(\NLW_learn_max_reg[29]_i_11_O_UNCONNECTED [3:0]),
        .S(\learn_max_reg[29]_i_4_0 ));
  CARRY4 \learn_max_reg[29]_i_20 
       (.CI(1'b0),
        .CO({\learn_max_reg[29]_i_20_n_0 ,\learn_max_reg[29]_i_20_n_1 ,\learn_max_reg[29]_i_20_n_2 ,\learn_max_reg[29]_i_20_n_3 }),
        .CYINIT(1'b0),
        .DI({\learn_max[29]_i_29_n_0 ,\learn_max[29]_i_30_n_0 ,\learn_max[29]_i_31_n_0 ,\learn_max[29]_i_32_n_0 }),
        .O(\NLW_learn_max_reg[29]_i_20_O_UNCONNECTED [3:0]),
        .S(S));
  CARRY4 \learn_max_reg[29]_i_3 
       (.CI(\learn_max_reg[29]_i_4_n_0 ),
        .CO({\NLW_learn_max_reg[29]_i_3_CO_UNCONNECTED [3],CO,\learn_max_reg[29]_i_3_n_2 ,\learn_max_reg[29]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\learn_max[29]_i_5_n_0 ,\learn_max[29]_i_6_n_0 ,\learn_max[29]_i_7_n_0 }),
        .O(\NLW_learn_max_reg[29]_i_3_O_UNCONNECTED [3:0]),
        .S({1'b0,\learn_max_reg[29]_0 }));
  CARRY4 \learn_max_reg[29]_i_4 
       (.CI(\learn_max_reg[29]_i_11_n_0 ),
        .CO({\learn_max_reg[29]_i_4_n_0 ,\learn_max_reg[29]_i_4_n_1 ,\learn_max_reg[29]_i_4_n_2 ,\learn_max_reg[29]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({\learn_max[29]_i_12_n_0 ,\learn_max[29]_i_13_n_0 ,\learn_max[29]_i_14_n_0 ,\learn_max[29]_i_15_n_0 }),
        .O(\NLW_learn_max_reg[29]_i_4_O_UNCONNECTED [3:0]),
        .S(\learn_max_reg[29]_i_3_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_17 
       (.I0(mwi[29]),
        .I1(Q[29]),
        .I2(mwi[28]),
        .I3(Q[28]),
        .O(\out_r_reg[29]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_18 
       (.I0(mwi[27]),
        .I1(Q[27]),
        .I2(mwi[26]),
        .I3(Q[26]),
        .O(\out_r_reg[29]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_19 
       (.I0(mwi[25]),
        .I1(Q[25]),
        .I2(mwi[24]),
        .I3(Q[24]),
        .O(\out_r_reg[29]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_39 
       (.I0(mwi[23]),
        .I1(Q[23]),
        .I2(mwi[22]),
        .I3(Q[22]),
        .O(\out_r_reg[23]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_40 
       (.I0(mwi[21]),
        .I1(Q[21]),
        .I2(mwi[20]),
        .I3(Q[20]),
        .O(\out_r_reg[23]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_41 
       (.I0(mwi[19]),
        .I1(Q[19]),
        .I2(mwi[18]),
        .I3(Q[18]),
        .O(\out_r_reg[23]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_42 
       (.I0(mwi[17]),
        .I1(Q[17]),
        .I2(mwi[16]),
        .I3(Q[16]),
        .O(\out_r_reg[23]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_58 
       (.I0(mwi[15]),
        .I1(Q[15]),
        .I2(mwi[14]),
        .I3(Q[14]),
        .O(\out_r_reg[15]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_59 
       (.I0(mwi[13]),
        .I1(Q[13]),
        .I2(mwi[12]),
        .I3(Q[12]),
        .O(\out_r_reg[15]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_60 
       (.I0(mwi[11]),
        .I1(Q[11]),
        .I2(mwi[10]),
        .I3(Q[10]),
        .O(\out_r_reg[15]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_61 
       (.I0(mwi[9]),
        .I1(Q[9]),
        .I2(mwi[8]),
        .I3(Q[8]),
        .O(\out_r_reg[15]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_78 
       (.I0(mwi[7]),
        .I1(Q[7]),
        .I2(mwi[6]),
        .I3(Q[6]),
        .O(\out_r_reg[7]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_79 
       (.I0(mwi[5]),
        .I1(Q[5]),
        .I2(mwi[4]),
        .I3(Q[4]),
        .O(\out_r_reg[7]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_80 
       (.I0(mwi[3]),
        .I1(Q[3]),
        .I2(mwi[2]),
        .I3(Q[2]),
        .O(\out_r_reg[7]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_81 
       (.I0(mwi[1]),
        .I1(Q[1]),
        .I2(mwi[0]),
        .I3(Q[0]),
        .O(\out_r_reg[7]_0 [0]));
  (* HLUTNM = "lutpair65" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[10]_i_2 
       (.I0(\sr_reg[53]_4 [18]),
        .I1(m_axis_tdata[18]),
        .I2(mwi[12]),
        .O(\out_r[10]_i_2_n_0 ));
  (* HLUTNM = "lutpair64" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[10]_i_3 
       (.I0(\sr_reg[53]_4 [17]),
        .I1(m_axis_tdata[17]),
        .I2(mwi[11]),
        .O(\out_r[10]_i_3_n_0 ));
  (* HLUTNM = "lutpair63" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[10]_i_4 
       (.I0(\sr_reg[53]_4 [16]),
        .I1(m_axis_tdata[16]),
        .I2(mwi[10]),
        .O(\out_r[10]_i_4_n_0 ));
  (* HLUTNM = "lutpair62" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[10]_i_5 
       (.I0(\sr_reg[53]_4 [15]),
        .I1(m_axis_tdata[15]),
        .I2(mwi[9]),
        .O(\out_r[10]_i_5_n_0 ));
  (* HLUTNM = "lutpair66" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[10]_i_6 
       (.I0(\sr_reg[53]_4 [19]),
        .I1(m_axis_tdata[19]),
        .I2(mwi[13]),
        .I3(\out_r[10]_i_2_n_0 ),
        .O(\out_r[10]_i_6_n_0 ));
  (* HLUTNM = "lutpair65" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[10]_i_7 
       (.I0(\sr_reg[53]_4 [18]),
        .I1(m_axis_tdata[18]),
        .I2(mwi[12]),
        .I3(\out_r[10]_i_3_n_0 ),
        .O(\out_r[10]_i_7_n_0 ));
  (* HLUTNM = "lutpair64" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[10]_i_8 
       (.I0(\sr_reg[53]_4 [17]),
        .I1(m_axis_tdata[17]),
        .I2(mwi[11]),
        .I3(\out_r[10]_i_4_n_0 ),
        .O(\out_r[10]_i_8_n_0 ));
  (* HLUTNM = "lutpair63" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[10]_i_9 
       (.I0(\sr_reg[53]_4 [16]),
        .I1(m_axis_tdata[16]),
        .I2(mwi[10]),
        .I3(\out_r[10]_i_5_n_0 ),
        .O(\out_r[10]_i_9_n_0 ));
  (* HLUTNM = "lutpair69" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[14]_i_2 
       (.I0(\sr_reg[53]_4 [22]),
        .I1(m_axis_tdata[22]),
        .I2(mwi[16]),
        .O(\out_r[14]_i_2_n_0 ));
  (* HLUTNM = "lutpair68" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[14]_i_3 
       (.I0(\sr_reg[53]_4 [21]),
        .I1(m_axis_tdata[21]),
        .I2(mwi[15]),
        .O(\out_r[14]_i_3_n_0 ));
  (* HLUTNM = "lutpair67" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[14]_i_4 
       (.I0(\sr_reg[53]_4 [20]),
        .I1(m_axis_tdata[20]),
        .I2(mwi[14]),
        .O(\out_r[14]_i_4_n_0 ));
  (* HLUTNM = "lutpair66" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[14]_i_5 
       (.I0(\sr_reg[53]_4 [19]),
        .I1(m_axis_tdata[19]),
        .I2(mwi[13]),
        .O(\out_r[14]_i_5_n_0 ));
  (* HLUTNM = "lutpair70" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[14]_i_6 
       (.I0(\sr_reg[53]_4 [23]),
        .I1(m_axis_tdata[23]),
        .I2(mwi[17]),
        .I3(\out_r[14]_i_2_n_0 ),
        .O(\out_r[14]_i_6_n_0 ));
  (* HLUTNM = "lutpair69" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[14]_i_7 
       (.I0(\sr_reg[53]_4 [22]),
        .I1(m_axis_tdata[22]),
        .I2(mwi[16]),
        .I3(\out_r[14]_i_3_n_0 ),
        .O(\out_r[14]_i_7_n_0 ));
  (* HLUTNM = "lutpair68" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[14]_i_8 
       (.I0(\sr_reg[53]_4 [21]),
        .I1(m_axis_tdata[21]),
        .I2(mwi[15]),
        .I3(\out_r[14]_i_4_n_0 ),
        .O(\out_r[14]_i_8_n_0 ));
  (* HLUTNM = "lutpair67" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[14]_i_9 
       (.I0(\sr_reg[53]_4 [20]),
        .I1(m_axis_tdata[20]),
        .I2(mwi[14]),
        .I3(\out_r[14]_i_5_n_0 ),
        .O(\out_r[14]_i_9_n_0 ));
  (* HLUTNM = "lutpair73" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[18]_i_2 
       (.I0(\sr_reg[53]_4 [26]),
        .I1(m_axis_tdata[26]),
        .I2(mwi[20]),
        .O(\out_r[18]_i_2_n_0 ));
  (* HLUTNM = "lutpair72" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[18]_i_3 
       (.I0(\sr_reg[53]_4 [25]),
        .I1(m_axis_tdata[25]),
        .I2(mwi[19]),
        .O(\out_r[18]_i_3_n_0 ));
  (* HLUTNM = "lutpair71" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[18]_i_4 
       (.I0(\sr_reg[53]_4 [24]),
        .I1(m_axis_tdata[24]),
        .I2(mwi[18]),
        .O(\out_r[18]_i_4_n_0 ));
  (* HLUTNM = "lutpair70" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[18]_i_5 
       (.I0(\sr_reg[53]_4 [23]),
        .I1(m_axis_tdata[23]),
        .I2(mwi[17]),
        .O(\out_r[18]_i_5_n_0 ));
  (* HLUTNM = "lutpair74" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[18]_i_6 
       (.I0(\sr_reg[53]_4 [27]),
        .I1(m_axis_tdata[27]),
        .I2(mwi[21]),
        .I3(\out_r[18]_i_2_n_0 ),
        .O(\out_r[18]_i_6_n_0 ));
  (* HLUTNM = "lutpair73" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[18]_i_7 
       (.I0(\sr_reg[53]_4 [26]),
        .I1(m_axis_tdata[26]),
        .I2(mwi[20]),
        .I3(\out_r[18]_i_3_n_0 ),
        .O(\out_r[18]_i_7_n_0 ));
  (* HLUTNM = "lutpair72" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[18]_i_8 
       (.I0(\sr_reg[53]_4 [25]),
        .I1(m_axis_tdata[25]),
        .I2(mwi[19]),
        .I3(\out_r[18]_i_4_n_0 ),
        .O(\out_r[18]_i_8_n_0 ));
  (* HLUTNM = "lutpair71" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[18]_i_9 
       (.I0(\sr_reg[53]_4 [24]),
        .I1(m_axis_tdata[24]),
        .I2(mwi[18]),
        .I3(\out_r[18]_i_5_n_0 ),
        .O(\out_r[18]_i_9_n_0 ));
  (* HLUTNM = "lutpair77" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[22]_i_2 
       (.I0(\sr_reg[53]_4 [30]),
        .I1(m_axis_tdata[30]),
        .I2(mwi[24]),
        .O(\out_r[22]_i_2_n_0 ));
  (* HLUTNM = "lutpair76" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[22]_i_3 
       (.I0(\sr_reg[53]_4 [29]),
        .I1(m_axis_tdata[29]),
        .I2(mwi[23]),
        .O(\out_r[22]_i_3_n_0 ));
  (* HLUTNM = "lutpair75" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[22]_i_4 
       (.I0(\sr_reg[53]_4 [28]),
        .I1(m_axis_tdata[28]),
        .I2(mwi[22]),
        .O(\out_r[22]_i_4_n_0 ));
  (* HLUTNM = "lutpair74" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[22]_i_5 
       (.I0(\sr_reg[53]_4 [27]),
        .I1(m_axis_tdata[27]),
        .I2(mwi[21]),
        .O(\out_r[22]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[22]_i_6 
       (.I0(\out_r[22]_i_2_n_0 ),
        .I1(\sr_reg[53]_4 [31]),
        .I2(m_axis_tdata[31]),
        .I3(mwi[25]),
        .O(\out_r[22]_i_6_n_0 ));
  (* HLUTNM = "lutpair77" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[22]_i_7 
       (.I0(\sr_reg[53]_4 [30]),
        .I1(m_axis_tdata[30]),
        .I2(mwi[24]),
        .I3(\out_r[22]_i_3_n_0 ),
        .O(\out_r[22]_i_7_n_0 ));
  (* HLUTNM = "lutpair76" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[22]_i_8 
       (.I0(\sr_reg[53]_4 [29]),
        .I1(m_axis_tdata[29]),
        .I2(mwi[23]),
        .I3(\out_r[22]_i_4_n_0 ),
        .O(\out_r[22]_i_8_n_0 ));
  (* HLUTNM = "lutpair75" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[22]_i_9 
       (.I0(\sr_reg[53]_4 [28]),
        .I1(m_axis_tdata[28]),
        .I2(mwi[22]),
        .I3(\out_r[22]_i_5_n_0 ),
        .O(\out_r[22]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[29]_i_2 
       (.I0(\sr_reg[53]_4 [31]),
        .I1(m_axis_tdata[31]),
        .I2(mwi[25]),
        .O(\out_r[29]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \out_r[29]_i_3 
       (.I0(mwi[28]),
        .I1(mwi[29]),
        .O(\out_r[29]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \out_r[29]_i_4 
       (.I0(mwi[27]),
        .I1(mwi[28]),
        .O(\out_r[29]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \out_r[29]_i_5 
       (.I0(mwi[26]),
        .I1(mwi[27]),
        .O(\out_r[29]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8E71)) 
    \out_r[29]_i_6 
       (.I0(mwi[25]),
        .I1(m_axis_tdata[31]),
        .I2(\sr_reg[53]_4 [31]),
        .I3(mwi[26]),
        .O(\out_r[29]_i_6_n_0 ));
  (* HLUTNM = "lutpair57" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[2]_i_2 
       (.I0(\sr_reg[53]_4 [10]),
        .I1(m_axis_tdata[10]),
        .I2(mwi[4]),
        .O(\out_r[2]_i_2_n_0 ));
  (* HLUTNM = "lutpair56" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[2]_i_3 
       (.I0(\sr_reg[53]_4 [9]),
        .I1(m_axis_tdata[9]),
        .I2(mwi[3]),
        .O(\out_r[2]_i_3_n_0 ));
  (* HLUTNM = "lutpair55" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[2]_i_4 
       (.I0(\sr_reg[53]_4 [8]),
        .I1(m_axis_tdata[8]),
        .I2(mwi[2]),
        .O(\out_r[2]_i_4_n_0 ));
  (* HLUTNM = "lutpair54" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[2]_i_5 
       (.I0(\sr_reg[53]_4 [7]),
        .I1(m_axis_tdata[7]),
        .I2(mwi[1]),
        .O(\out_r[2]_i_5_n_0 ));
  (* HLUTNM = "lutpair58" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[2]_i_6 
       (.I0(\sr_reg[53]_4 [11]),
        .I1(m_axis_tdata[11]),
        .I2(mwi[5]),
        .I3(\out_r[2]_i_2_n_0 ),
        .O(\out_r[2]_i_6_n_0 ));
  (* HLUTNM = "lutpair57" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[2]_i_7 
       (.I0(\sr_reg[53]_4 [10]),
        .I1(m_axis_tdata[10]),
        .I2(mwi[4]),
        .I3(\out_r[2]_i_3_n_0 ),
        .O(\out_r[2]_i_7_n_0 ));
  (* HLUTNM = "lutpair56" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[2]_i_8 
       (.I0(\sr_reg[53]_4 [9]),
        .I1(m_axis_tdata[9]),
        .I2(mwi[3]),
        .I3(\out_r[2]_i_4_n_0 ),
        .O(\out_r[2]_i_8_n_0 ));
  (* HLUTNM = "lutpair55" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[2]_i_9 
       (.I0(\sr_reg[53]_4 [8]),
        .I1(m_axis_tdata[8]),
        .I2(mwi[2]),
        .I3(\out_r[2]_i_5_n_0 ),
        .O(\out_r[2]_i_9_n_0 ));
  (* HLUTNM = "lutpair61" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[6]_i_2 
       (.I0(\sr_reg[53]_4 [14]),
        .I1(m_axis_tdata[14]),
        .I2(mwi[8]),
        .O(\out_r[6]_i_2_n_0 ));
  (* HLUTNM = "lutpair60" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[6]_i_3 
       (.I0(\sr_reg[53]_4 [13]),
        .I1(m_axis_tdata[13]),
        .I2(mwi[7]),
        .O(\out_r[6]_i_3_n_0 ));
  (* HLUTNM = "lutpair59" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[6]_i_4 
       (.I0(\sr_reg[53]_4 [12]),
        .I1(m_axis_tdata[12]),
        .I2(mwi[6]),
        .O(\out_r[6]_i_4_n_0 ));
  (* HLUTNM = "lutpair58" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \out_r[6]_i_5 
       (.I0(\sr_reg[53]_4 [11]),
        .I1(m_axis_tdata[11]),
        .I2(mwi[5]),
        .O(\out_r[6]_i_5_n_0 ));
  (* HLUTNM = "lutpair62" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[6]_i_6 
       (.I0(\sr_reg[53]_4 [15]),
        .I1(m_axis_tdata[15]),
        .I2(mwi[9]),
        .I3(\out_r[6]_i_2_n_0 ),
        .O(\out_r[6]_i_6_n_0 ));
  (* HLUTNM = "lutpair61" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[6]_i_7 
       (.I0(\sr_reg[53]_4 [14]),
        .I1(m_axis_tdata[14]),
        .I2(mwi[8]),
        .I3(\out_r[6]_i_3_n_0 ),
        .O(\out_r[6]_i_7_n_0 ));
  (* HLUTNM = "lutpair60" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[6]_i_8 
       (.I0(\sr_reg[53]_4 [13]),
        .I1(m_axis_tdata[13]),
        .I2(mwi[7]),
        .I3(\out_r[6]_i_4_n_0 ),
        .O(\out_r[6]_i_8_n_0 ));
  (* HLUTNM = "lutpair59" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \out_r[6]_i_9 
       (.I0(\sr_reg[53]_4 [12]),
        .I1(m_axis_tdata[12]),
        .I2(mwi[6]),
        .I3(\out_r[6]_i_5_n_0 ),
        .O(\out_r[6]_i_9_n_0 ));
  FDRE \out_r_reg[0] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[6]),
        .Q(mwi[0]),
        .R(p_0_in));
  FDRE \out_r_reg[10] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[16]),
        .Q(mwi[10]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[10]_i_1 
       (.CI(\out_r_reg[6]_i_1_n_0 ),
        .CO({\out_r_reg[10]_i_1_n_0 ,\out_r_reg[10]_i_1_n_1 ,\out_r_reg[10]_i_1_n_2 ,\out_r_reg[10]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\out_r[10]_i_2_n_0 ,\out_r[10]_i_3_n_0 ,\out_r[10]_i_4_n_0 ,\out_r[10]_i_5_n_0 }),
        .O(sum_new[19:16]),
        .S({\out_r[10]_i_6_n_0 ,\out_r[10]_i_7_n_0 ,\out_r[10]_i_8_n_0 ,\out_r[10]_i_9_n_0 }));
  FDRE \out_r_reg[11] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[17]),
        .Q(mwi[11]),
        .R(p_0_in));
  FDRE \out_r_reg[12] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[18]),
        .Q(mwi[12]),
        .R(p_0_in));
  FDRE \out_r_reg[13] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[19]),
        .Q(mwi[13]),
        .R(p_0_in));
  FDRE \out_r_reg[14] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[20]),
        .Q(mwi[14]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[14]_i_1 
       (.CI(\out_r_reg[10]_i_1_n_0 ),
        .CO({\out_r_reg[14]_i_1_n_0 ,\out_r_reg[14]_i_1_n_1 ,\out_r_reg[14]_i_1_n_2 ,\out_r_reg[14]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\out_r[14]_i_2_n_0 ,\out_r[14]_i_3_n_0 ,\out_r[14]_i_4_n_0 ,\out_r[14]_i_5_n_0 }),
        .O(sum_new[23:20]),
        .S({\out_r[14]_i_6_n_0 ,\out_r[14]_i_7_n_0 ,\out_r[14]_i_8_n_0 ,\out_r[14]_i_9_n_0 }));
  FDRE \out_r_reg[15] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[21]),
        .Q(mwi[15]),
        .R(p_0_in));
  FDRE \out_r_reg[16] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[22]),
        .Q(mwi[16]),
        .R(p_0_in));
  FDRE \out_r_reg[17] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[23]),
        .Q(mwi[17]),
        .R(p_0_in));
  FDRE \out_r_reg[18] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[24]),
        .Q(mwi[18]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[18]_i_1 
       (.CI(\out_r_reg[14]_i_1_n_0 ),
        .CO({\out_r_reg[18]_i_1_n_0 ,\out_r_reg[18]_i_1_n_1 ,\out_r_reg[18]_i_1_n_2 ,\out_r_reg[18]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\out_r[18]_i_2_n_0 ,\out_r[18]_i_3_n_0 ,\out_r[18]_i_4_n_0 ,\out_r[18]_i_5_n_0 }),
        .O(sum_new[27:24]),
        .S({\out_r[18]_i_6_n_0 ,\out_r[18]_i_7_n_0 ,\out_r[18]_i_8_n_0 ,\out_r[18]_i_9_n_0 }));
  FDRE \out_r_reg[19] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[25]),
        .Q(mwi[19]),
        .R(p_0_in));
  FDRE \out_r_reg[1] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[7]),
        .Q(mwi[1]),
        .R(p_0_in));
  FDRE \out_r_reg[20] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[26]),
        .Q(mwi[20]),
        .R(p_0_in));
  FDRE \out_r_reg[21] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[27]),
        .Q(mwi[21]),
        .R(p_0_in));
  FDRE \out_r_reg[22] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[28]),
        .Q(mwi[22]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[22]_i_1 
       (.CI(\out_r_reg[18]_i_1_n_0 ),
        .CO({\out_r_reg[22]_i_1_n_0 ,\out_r_reg[22]_i_1_n_1 ,\out_r_reg[22]_i_1_n_2 ,\out_r_reg[22]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\out_r[22]_i_2_n_0 ,\out_r[22]_i_3_n_0 ,\out_r[22]_i_4_n_0 ,\out_r[22]_i_5_n_0 }),
        .O(sum_new[31:28]),
        .S({\out_r[22]_i_6_n_0 ,\out_r[22]_i_7_n_0 ,\out_r[22]_i_8_n_0 ,\out_r[22]_i_9_n_0 }));
  FDRE \out_r_reg[23] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[29]),
        .Q(mwi[23]),
        .R(p_0_in));
  FDRE \out_r_reg[24] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[30]),
        .Q(mwi[24]),
        .R(p_0_in));
  FDRE \out_r_reg[25] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[31]),
        .Q(mwi[25]),
        .R(p_0_in));
  FDRE \out_r_reg[26] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[32]),
        .Q(mwi[26]),
        .R(p_0_in));
  FDRE \out_r_reg[27] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[33]),
        .Q(mwi[27]),
        .R(p_0_in));
  FDRE \out_r_reg[28] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[34]),
        .Q(mwi[28]),
        .R(p_0_in));
  FDRE \out_r_reg[29] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[35]),
        .Q(mwi[29]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[29]_i_1 
       (.CI(\out_r_reg[22]_i_1_n_0 ),
        .CO({\NLW_out_r_reg[29]_i_1_CO_UNCONNECTED [3],\out_r_reg[29]_i_1_n_1 ,\out_r_reg[29]_i_1_n_2 ,\out_r_reg[29]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,mwi[27:26],\out_r[29]_i_2_n_0 }),
        .O(sum_new[35:32]),
        .S({\out_r[29]_i_3_n_0 ,\out_r[29]_i_4_n_0 ,\out_r[29]_i_5_n_0 ,\out_r[29]_i_6_n_0 }));
  FDRE \out_r_reg[2] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[8]),
        .Q(mwi[2]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[2]_i_1 
       (.CI(\sum_reg[5]_i_2_n_0 ),
        .CO({\out_r_reg[2]_i_1_n_0 ,\out_r_reg[2]_i_1_n_1 ,\out_r_reg[2]_i_1_n_2 ,\out_r_reg[2]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\out_r[2]_i_2_n_0 ,\out_r[2]_i_3_n_0 ,\out_r[2]_i_4_n_0 ,\out_r[2]_i_5_n_0 }),
        .O(sum_new[11:8]),
        .S({\out_r[2]_i_6_n_0 ,\out_r[2]_i_7_n_0 ,\out_r[2]_i_8_n_0 ,\out_r[2]_i_9_n_0 }));
  FDRE \out_r_reg[3] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[9]),
        .Q(mwi[3]),
        .R(p_0_in));
  FDRE \out_r_reg[4] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[10]),
        .Q(mwi[4]),
        .R(p_0_in));
  FDRE \out_r_reg[5] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[11]),
        .Q(mwi[5]),
        .R(p_0_in));
  FDRE \out_r_reg[6] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[12]),
        .Q(mwi[6]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \out_r_reg[6]_i_1 
       (.CI(\out_r_reg[2]_i_1_n_0 ),
        .CO({\out_r_reg[6]_i_1_n_0 ,\out_r_reg[6]_i_1_n_1 ,\out_r_reg[6]_i_1_n_2 ,\out_r_reg[6]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\out_r[6]_i_2_n_0 ,\out_r[6]_i_3_n_0 ,\out_r[6]_i_4_n_0 ,\out_r[6]_i_5_n_0 }),
        .O(sum_new[15:12]),
        .S({\out_r[6]_i_6_n_0 ,\out_r[6]_i_7_n_0 ,\out_r[6]_i_8_n_0 ,\out_r[6]_i_9_n_0 }));
  FDRE \out_r_reg[7] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[13]),
        .Q(mwi[7]),
        .R(p_0_in));
  FDRE \out_r_reg[8] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[14]),
        .Q(mwi[8]),
        .R(p_0_in));
  FDRE \out_r_reg[9] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[15]),
        .Q(mwi[9]),
        .R(p_0_in));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[0]),
        .Q(\NLW_sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[10]),
        .Q(\NLW_sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[11]),
        .Q(\NLW_sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[12]),
        .Q(\NLW_sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[13]),
        .Q(\NLW_sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[14]),
        .Q(\NLW_sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[15]),
        .Q(\NLW_sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[16]),
        .Q(\NLW_sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[17]),
        .Q(\NLW_sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[18]),
        .Q(\NLW_sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[19]),
        .Q(\NLW_sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[1]),
        .Q(\NLW_sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[20]),
        .Q(\NLW_sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[21]),
        .Q(\NLW_sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[22]),
        .Q(\NLW_sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[23]),
        .Q(\NLW_sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[24]),
        .Q(\NLW_sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[25]),
        .Q(\NLW_sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[26]),
        .Q(\NLW_sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[27]),
        .Q(\NLW_sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[28]),
        .Q(\NLW_sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[29]),
        .Q(\NLW_sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[2]),
        .Q(\NLW_sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[30]),
        .Q(\NLW_sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[31]),
        .Q(\NLW_sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[3]),
        .Q(\NLW_sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[4]),
        .Q(\NLW_sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[5]),
        .Q(\NLW_sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[6]),
        .Q(\NLW_sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[7]),
        .Q(\NLW_sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[8]),
        .Q(\NLW_sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[31] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104 " *) 
  SRLC32E \sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(m_axis_tdata[9]),
        .Q(\NLW_sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104_Q_UNCONNECTED ),
        .Q31(\sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][0]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][10]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][11]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][12]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][13]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][14]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][15]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][16]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][17]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][18]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][19]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][1]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][20]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][21]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][22]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][23]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][24]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][25]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][26]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][27]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][28]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][29]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][2]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][30]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][31]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][3]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][4]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][5]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][6]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][7]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][8]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_mwi/sr_reg[51] " *) 
  (* srl_name = "\\inst/u_mwi/sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124 " *) 
  SRLC32E \sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124 
       (.A({1'b1,1'b0,1'b0,1'b1,1'b1}),
        .CE(sr),
        .CLK(aclk),
        .D(\sr_reg[31][9]_srl32___inst_u_mwi_sr_reg_r_104_n_1 ),
        .Q(\sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q31(\NLW_sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124_Q31_UNCONNECTED ));
  FDRE \sr_reg[52][0]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][0]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][0]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][10]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][10]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][10]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][11]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][11]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][11]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][12]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][12]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][12]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][13]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][13]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][13]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][14]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][14]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][14]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][15]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][15]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][15]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][16]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][16]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][16]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][17]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][17]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][17]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][18]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][18]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][18]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][19]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][19]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][19]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][1]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][1]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][1]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][20]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][20]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][20]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][21]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][21]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][21]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][22]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][22]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][22]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][23]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][23]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][23]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][24]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][24]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][24]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][25]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][25]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][25]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][26]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][26]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][26]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][27]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][27]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][27]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][28]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][28]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][28]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][29]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][29]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][29]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][2]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][2]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][2]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][30]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][30]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][30]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][31]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][31]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][31]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][3]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][3]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][3]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][4]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][4]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][4]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][5]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][5]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][5]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][6]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][6]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][6]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][7]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][7]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][7]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][8]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][8]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][8]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[52][9]_inst_u_mwi_sr_reg_r_125 
       (.C(aclk),
        .CE(sr),
        .D(\sr_reg[51][9]_srl20___inst_u_mwi_sr_reg_r_124_n_0 ),
        .Q(\sr_reg[52][9]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .R(1'b0));
  FDRE \sr_reg[53][0] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__30_n_0),
        .Q(\sr_reg[53][0]_0 ),
        .R(p_0_in));
  FDRE \sr_reg[53][10] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__20_n_0),
        .Q(\sr_reg[53]_4 [10]),
        .R(p_0_in));
  FDRE \sr_reg[53][11] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__19_n_0),
        .Q(\sr_reg[53]_4 [11]),
        .R(p_0_in));
  FDRE \sr_reg[53][12] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__18_n_0),
        .Q(\sr_reg[53]_4 [12]),
        .R(p_0_in));
  FDRE \sr_reg[53][13] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__17_n_0),
        .Q(\sr_reg[53]_4 [13]),
        .R(p_0_in));
  FDRE \sr_reg[53][14] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__16_n_0),
        .Q(\sr_reg[53]_4 [14]),
        .R(p_0_in));
  FDRE \sr_reg[53][15] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__15_n_0),
        .Q(\sr_reg[53]_4 [15]),
        .R(p_0_in));
  FDRE \sr_reg[53][16] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__14_n_0),
        .Q(\sr_reg[53]_4 [16]),
        .R(p_0_in));
  FDRE \sr_reg[53][17] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__13_n_0),
        .Q(\sr_reg[53]_4 [17]),
        .R(p_0_in));
  FDRE \sr_reg[53][18] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__12_n_0),
        .Q(\sr_reg[53]_4 [18]),
        .R(p_0_in));
  FDRE \sr_reg[53][19] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__11_n_0),
        .Q(\sr_reg[53]_4 [19]),
        .R(p_0_in));
  FDRE \sr_reg[53][1] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__29_n_0),
        .Q(\sr_reg[53]_4 [1]),
        .R(p_0_in));
  FDRE \sr_reg[53][20] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__10_n_0),
        .Q(\sr_reg[53]_4 [20]),
        .R(p_0_in));
  FDRE \sr_reg[53][21] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__9_n_0),
        .Q(\sr_reg[53]_4 [21]),
        .R(p_0_in));
  FDRE \sr_reg[53][22] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__8_n_0),
        .Q(\sr_reg[53]_4 [22]),
        .R(p_0_in));
  FDRE \sr_reg[53][23] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__7_n_0),
        .Q(\sr_reg[53]_4 [23]),
        .R(p_0_in));
  FDRE \sr_reg[53][24] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__6_n_0),
        .Q(\sr_reg[53]_4 [24]),
        .R(p_0_in));
  FDRE \sr_reg[53][25] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__5_n_0),
        .Q(\sr_reg[53]_4 [25]),
        .R(p_0_in));
  FDRE \sr_reg[53][26] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__4_n_0),
        .Q(\sr_reg[53]_4 [26]),
        .R(p_0_in));
  FDRE \sr_reg[53][27] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__3_n_0),
        .Q(\sr_reg[53]_4 [27]),
        .R(p_0_in));
  FDRE \sr_reg[53][28] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__2_n_0),
        .Q(\sr_reg[53]_4 [28]),
        .R(p_0_in));
  FDRE \sr_reg[53][29] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__1_n_0),
        .Q(\sr_reg[53]_4 [29]),
        .R(p_0_in));
  FDRE \sr_reg[53][2] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__28_n_0),
        .Q(\sr_reg[53]_4 [2]),
        .R(p_0_in));
  FDRE \sr_reg[53][30] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__0_n_0),
        .Q(\sr_reg[53]_4 [30]),
        .R(p_0_in));
  FDRE \sr_reg[53][31] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate_n_0),
        .Q(\sr_reg[53]_4 [31]),
        .R(p_0_in));
  FDRE \sr_reg[53][3] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__27_n_0),
        .Q(\sr_reg[53]_4 [3]),
        .R(p_0_in));
  FDRE \sr_reg[53][4] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__26_n_0),
        .Q(\sr_reg[53]_4 [4]),
        .R(p_0_in));
  FDRE \sr_reg[53][5] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__25_n_0),
        .Q(\sr_reg[53]_4 [5]),
        .R(p_0_in));
  FDRE \sr_reg[53][6] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__24_n_0),
        .Q(\sr_reg[53]_4 [6]),
        .R(p_0_in));
  FDRE \sr_reg[53][7] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__23_n_0),
        .Q(\sr_reg[53]_4 [7]),
        .R(p_0_in));
  FDRE \sr_reg[53][8] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__22_n_0),
        .Q(\sr_reg[53]_4 [8]),
        .R(p_0_in));
  FDRE \sr_reg[53][9] 
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_gate__21_n_0),
        .Q(\sr_reg[53]_4 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate
       (.I0(\sr_reg[52][31]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__0
       (.I0(\sr_reg[52][30]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__1
       (.I0(\sr_reg[52][29]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__10
       (.I0(\sr_reg[52][20]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__11
       (.I0(\sr_reg[52][19]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__12
       (.I0(\sr_reg[52][18]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__13
       (.I0(\sr_reg[52][17]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__14
       (.I0(\sr_reg[52][16]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__15
       (.I0(\sr_reg[52][15]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__16
       (.I0(\sr_reg[52][14]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair186" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__17
       (.I0(\sr_reg[52][13]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair186" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__18
       (.I0(\sr_reg[52][12]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair187" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__19
       (.I0(\sr_reg[52][11]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__2
       (.I0(\sr_reg[52][28]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair187" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__20
       (.I0(\sr_reg[52][10]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__20_n_0));
  (* SOFT_HLUTNM = "soft_lutpair188" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__21
       (.I0(\sr_reg[52][9]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__21_n_0));
  (* SOFT_HLUTNM = "soft_lutpair188" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__22
       (.I0(\sr_reg[52][8]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__22_n_0));
  (* SOFT_HLUTNM = "soft_lutpair189" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__23
       (.I0(\sr_reg[52][7]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__23_n_0));
  (* SOFT_HLUTNM = "soft_lutpair189" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__24
       (.I0(\sr_reg[52][6]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__24_n_0));
  (* SOFT_HLUTNM = "soft_lutpair190" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__25
       (.I0(\sr_reg[52][5]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__25_n_0));
  (* SOFT_HLUTNM = "soft_lutpair190" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__26
       (.I0(\sr_reg[52][4]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__26_n_0));
  (* SOFT_HLUTNM = "soft_lutpair191" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__27
       (.I0(\sr_reg[52][3]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__27_n_0));
  (* SOFT_HLUTNM = "soft_lutpair191" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__28
       (.I0(\sr_reg[52][2]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__28_n_0));
  (* SOFT_HLUTNM = "soft_lutpair192" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__29
       (.I0(\sr_reg[52][1]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__29_n_0));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__3
       (.I0(\sr_reg[52][27]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair192" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__30
       (.I0(\sr_reg[52][0]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__30_n_0));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__4
       (.I0(\sr_reg[52][26]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__5
       (.I0(\sr_reg[52][25]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__6
       (.I0(\sr_reg[52][24]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__7
       (.I0(\sr_reg[52][23]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__8
       (.I0(\sr_reg[52][22]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sr_reg_gate__9
       (.I0(\sr_reg[52][21]_inst_u_mwi_sr_reg_r_125_n_0 ),
        .I1(sr_reg_r_125_n_0),
        .O(sr_reg_gate__9_n_0));
  FDRE sr_reg_r
       (.C(aclk),
        .CE(sr),
        .D(1'b1),
        .Q(sr_reg_r_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_100
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_99_n_0),
        .Q(sr_reg_r_100_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_101
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_100_n_0),
        .Q(sr_reg_r_101_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_102
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_101_n_0),
        .Q(sr_reg_r_102_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_103
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_102_n_0),
        .Q(sr_reg_r_103_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_104
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_103_n_0),
        .Q(sr_reg_r_104_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_105
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_104_n_0),
        .Q(sr_reg_r_105_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_106
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_105_n_0),
        .Q(sr_reg_r_106_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_107
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_106_n_0),
        .Q(sr_reg_r_107_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_108
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_107_n_0),
        .Q(sr_reg_r_108_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_109
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_108_n_0),
        .Q(sr_reg_r_109_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_110
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_109_n_0),
        .Q(sr_reg_r_110_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_111
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_110_n_0),
        .Q(sr_reg_r_111_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_112
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_111_n_0),
        .Q(sr_reg_r_112_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_113
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_112_n_0),
        .Q(sr_reg_r_113_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_114
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_113_n_0),
        .Q(sr_reg_r_114_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_115
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_114_n_0),
        .Q(sr_reg_r_115_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_116
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_115_n_0),
        .Q(sr_reg_r_116_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_117
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_116_n_0),
        .Q(sr_reg_r_117_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_118
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_117_n_0),
        .Q(sr_reg_r_118_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_119
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_118_n_0),
        .Q(sr_reg_r_119_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_120
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_119_n_0),
        .Q(sr_reg_r_120_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_121
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_120_n_0),
        .Q(sr_reg_r_121_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_122
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_121_n_0),
        .Q(sr_reg_r_122_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_123
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_122_n_0),
        .Q(sr_reg_r_123_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_124
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_123_n_0),
        .Q(sr_reg_r_124_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_125
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_124_n_0),
        .Q(sr_reg_r_125_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_74
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_n_0),
        .Q(sr_reg_r_74_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_75
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_74_n_0),
        .Q(sr_reg_r_75_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_76
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_75_n_0),
        .Q(sr_reg_r_76_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_77
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_76_n_0),
        .Q(sr_reg_r_77_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_78
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_77_n_0),
        .Q(sr_reg_r_78_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_79
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_78_n_0),
        .Q(sr_reg_r_79_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_80
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_79_n_0),
        .Q(sr_reg_r_80_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_81
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_80_n_0),
        .Q(sr_reg_r_81_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_82
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_81_n_0),
        .Q(sr_reg_r_82_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_83
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_82_n_0),
        .Q(sr_reg_r_83_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_84
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_83_n_0),
        .Q(sr_reg_r_84_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_85
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_84_n_0),
        .Q(sr_reg_r_85_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_86
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_85_n_0),
        .Q(sr_reg_r_86_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_87
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_86_n_0),
        .Q(sr_reg_r_87_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_88
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_87_n_0),
        .Q(sr_reg_r_88_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_89
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_88_n_0),
        .Q(sr_reg_r_89_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_90
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_89_n_0),
        .Q(sr_reg_r_90_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_91
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_90_n_0),
        .Q(sr_reg_r_91_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_92
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_91_n_0),
        .Q(sr_reg_r_92_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_93
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_92_n_0),
        .Q(sr_reg_r_93_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_94
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_93_n_0),
        .Q(sr_reg_r_94_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_95
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_94_n_0),
        .Q(sr_reg_r_95_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_96
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_95_n_0),
        .Q(sr_reg_r_96_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_97
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_96_n_0),
        .Q(sr_reg_r_97_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_98
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_97_n_0),
        .Q(sr_reg_r_98_n_0),
        .R(p_0_in));
  FDRE sr_reg_r_99
       (.C(aclk),
        .CE(sr),
        .D(sr_reg_r_98_n_0),
        .Q(sr_reg_r_99_n_0),
        .R(p_0_in));
  (* HLUTNM = "lutpair49" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum[3]_i_2 
       (.I0(\sr_reg[53]_4 [2]),
        .I1(m_axis_tdata[2]),
        .I2(sum[2]),
        .O(\sum[3]_i_2_n_0 ));
  (* HLUTNM = "lutpair48" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum[3]_i_3 
       (.I0(\sr_reg[53]_4 [1]),
        .I1(m_axis_tdata[1]),
        .I2(sum[1]),
        .O(\sum[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair50" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[3]_i_5 
       (.I0(\sr_reg[53]_4 [3]),
        .I1(m_axis_tdata[3]),
        .I2(sum[3]),
        .I3(\sum[3]_i_2_n_0 ),
        .O(\sum[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair49" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[3]_i_6 
       (.I0(\sr_reg[53]_4 [2]),
        .I1(m_axis_tdata[2]),
        .I2(sum[2]),
        .I3(\sum[3]_i_3_n_0 ),
        .O(\sum[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair48" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[3]_i_7 
       (.I0(\sr_reg[53]_4 [1]),
        .I1(m_axis_tdata[1]),
        .I2(sum[1]),
        .I3(DI),
        .O(\sum[3]_i_7_n_0 ));
  (* HLUTNM = "lutpair81" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \sum[3]_i_8 
       (.I0(m_axis_tdata[0]),
        .I1(\sr_reg[53][0]_0 ),
        .I2(sum[0]),
        .O(\sum[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair51" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[5]_i_10 
       (.I0(\sr_reg[53]_4 [4]),
        .I1(m_axis_tdata[4]),
        .I2(sum[4]),
        .I3(\sum[5]_i_6_n_0 ),
        .O(\sum[5]_i_10_n_0 ));
  (* HLUTNM = "lutpair53" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum[5]_i_3 
       (.I0(\sr_reg[53]_4 [6]),
        .I1(m_axis_tdata[6]),
        .I2(mwi[0]),
        .O(\sum[5]_i_3_n_0 ));
  (* HLUTNM = "lutpair52" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum[5]_i_4 
       (.I0(\sr_reg[53]_4 [5]),
        .I1(m_axis_tdata[5]),
        .I2(sum[5]),
        .O(\sum[5]_i_4_n_0 ));
  (* HLUTNM = "lutpair51" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum[5]_i_5 
       (.I0(\sr_reg[53]_4 [4]),
        .I1(m_axis_tdata[4]),
        .I2(sum[4]),
        .O(\sum[5]_i_5_n_0 ));
  (* HLUTNM = "lutpair50" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    \sum[5]_i_6 
       (.I0(\sr_reg[53]_4 [3]),
        .I1(m_axis_tdata[3]),
        .I2(sum[3]),
        .O(\sum[5]_i_6_n_0 ));
  (* HLUTNM = "lutpair54" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[5]_i_7 
       (.I0(\sr_reg[53]_4 [7]),
        .I1(m_axis_tdata[7]),
        .I2(mwi[1]),
        .I3(\sum[5]_i_3_n_0 ),
        .O(\sum[5]_i_7_n_0 ));
  (* HLUTNM = "lutpair53" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[5]_i_8 
       (.I0(\sr_reg[53]_4 [6]),
        .I1(m_axis_tdata[6]),
        .I2(mwi[0]),
        .I3(\sum[5]_i_4_n_0 ),
        .O(\sum[5]_i_8_n_0 ));
  (* HLUTNM = "lutpair52" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    \sum[5]_i_9 
       (.I0(\sr_reg[53]_4 [5]),
        .I1(m_axis_tdata[5]),
        .I2(sum[5]),
        .I3(\sum[5]_i_5_n_0 ),
        .O(\sum[5]_i_9_n_0 ));
  FDRE \sum_reg[0] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[0]),
        .Q(sum[0]),
        .R(p_0_in));
  FDRE \sum_reg[1] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[1]),
        .Q(sum[1]),
        .R(p_0_in));
  FDRE \sum_reg[2] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[2]),
        .Q(sum[2]),
        .R(p_0_in));
  FDRE \sum_reg[3] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[3]),
        .Q(sum[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\sum_reg[3]_i_1_n_0 ,\sum_reg[3]_i_1_n_1 ,\sum_reg[3]_i_1_n_2 ,\sum_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum[3]_i_2_n_0 ,\sum[3]_i_3_n_0 ,DI,sum[0]}),
        .O(sum_new[3:0]),
        .S({\sum[3]_i_5_n_0 ,\sum[3]_i_6_n_0 ,\sum[3]_i_7_n_0 ,\sum[3]_i_8_n_0 }));
  FDRE \sum_reg[4] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[4]),
        .Q(sum[4]),
        .R(p_0_in));
  FDRE \sum_reg[5] 
       (.C(aclk),
        .CE(sr),
        .D(sum_new[5]),
        .Q(sum[5]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[5]_i_2 
       (.CI(\sum_reg[3]_i_1_n_0 ),
        .CO({\sum_reg[5]_i_2_n_0 ,\sum_reg[5]_i_2_n_1 ,\sum_reg[5]_i_2_n_2 ,\sum_reg[5]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum[5]_i_3_n_0 ,\sum[5]_i_4_n_0 ,\sum[5]_i_5_n_0 ,\sum[5]_i_6_n_0 }),
        .O(sum_new[7:4]),
        .S({\sum[5]_i_7_n_0 ,\sum[5]_i_8_n_0 ,\sum[5]_i_9_n_0 ,\sum[5]_i_10_n_0 }));
  FDRE v1_reg
       (.C(aclk),
        .CE(1'b1),
        .D(v1_reg_0),
        .Q(mwi_v),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'h4F)) 
    \width_run[0]_i_1 
       (.I0(\width_run_reg[0]_i_4_n_0 ),
        .I1(\width_run_reg[0] ),
        .I2(aresetn),
        .O(aresetn_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_10 
       (.I0(mwi[25]),
        .I1(\width_run_reg[0]_i_4_0 [25]),
        .I2(mwi[24]),
        .I3(\width_run_reg[0]_i_4_0 [24]),
        .O(\width_run[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_18 
       (.I0(mwi[23]),
        .I1(\width_run_reg[0]_i_4_0 [23]),
        .I2(mwi[22]),
        .I3(\width_run_reg[0]_i_4_0 [22]),
        .O(\width_run[0]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_19 
       (.I0(mwi[21]),
        .I1(\width_run_reg[0]_i_4_0 [21]),
        .I2(mwi[20]),
        .I3(\width_run_reg[0]_i_4_0 [20]),
        .O(\width_run[0]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_20 
       (.I0(mwi[19]),
        .I1(\width_run_reg[0]_i_4_0 [19]),
        .I2(mwi[18]),
        .I3(\width_run_reg[0]_i_4_0 [18]),
        .O(\width_run[0]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_21 
       (.I0(mwi[17]),
        .I1(\width_run_reg[0]_i_4_0 [17]),
        .I2(mwi[16]),
        .I3(\width_run_reg[0]_i_4_0 [16]),
        .O(\width_run[0]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_28 
       (.I0(mwi[15]),
        .I1(\width_run_reg[0]_i_4_0 [15]),
        .I2(mwi[14]),
        .I3(\width_run_reg[0]_i_4_0 [14]),
        .O(\width_run[0]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_29 
       (.I0(mwi[13]),
        .I1(\width_run_reg[0]_i_4_0 [13]),
        .I2(mwi[12]),
        .I3(\width_run_reg[0]_i_4_0 [12]),
        .O(\width_run[0]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_30 
       (.I0(mwi[11]),
        .I1(\width_run_reg[0]_i_4_0 [11]),
        .I2(mwi[10]),
        .I3(\width_run_reg[0]_i_4_0 [10]),
        .O(\width_run[0]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_31 
       (.I0(mwi[9]),
        .I1(\width_run_reg[0]_i_4_0 [9]),
        .I2(mwi[8]),
        .I3(\width_run_reg[0]_i_4_0 [8]),
        .O(\width_run[0]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_36 
       (.I0(mwi[7]),
        .I1(\width_run_reg[0]_i_4_0 [7]),
        .I2(mwi[6]),
        .I3(\width_run_reg[0]_i_4_0 [6]),
        .O(\width_run[0]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_37 
       (.I0(mwi[5]),
        .I1(\width_run_reg[0]_i_4_0 [5]),
        .I2(mwi[4]),
        .I3(\width_run_reg[0]_i_4_0 [4]),
        .O(\width_run[0]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_38 
       (.I0(mwi[3]),
        .I1(\width_run_reg[0]_i_4_0 [3]),
        .I2(mwi[2]),
        .I3(\width_run_reg[0]_i_4_0 [2]),
        .O(\width_run[0]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_39 
       (.I0(mwi[1]),
        .I1(\width_run_reg[0]_i_4_0 [1]),
        .I2(mwi[0]),
        .I3(\width_run_reg[0]_i_4_0 [0]),
        .O(\width_run[0]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_8 
       (.I0(mwi[29]),
        .I1(\width_run_reg[0]_i_4_0 [29]),
        .I2(mwi[28]),
        .I3(\width_run_reg[0]_i_4_0 [28]),
        .O(\width_run[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \width_run[0]_i_9 
       (.I0(mwi[27]),
        .I1(\width_run_reg[0]_i_4_0 [27]),
        .I2(mwi[26]),
        .I3(\width_run_reg[0]_i_4_0 [26]),
        .O(\width_run[0]_i_9_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[0]_i_17 
       (.CI(\width_run_reg[0]_i_27_n_0 ),
        .CO({\width_run_reg[0]_i_17_n_0 ,\width_run_reg[0]_i_17_n_1 ,\width_run_reg[0]_i_17_n_2 ,\width_run_reg[0]_i_17_n_3 }),
        .CYINIT(1'b0),
        .DI({\width_run[0]_i_28_n_0 ,\width_run[0]_i_29_n_0 ,\width_run[0]_i_30_n_0 ,\width_run[0]_i_31_n_0 }),
        .O(\NLW_width_run_reg[0]_i_17_O_UNCONNECTED [3:0]),
        .S(\width_run_reg[0]_i_7_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[0]_i_27 
       (.CI(1'b0),
        .CO({\width_run_reg[0]_i_27_n_0 ,\width_run_reg[0]_i_27_n_1 ,\width_run_reg[0]_i_27_n_2 ,\width_run_reg[0]_i_27_n_3 }),
        .CYINIT(1'b0),
        .DI({\width_run[0]_i_36_n_0 ,\width_run[0]_i_37_n_0 ,\width_run[0]_i_38_n_0 ,\width_run[0]_i_39_n_0 }),
        .O(\NLW_width_run_reg[0]_i_27_O_UNCONNECTED [3:0]),
        .S(\width_run_reg[0]_i_17_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[0]_i_4 
       (.CI(\width_run_reg[0]_i_7_n_0 ),
        .CO({\width_run_reg[0]_i_4_n_0 ,\width_run_reg[0]_i_4_n_1 ,\width_run_reg[0]_i_4_n_2 ,\width_run_reg[0]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\width_run[0]_i_8_n_0 ,\width_run[0]_i_9_n_0 ,\width_run[0]_i_10_n_0 }),
        .O(\NLW_width_run_reg[0]_i_4_O_UNCONNECTED [3:0]),
        .S(\width_run_reg[0]_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[0]_i_7 
       (.CI(\width_run_reg[0]_i_17_n_0 ),
        .CO({\width_run_reg[0]_i_7_n_0 ,\width_run_reg[0]_i_7_n_1 ,\width_run_reg[0]_i_7_n_2 ,\width_run_reg[0]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({\width_run[0]_i_18_n_0 ,\width_run[0]_i_19_n_0 ,\width_run[0]_i_20_n_0 ,\width_run[0]_i_21_n_0 }),
        .O(\NLW_width_run_reg[0]_i_7_O_UNCONNECTED [3:0]),
        .S(\width_run_reg[0]_i_4_1 ));
endmodule

(* ORIG_REF_NAME = "ecg_peak_detector" *) 
module ecg_system_ecg_pt_chain_1_0_ecg_peak_detector
   (det_v,
    peak,
    det_l,
    Q,
    D,
    \FSM_onehot_state_reg[2]_0 ,
    S,
    \learn_max_reg[29]_0 ,
    \learn_max_reg[15]_0 ,
    \learn_max_reg[23]_0 ,
    \learn_max_reg[29]_1 ,
    \npki_reg[30]_0 ,
    \out_r_reg[7] ,
    \out_r_reg[15] ,
    \out_r_reg[23] ,
    \npki_reg[30]_1 ,
    m_axis_tvalid_reg_0,
    \m_axis_qrs_width_reg[5]_0 ,
    \prev1_reg[19]_0 ,
    \width_run_reg[0]_0 ,
    aclk,
    p_0_in,
    m_axis_tvalid_reg_1,
    m_axis_tlast_reg_0,
    \learn_max_reg[29]_2 ,
    m_axis_tready,
    \elapsed_reg[1]_0 ,
    mwi_v,
    \prev1_reg[29]_0 ,
    aresetn,
    \m_axis_tdata_reg[19] ,
    mwi,
    CO,
    \npki_reg[31]_i_34_0 ,
    \npki_reg[31]_i_13_0 ,
    \npki_reg[31]_i_4_0 ,
    \npki_reg[0]_0 ,
    \pending_class_reg[0] ,
    \learn_max_reg[29]_3 ,
    sel);
  output det_v;
  output peak;
  output det_l;
  output [29:0]Q;
  output [19:0]D;
  output \FSM_onehot_state_reg[2]_0 ;
  output [3:0]S;
  output [29:0]\learn_max_reg[29]_0 ;
  output [3:0]\learn_max_reg[15]_0 ;
  output [3:0]\learn_max_reg[23]_0 ;
  output [2:0]\learn_max_reg[29]_1 ;
  output [29:0]\npki_reg[30]_0 ;
  output [3:0]\out_r_reg[7] ;
  output [3:0]\out_r_reg[15] ;
  output [3:0]\out_r_reg[23] ;
  output [3:0]\npki_reg[30]_1 ;
  output m_axis_tvalid_reg_0;
  output \m_axis_qrs_width_reg[5]_0 ;
  output [19:0]\prev1_reg[19]_0 ;
  input \width_run_reg[0]_0 ;
  input aclk;
  input p_0_in;
  input m_axis_tvalid_reg_1;
  input m_axis_tlast_reg_0;
  input \learn_max_reg[29]_2 ;
  input m_axis_tready;
  input \elapsed_reg[1]_0 ;
  input mwi_v;
  input \prev1_reg[29]_0 ;
  input aresetn;
  input [19:0]\m_axis_tdata_reg[19] ;
  input [29:0]mwi;
  input [0:0]CO;
  input [3:0]\npki_reg[31]_i_34_0 ;
  input [3:0]\npki_reg[31]_i_13_0 ;
  input [3:0]\npki_reg[31]_i_4_0 ;
  input [2:0]\npki_reg[0]_0 ;
  input [0:0]\pending_class_reg[0] ;
  input [29:0]\learn_max_reg[29]_3 ;
  input sel;

  wire [0:0]CO;
  wire [19:0]D;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[0]_i_2_n_0 ;
  wire \FSM_onehot_state[0]_i_3_n_0 ;
  wire \FSM_onehot_state[0]_i_4_n_0 ;
  wire \FSM_onehot_state[1]_i_100_n_0 ;
  wire \FSM_onehot_state[1]_i_101_n_0 ;
  wire \FSM_onehot_state[1]_i_102_n_0 ;
  wire \FSM_onehot_state[1]_i_103_n_0 ;
  wire \FSM_onehot_state[1]_i_104_n_0 ;
  wire \FSM_onehot_state[1]_i_105_n_0 ;
  wire \FSM_onehot_state[1]_i_106_n_0 ;
  wire \FSM_onehot_state[1]_i_107_n_0 ;
  wire \FSM_onehot_state[1]_i_108_n_0 ;
  wire \FSM_onehot_state[1]_i_10_n_0 ;
  wire \FSM_onehot_state[1]_i_110_n_0 ;
  wire \FSM_onehot_state[1]_i_111_n_0 ;
  wire \FSM_onehot_state[1]_i_112_n_0 ;
  wire \FSM_onehot_state[1]_i_113_n_0 ;
  wire \FSM_onehot_state[1]_i_114_n_0 ;
  wire \FSM_onehot_state[1]_i_115_n_0 ;
  wire \FSM_onehot_state[1]_i_116_n_0 ;
  wire \FSM_onehot_state[1]_i_117_n_0 ;
  wire \FSM_onehot_state[1]_i_11_n_0 ;
  wire \FSM_onehot_state[1]_i_120_n_0 ;
  wire \FSM_onehot_state[1]_i_121_n_0 ;
  wire \FSM_onehot_state[1]_i_122_n_0 ;
  wire \FSM_onehot_state[1]_i_123_n_0 ;
  wire \FSM_onehot_state[1]_i_124_n_0 ;
  wire \FSM_onehot_state[1]_i_125_n_0 ;
  wire \FSM_onehot_state[1]_i_126_n_0 ;
  wire \FSM_onehot_state[1]_i_127_n_0 ;
  wire \FSM_onehot_state[1]_i_128_n_0 ;
  wire \FSM_onehot_state[1]_i_129_n_0 ;
  wire \FSM_onehot_state[1]_i_12_n_0 ;
  wire \FSM_onehot_state[1]_i_130_n_0 ;
  wire \FSM_onehot_state[1]_i_131_n_0 ;
  wire \FSM_onehot_state[1]_i_132_n_0 ;
  wire \FSM_onehot_state[1]_i_133_n_0 ;
  wire \FSM_onehot_state[1]_i_134_n_0 ;
  wire \FSM_onehot_state[1]_i_135_n_0 ;
  wire \FSM_onehot_state[1]_i_136_n_0 ;
  wire \FSM_onehot_state[1]_i_137_n_0 ;
  wire \FSM_onehot_state[1]_i_138_n_0 ;
  wire \FSM_onehot_state[1]_i_139_n_0 ;
  wire \FSM_onehot_state[1]_i_13_n_0 ;
  wire \FSM_onehot_state[1]_i_140_n_0 ;
  wire \FSM_onehot_state[1]_i_141_n_0 ;
  wire \FSM_onehot_state[1]_i_142_n_0 ;
  wire \FSM_onehot_state[1]_i_143_n_0 ;
  wire \FSM_onehot_state[1]_i_146_n_0 ;
  wire \FSM_onehot_state[1]_i_147_n_0 ;
  wire \FSM_onehot_state[1]_i_148_n_0 ;
  wire \FSM_onehot_state[1]_i_149_n_0 ;
  wire \FSM_onehot_state[1]_i_14_n_0 ;
  wire \FSM_onehot_state[1]_i_150_n_0 ;
  wire \FSM_onehot_state[1]_i_151_n_0 ;
  wire \FSM_onehot_state[1]_i_152_n_0 ;
  wire \FSM_onehot_state[1]_i_153_n_0 ;
  wire \FSM_onehot_state[1]_i_154_n_0 ;
  wire \FSM_onehot_state[1]_i_155_n_0 ;
  wire \FSM_onehot_state[1]_i_156_n_0 ;
  wire \FSM_onehot_state[1]_i_157_n_0 ;
  wire \FSM_onehot_state[1]_i_158_n_0 ;
  wire \FSM_onehot_state[1]_i_159_n_0 ;
  wire \FSM_onehot_state[1]_i_15_n_0 ;
  wire \FSM_onehot_state[1]_i_160_n_0 ;
  wire \FSM_onehot_state[1]_i_161_n_0 ;
  wire \FSM_onehot_state[1]_i_164_n_0 ;
  wire \FSM_onehot_state[1]_i_165_n_0 ;
  wire \FSM_onehot_state[1]_i_166_n_0 ;
  wire \FSM_onehot_state[1]_i_167_n_0 ;
  wire \FSM_onehot_state[1]_i_168_n_0 ;
  wire \FSM_onehot_state[1]_i_169_n_0 ;
  wire \FSM_onehot_state[1]_i_16_n_0 ;
  wire \FSM_onehot_state[1]_i_170_n_0 ;
  wire \FSM_onehot_state[1]_i_171_n_0 ;
  wire \FSM_onehot_state[1]_i_172_n_0 ;
  wire \FSM_onehot_state[1]_i_173_n_0 ;
  wire \FSM_onehot_state[1]_i_174_n_0 ;
  wire \FSM_onehot_state[1]_i_175_n_0 ;
  wire \FSM_onehot_state[1]_i_176_n_0 ;
  wire \FSM_onehot_state[1]_i_177_n_0 ;
  wire \FSM_onehot_state[1]_i_178_n_0 ;
  wire \FSM_onehot_state[1]_i_179_n_0 ;
  wire \FSM_onehot_state[1]_i_17_n_0 ;
  wire \FSM_onehot_state[1]_i_181_n_0 ;
  wire \FSM_onehot_state[1]_i_182_n_0 ;
  wire \FSM_onehot_state[1]_i_183_n_0 ;
  wire \FSM_onehot_state[1]_i_184_n_0 ;
  wire \FSM_onehot_state[1]_i_185_n_0 ;
  wire \FSM_onehot_state[1]_i_186_n_0 ;
  wire \FSM_onehot_state[1]_i_187_n_0 ;
  wire \FSM_onehot_state[1]_i_188_n_0 ;
  wire \FSM_onehot_state[1]_i_189_n_0 ;
  wire \FSM_onehot_state[1]_i_18_n_0 ;
  wire \FSM_onehot_state[1]_i_190_n_0 ;
  wire \FSM_onehot_state[1]_i_191_n_0 ;
  wire \FSM_onehot_state[1]_i_192_n_0 ;
  wire \FSM_onehot_state[1]_i_193_n_0 ;
  wire \FSM_onehot_state[1]_i_194_n_0 ;
  wire \FSM_onehot_state[1]_i_195_n_0 ;
  wire \FSM_onehot_state[1]_i_196_n_0 ;
  wire \FSM_onehot_state[1]_i_197_n_0 ;
  wire \FSM_onehot_state[1]_i_198_n_0 ;
  wire \FSM_onehot_state[1]_i_199_n_0 ;
  wire \FSM_onehot_state[1]_i_19_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_200_n_0 ;
  wire \FSM_onehot_state[1]_i_201_n_0 ;
  wire \FSM_onehot_state[1]_i_202_n_0 ;
  wire \FSM_onehot_state[1]_i_203_n_0 ;
  wire \FSM_onehot_state[1]_i_204_n_0 ;
  wire \FSM_onehot_state[1]_i_205_n_0 ;
  wire \FSM_onehot_state[1]_i_206_n_0 ;
  wire \FSM_onehot_state[1]_i_207_n_0 ;
  wire \FSM_onehot_state[1]_i_208_n_0 ;
  wire \FSM_onehot_state[1]_i_209_n_0 ;
  wire \FSM_onehot_state[1]_i_20_n_0 ;
  wire \FSM_onehot_state[1]_i_23_n_0 ;
  wire \FSM_onehot_state[1]_i_24_n_0 ;
  wire \FSM_onehot_state[1]_i_25_n_0 ;
  wire \FSM_onehot_state[1]_i_26_n_0 ;
  wire \FSM_onehot_state[1]_i_28_n_0 ;
  wire \FSM_onehot_state[1]_i_29_n_0 ;
  wire \FSM_onehot_state[1]_i_30_n_0 ;
  wire \FSM_onehot_state[1]_i_31_n_0 ;
  wire \FSM_onehot_state[1]_i_32_n_0 ;
  wire \FSM_onehot_state[1]_i_33_n_0 ;
  wire \FSM_onehot_state[1]_i_34_n_0 ;
  wire \FSM_onehot_state[1]_i_35_n_0 ;
  wire \FSM_onehot_state[1]_i_36_n_0 ;
  wire \FSM_onehot_state[1]_i_37_n_0 ;
  wire \FSM_onehot_state[1]_i_38_n_0 ;
  wire \FSM_onehot_state[1]_i_3_n_0 ;
  wire \FSM_onehot_state[1]_i_41_n_0 ;
  wire \FSM_onehot_state[1]_i_42_n_0 ;
  wire \FSM_onehot_state[1]_i_43_n_0 ;
  wire \FSM_onehot_state[1]_i_44_n_0 ;
  wire \FSM_onehot_state[1]_i_45_n_0 ;
  wire \FSM_onehot_state[1]_i_46_n_0 ;
  wire \FSM_onehot_state[1]_i_47_n_0 ;
  wire \FSM_onehot_state[1]_i_48_n_0 ;
  wire \FSM_onehot_state[1]_i_49_n_0 ;
  wire \FSM_onehot_state[1]_i_4_n_0 ;
  wire \FSM_onehot_state[1]_i_50_n_0 ;
  wire \FSM_onehot_state[1]_i_51_n_0 ;
  wire \FSM_onehot_state[1]_i_53_n_0 ;
  wire \FSM_onehot_state[1]_i_54_n_0 ;
  wire \FSM_onehot_state[1]_i_55_n_0 ;
  wire \FSM_onehot_state[1]_i_56_n_0 ;
  wire \FSM_onehot_state[1]_i_57_n_0 ;
  wire \FSM_onehot_state[1]_i_58_n_0 ;
  wire \FSM_onehot_state[1]_i_59_n_0 ;
  wire \FSM_onehot_state[1]_i_5_n_0 ;
  wire \FSM_onehot_state[1]_i_60_n_0 ;
  wire \FSM_onehot_state[1]_i_61_n_0 ;
  wire \FSM_onehot_state[1]_i_64_n_0 ;
  wire \FSM_onehot_state[1]_i_65_n_0 ;
  wire \FSM_onehot_state[1]_i_66_n_0 ;
  wire \FSM_onehot_state[1]_i_67_n_0 ;
  wire \FSM_onehot_state[1]_i_68_n_0 ;
  wire \FSM_onehot_state[1]_i_69_n_0 ;
  wire \FSM_onehot_state[1]_i_6_n_0 ;
  wire \FSM_onehot_state[1]_i_70_n_0 ;
  wire \FSM_onehot_state[1]_i_71_n_0 ;
  wire \FSM_onehot_state[1]_i_72_n_0 ;
  wire \FSM_onehot_state[1]_i_73_n_0 ;
  wire \FSM_onehot_state[1]_i_74_n_0 ;
  wire \FSM_onehot_state[1]_i_75_n_0 ;
  wire \FSM_onehot_state[1]_i_76_n_0 ;
  wire \FSM_onehot_state[1]_i_78_n_0 ;
  wire \FSM_onehot_state[1]_i_79_n_0 ;
  wire \FSM_onehot_state[1]_i_7_n_0 ;
  wire \FSM_onehot_state[1]_i_80_n_0 ;
  wire \FSM_onehot_state[1]_i_81_n_0 ;
  wire \FSM_onehot_state[1]_i_82_n_0 ;
  wire \FSM_onehot_state[1]_i_83_n_0 ;
  wire \FSM_onehot_state[1]_i_84_n_0 ;
  wire \FSM_onehot_state[1]_i_85_n_0 ;
  wire \FSM_onehot_state[1]_i_86_n_0 ;
  wire \FSM_onehot_state[1]_i_87_n_0 ;
  wire \FSM_onehot_state[1]_i_88_n_0 ;
  wire \FSM_onehot_state[1]_i_89_n_0 ;
  wire \FSM_onehot_state[1]_i_92_n_0 ;
  wire \FSM_onehot_state[1]_i_93_n_0 ;
  wire \FSM_onehot_state[1]_i_94_n_0 ;
  wire \FSM_onehot_state[1]_i_95_n_0 ;
  wire \FSM_onehot_state[1]_i_96_n_0 ;
  wire \FSM_onehot_state[1]_i_97_n_0 ;
  wire \FSM_onehot_state[1]_i_98_n_0 ;
  wire \FSM_onehot_state[1]_i_99_n_0 ;
  wire \FSM_onehot_state[1]_i_9_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_109_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_109_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_109_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_109_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_118_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_118_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_118_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_118_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_119_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_119_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_119_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_119_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_144_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_144_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_144_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_144_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_145_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_145_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_145_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_145_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_162_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_162_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_162_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_162_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_163_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_163_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_163_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_163_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_180_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_180_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_180_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_180_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_21_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_21_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_21_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_21_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_22_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_22_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_22_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_27_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_27_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_27_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_39_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_39_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_39_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_39_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_40_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_40_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_40_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_40_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_52_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_52_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_52_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_52_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_62_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_62_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_62_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_62_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_63_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_63_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_63_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_63_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_77_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_77_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_77_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_77_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_8_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_8_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_8_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_8_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_90_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_90_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_90_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_90_n_3 ;
  wire \FSM_onehot_state_reg[1]_i_91_n_0 ;
  wire \FSM_onehot_state_reg[1]_i_91_n_1 ;
  wire \FSM_onehot_state_reg[1]_i_91_n_2 ;
  wire \FSM_onehot_state_reg[1]_i_91_n_3 ;
  wire \FSM_onehot_state_reg[2]_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire [29:0]Q;
  wire [3:0]S;
  wire aclk;
  wire aresetn;
  wire candidate1;
  wire candidate2;
  wire \candidate[29]_i_100_n_0 ;
  wire \candidate[29]_i_101_n_0 ;
  wire \candidate[29]_i_102_n_0 ;
  wire \candidate[29]_i_103_n_0 ;
  wire \candidate[29]_i_104_n_0 ;
  wire \candidate[29]_i_105_n_0 ;
  wire \candidate[29]_i_106_n_0 ;
  wire \candidate[29]_i_107_n_0 ;
  wire \candidate[29]_i_10_n_0 ;
  wire \candidate[29]_i_110_n_0 ;
  wire \candidate[29]_i_111_n_0 ;
  wire \candidate[29]_i_112_n_0 ;
  wire \candidate[29]_i_113_n_0 ;
  wire \candidate[29]_i_114_n_0 ;
  wire \candidate[29]_i_115_n_0 ;
  wire \candidate[29]_i_116_n_0 ;
  wire \candidate[29]_i_117_n_0 ;
  wire \candidate[29]_i_118_n_0 ;
  wire \candidate[29]_i_119_n_0 ;
  wire \candidate[29]_i_11_n_0 ;
  wire \candidate[29]_i_120_n_0 ;
  wire \candidate[29]_i_121_n_0 ;
  wire \candidate[29]_i_122_n_0 ;
  wire \candidate[29]_i_123_n_0 ;
  wire \candidate[29]_i_124_n_0 ;
  wire \candidate[29]_i_125_n_0 ;
  wire \candidate[29]_i_128_n_0 ;
  wire \candidate[29]_i_129_n_0 ;
  wire \candidate[29]_i_12_n_0 ;
  wire \candidate[29]_i_130_n_0 ;
  wire \candidate[29]_i_131_n_0 ;
  wire \candidate[29]_i_132_n_0 ;
  wire \candidate[29]_i_133_n_0 ;
  wire \candidate[29]_i_134_n_0 ;
  wire \candidate[29]_i_135_n_0 ;
  wire \candidate[29]_i_138_n_0 ;
  wire \candidate[29]_i_139_n_0 ;
  wire \candidate[29]_i_13_n_0 ;
  wire \candidate[29]_i_140_n_0 ;
  wire \candidate[29]_i_141_n_0 ;
  wire \candidate[29]_i_142_n_0 ;
  wire \candidate[29]_i_143_n_0 ;
  wire \candidate[29]_i_144_n_0 ;
  wire \candidate[29]_i_145_n_0 ;
  wire \candidate[29]_i_146_n_0 ;
  wire \candidate[29]_i_147_n_0 ;
  wire \candidate[29]_i_148_n_0 ;
  wire \candidate[29]_i_149_n_0 ;
  wire \candidate[29]_i_150_n_0 ;
  wire \candidate[29]_i_151_n_0 ;
  wire \candidate[29]_i_152_n_0 ;
  wire \candidate[29]_i_153_n_0 ;
  wire \candidate[29]_i_15_n_0 ;
  wire \candidate[29]_i_16_n_0 ;
  wire \candidate[29]_i_17_n_0 ;
  wire \candidate[29]_i_18_n_0 ;
  wire \candidate[29]_i_19_n_0 ;
  wire \candidate[29]_i_1_n_0 ;
  wire \candidate[29]_i_20_n_0 ;
  wire \candidate[29]_i_22_n_0 ;
  wire \candidate[29]_i_23_n_0 ;
  wire \candidate[29]_i_24_n_0 ;
  wire \candidate[29]_i_25_n_0 ;
  wire \candidate[29]_i_26_n_0 ;
  wire \candidate[29]_i_27_n_0 ;
  wire \candidate[29]_i_28_n_0 ;
  wire \candidate[29]_i_29_n_0 ;
  wire \candidate[29]_i_2_n_0 ;
  wire \candidate[29]_i_33_n_0 ;
  wire \candidate[29]_i_34_n_0 ;
  wire \candidate[29]_i_35_n_0 ;
  wire \candidate[29]_i_36_n_0 ;
  wire \candidate[29]_i_37_n_0 ;
  wire \candidate[29]_i_38_n_0 ;
  wire \candidate[29]_i_39_n_0 ;
  wire \candidate[29]_i_3_n_0 ;
  wire \candidate[29]_i_40_n_0 ;
  wire \candidate[29]_i_42_n_0 ;
  wire \candidate[29]_i_43_n_0 ;
  wire \candidate[29]_i_44_n_0 ;
  wire \candidate[29]_i_45_n_0 ;
  wire \candidate[29]_i_46_n_0 ;
  wire \candidate[29]_i_47_n_0 ;
  wire \candidate[29]_i_48_n_0 ;
  wire \candidate[29]_i_49_n_0 ;
  wire \candidate[29]_i_52_n_0 ;
  wire \candidate[29]_i_53_n_0 ;
  wire \candidate[29]_i_54_n_0 ;
  wire \candidate[29]_i_55_n_0 ;
  wire \candidate[29]_i_56_n_0 ;
  wire \candidate[29]_i_57_n_0 ;
  wire \candidate[29]_i_58_n_0 ;
  wire \candidate[29]_i_59_n_0 ;
  wire \candidate[29]_i_61_n_0 ;
  wire \candidate[29]_i_62_n_0 ;
  wire \candidate[29]_i_63_n_0 ;
  wire \candidate[29]_i_64_n_0 ;
  wire \candidate[29]_i_65_n_0 ;
  wire \candidate[29]_i_66_n_0 ;
  wire \candidate[29]_i_67_n_0 ;
  wire \candidate[29]_i_68_n_0 ;
  wire \candidate[29]_i_69_n_0 ;
  wire \candidate[29]_i_70_n_0 ;
  wire \candidate[29]_i_71_n_0 ;
  wire \candidate[29]_i_72_n_0 ;
  wire \candidate[29]_i_73_n_0 ;
  wire \candidate[29]_i_74_n_0 ;
  wire \candidate[29]_i_75_n_0 ;
  wire \candidate[29]_i_76_n_0 ;
  wire \candidate[29]_i_79_n_0 ;
  wire \candidate[29]_i_7_n_0 ;
  wire \candidate[29]_i_80_n_0 ;
  wire \candidate[29]_i_81_n_0 ;
  wire \candidate[29]_i_82_n_0 ;
  wire \candidate[29]_i_83_n_0 ;
  wire \candidate[29]_i_84_n_0 ;
  wire \candidate[29]_i_85_n_0 ;
  wire \candidate[29]_i_86_n_0 ;
  wire \candidate[29]_i_8_n_0 ;
  wire \candidate[29]_i_90_n_0 ;
  wire \candidate[29]_i_91_n_0 ;
  wire \candidate[29]_i_92_n_0 ;
  wire \candidate[29]_i_93_n_0 ;
  wire \candidate[29]_i_94_n_0 ;
  wire \candidate[29]_i_95_n_0 ;
  wire \candidate[29]_i_96_n_0 ;
  wire \candidate[29]_i_97_n_0 ;
  wire \candidate[29]_i_9_n_0 ;
  wire \candidate_reg[29]_i_108_n_0 ;
  wire \candidate_reg[29]_i_108_n_1 ;
  wire \candidate_reg[29]_i_108_n_2 ;
  wire \candidate_reg[29]_i_108_n_3 ;
  wire \candidate_reg[29]_i_109_n_0 ;
  wire \candidate_reg[29]_i_109_n_1 ;
  wire \candidate_reg[29]_i_109_n_2 ;
  wire \candidate_reg[29]_i_109_n_3 ;
  wire \candidate_reg[29]_i_126_n_0 ;
  wire \candidate_reg[29]_i_126_n_1 ;
  wire \candidate_reg[29]_i_126_n_2 ;
  wire \candidate_reg[29]_i_126_n_3 ;
  wire \candidate_reg[29]_i_127_n_0 ;
  wire \candidate_reg[29]_i_127_n_1 ;
  wire \candidate_reg[29]_i_127_n_2 ;
  wire \candidate_reg[29]_i_127_n_3 ;
  wire \candidate_reg[29]_i_136_n_0 ;
  wire \candidate_reg[29]_i_136_n_1 ;
  wire \candidate_reg[29]_i_136_n_2 ;
  wire \candidate_reg[29]_i_136_n_3 ;
  wire \candidate_reg[29]_i_137_n_0 ;
  wire \candidate_reg[29]_i_137_n_1 ;
  wire \candidate_reg[29]_i_137_n_2 ;
  wire \candidate_reg[29]_i_137_n_3 ;
  wire \candidate_reg[29]_i_14_n_0 ;
  wire \candidate_reg[29]_i_14_n_1 ;
  wire \candidate_reg[29]_i_14_n_2 ;
  wire \candidate_reg[29]_i_14_n_3 ;
  wire \candidate_reg[29]_i_21_n_0 ;
  wire \candidate_reg[29]_i_21_n_1 ;
  wire \candidate_reg[29]_i_21_n_2 ;
  wire \candidate_reg[29]_i_21_n_3 ;
  wire \candidate_reg[29]_i_30_n_1 ;
  wire \candidate_reg[29]_i_30_n_2 ;
  wire \candidate_reg[29]_i_30_n_3 ;
  wire \candidate_reg[29]_i_31_n_0 ;
  wire \candidate_reg[29]_i_31_n_1 ;
  wire \candidate_reg[29]_i_31_n_2 ;
  wire \candidate_reg[29]_i_31_n_3 ;
  wire \candidate_reg[29]_i_32_n_0 ;
  wire \candidate_reg[29]_i_32_n_1 ;
  wire \candidate_reg[29]_i_32_n_2 ;
  wire \candidate_reg[29]_i_32_n_3 ;
  wire \candidate_reg[29]_i_41_n_0 ;
  wire \candidate_reg[29]_i_41_n_1 ;
  wire \candidate_reg[29]_i_41_n_2 ;
  wire \candidate_reg[29]_i_41_n_3 ;
  wire \candidate_reg[29]_i_4_n_1 ;
  wire \candidate_reg[29]_i_4_n_2 ;
  wire \candidate_reg[29]_i_4_n_3 ;
  wire \candidate_reg[29]_i_50_n_0 ;
  wire \candidate_reg[29]_i_50_n_1 ;
  wire \candidate_reg[29]_i_50_n_2 ;
  wire \candidate_reg[29]_i_50_n_3 ;
  wire \candidate_reg[29]_i_51_n_0 ;
  wire \candidate_reg[29]_i_51_n_1 ;
  wire \candidate_reg[29]_i_51_n_2 ;
  wire \candidate_reg[29]_i_51_n_3 ;
  wire \candidate_reg[29]_i_5_n_2 ;
  wire \candidate_reg[29]_i_5_n_3 ;
  wire \candidate_reg[29]_i_60_n_0 ;
  wire \candidate_reg[29]_i_60_n_1 ;
  wire \candidate_reg[29]_i_60_n_2 ;
  wire \candidate_reg[29]_i_60_n_3 ;
  wire \candidate_reg[29]_i_6_n_0 ;
  wire \candidate_reg[29]_i_6_n_1 ;
  wire \candidate_reg[29]_i_6_n_2 ;
  wire \candidate_reg[29]_i_6_n_3 ;
  wire \candidate_reg[29]_i_77_n_0 ;
  wire \candidate_reg[29]_i_77_n_1 ;
  wire \candidate_reg[29]_i_77_n_2 ;
  wire \candidate_reg[29]_i_77_n_3 ;
  wire \candidate_reg[29]_i_78_n_0 ;
  wire \candidate_reg[29]_i_78_n_1 ;
  wire \candidate_reg[29]_i_78_n_2 ;
  wire \candidate_reg[29]_i_78_n_3 ;
  wire \candidate_reg[29]_i_87_n_3 ;
  wire \candidate_reg[29]_i_88_n_0 ;
  wire \candidate_reg[29]_i_88_n_1 ;
  wire \candidate_reg[29]_i_88_n_2 ;
  wire \candidate_reg[29]_i_88_n_3 ;
  wire \candidate_reg[29]_i_89_n_0 ;
  wire \candidate_reg[29]_i_89_n_1 ;
  wire \candidate_reg[29]_i_89_n_2 ;
  wire \candidate_reg[29]_i_89_n_3 ;
  wire \candidate_reg[29]_i_98_n_0 ;
  wire \candidate_reg[29]_i_98_n_1 ;
  wire \candidate_reg[29]_i_98_n_2 ;
  wire \candidate_reg[29]_i_98_n_3 ;
  wire \candidate_reg[29]_i_99_n_0 ;
  wire \candidate_reg[29]_i_99_n_1 ;
  wire \candidate_reg[29]_i_99_n_2 ;
  wire \candidate_reg[29]_i_99_n_3 ;
  wire \candidate_reg_n_0_[0] ;
  wire \candidate_reg_n_0_[10] ;
  wire \candidate_reg_n_0_[11] ;
  wire \candidate_reg_n_0_[12] ;
  wire \candidate_reg_n_0_[13] ;
  wire \candidate_reg_n_0_[14] ;
  wire \candidate_reg_n_0_[15] ;
  wire \candidate_reg_n_0_[16] ;
  wire \candidate_reg_n_0_[17] ;
  wire \candidate_reg_n_0_[18] ;
  wire \candidate_reg_n_0_[19] ;
  wire \candidate_reg_n_0_[1] ;
  wire \candidate_reg_n_0_[20] ;
  wire \candidate_reg_n_0_[21] ;
  wire \candidate_reg_n_0_[22] ;
  wire \candidate_reg_n_0_[23] ;
  wire \candidate_reg_n_0_[24] ;
  wire \candidate_reg_n_0_[25] ;
  wire \candidate_reg_n_0_[26] ;
  wire \candidate_reg_n_0_[27] ;
  wire \candidate_reg_n_0_[28] ;
  wire \candidate_reg_n_0_[29] ;
  wire \candidate_reg_n_0_[2] ;
  wire \candidate_reg_n_0_[3] ;
  wire \candidate_reg_n_0_[4] ;
  wire \candidate_reg_n_0_[5] ;
  wire \candidate_reg_n_0_[6] ;
  wire \candidate_reg_n_0_[7] ;
  wire \candidate_reg_n_0_[8] ;
  wire \candidate_reg_n_0_[9] ;
  wire [15:0]candidate_width__0;
  wire det_l;
  wire det_v;
  wire \elapsed[0]_i_1_n_0 ;
  wire \elapsed[2]_i_2_n_0 ;
  wire \elapsed[31]_i_10_n_0 ;
  wire \elapsed[31]_i_11_n_0 ;
  wire \elapsed[31]_i_12_n_0 ;
  wire \elapsed[31]_i_1_n_0 ;
  wire \elapsed[31]_i_4_n_0 ;
  wire \elapsed[31]_i_5_n_0 ;
  wire \elapsed[31]_i_6_n_0 ;
  wire \elapsed[31]_i_7_n_0 ;
  wire \elapsed[31]_i_9_n_0 ;
  wire \elapsed[3]_i_1_n_0 ;
  wire \elapsed[3]_i_2_n_0 ;
  wire \elapsed[6]_i_1_n_0 ;
  wire \elapsed[6]_i_2_n_0 ;
  wire \elapsed_reg[12]_i_2_n_0 ;
  wire \elapsed_reg[12]_i_2_n_1 ;
  wire \elapsed_reg[12]_i_2_n_2 ;
  wire \elapsed_reg[12]_i_2_n_3 ;
  wire \elapsed_reg[16]_i_2_n_0 ;
  wire \elapsed_reg[16]_i_2_n_1 ;
  wire \elapsed_reg[16]_i_2_n_2 ;
  wire \elapsed_reg[16]_i_2_n_3 ;
  wire \elapsed_reg[1]_0 ;
  wire \elapsed_reg[20]_i_2_n_0 ;
  wire \elapsed_reg[20]_i_2_n_1 ;
  wire \elapsed_reg[20]_i_2_n_2 ;
  wire \elapsed_reg[20]_i_2_n_3 ;
  wire \elapsed_reg[24]_i_2_n_0 ;
  wire \elapsed_reg[24]_i_2_n_1 ;
  wire \elapsed_reg[24]_i_2_n_2 ;
  wire \elapsed_reg[24]_i_2_n_3 ;
  wire \elapsed_reg[28]_i_2_n_0 ;
  wire \elapsed_reg[28]_i_2_n_1 ;
  wire \elapsed_reg[28]_i_2_n_2 ;
  wire \elapsed_reg[28]_i_2_n_3 ;
  wire \elapsed_reg[31]_i_8_n_2 ;
  wire \elapsed_reg[31]_i_8_n_3 ;
  wire \elapsed_reg[4]_i_2_n_0 ;
  wire \elapsed_reg[4]_i_2_n_1 ;
  wire \elapsed_reg[4]_i_2_n_2 ;
  wire \elapsed_reg[4]_i_2_n_3 ;
  wire \elapsed_reg[8]_i_2_n_0 ;
  wire \elapsed_reg[8]_i_2_n_1 ;
  wire \elapsed_reg[8]_i_2_n_2 ;
  wire \elapsed_reg[8]_i_2_n_3 ;
  wire \elapsed_reg_n_0_[0] ;
  wire \elapsed_reg_n_0_[10] ;
  wire \elapsed_reg_n_0_[11] ;
  wire \elapsed_reg_n_0_[12] ;
  wire \elapsed_reg_n_0_[13] ;
  wire \elapsed_reg_n_0_[14] ;
  wire \elapsed_reg_n_0_[15] ;
  wire \elapsed_reg_n_0_[16] ;
  wire \elapsed_reg_n_0_[17] ;
  wire \elapsed_reg_n_0_[18] ;
  wire \elapsed_reg_n_0_[19] ;
  wire \elapsed_reg_n_0_[1] ;
  wire \elapsed_reg_n_0_[20] ;
  wire \elapsed_reg_n_0_[21] ;
  wire \elapsed_reg_n_0_[22] ;
  wire \elapsed_reg_n_0_[23] ;
  wire \elapsed_reg_n_0_[24] ;
  wire \elapsed_reg_n_0_[25] ;
  wire \elapsed_reg_n_0_[26] ;
  wire \elapsed_reg_n_0_[27] ;
  wire \elapsed_reg_n_0_[28] ;
  wire \elapsed_reg_n_0_[29] ;
  wire \elapsed_reg_n_0_[2] ;
  wire \elapsed_reg_n_0_[30] ;
  wire \elapsed_reg_n_0_[31] ;
  wire \elapsed_reg_n_0_[3] ;
  wire \elapsed_reg_n_0_[4] ;
  wire \elapsed_reg_n_0_[5] ;
  wire \elapsed_reg_n_0_[6] ;
  wire \elapsed_reg_n_0_[7] ;
  wire \elapsed_reg_n_0_[8] ;
  wire \elapsed_reg_n_0_[9] ;
  wire have_beat_i_1_n_0;
  wire have_beat_reg_n_0;
  wire [31:0]in12;
  wire [31:0]in9;
  wire \learn_count[0]_i_10_n_0 ;
  wire \learn_count[0]_i_11_n_0 ;
  wire \learn_count[0]_i_12_n_0 ;
  wire \learn_count[0]_i_4_n_0 ;
  wire \learn_count[0]_i_5_n_0 ;
  wire \learn_count[0]_i_6_n_0 ;
  wire \learn_count[0]_i_7_n_0 ;
  wire \learn_count[0]_i_8_n_0 ;
  wire \learn_count[0]_i_9_n_0 ;
  wire [31:0]learn_count_reg;
  wire \learn_count_reg[0]_i_2_n_0 ;
  wire \learn_count_reg[0]_i_2_n_1 ;
  wire \learn_count_reg[0]_i_2_n_2 ;
  wire \learn_count_reg[0]_i_2_n_3 ;
  wire \learn_count_reg[0]_i_2_n_4 ;
  wire \learn_count_reg[0]_i_2_n_5 ;
  wire \learn_count_reg[0]_i_2_n_6 ;
  wire \learn_count_reg[0]_i_2_n_7 ;
  wire \learn_count_reg[12]_i_1_n_0 ;
  wire \learn_count_reg[12]_i_1_n_1 ;
  wire \learn_count_reg[12]_i_1_n_2 ;
  wire \learn_count_reg[12]_i_1_n_3 ;
  wire \learn_count_reg[12]_i_1_n_4 ;
  wire \learn_count_reg[12]_i_1_n_5 ;
  wire \learn_count_reg[12]_i_1_n_6 ;
  wire \learn_count_reg[12]_i_1_n_7 ;
  wire \learn_count_reg[16]_i_1_n_0 ;
  wire \learn_count_reg[16]_i_1_n_1 ;
  wire \learn_count_reg[16]_i_1_n_2 ;
  wire \learn_count_reg[16]_i_1_n_3 ;
  wire \learn_count_reg[16]_i_1_n_4 ;
  wire \learn_count_reg[16]_i_1_n_5 ;
  wire \learn_count_reg[16]_i_1_n_6 ;
  wire \learn_count_reg[16]_i_1_n_7 ;
  wire \learn_count_reg[20]_i_1_n_0 ;
  wire \learn_count_reg[20]_i_1_n_1 ;
  wire \learn_count_reg[20]_i_1_n_2 ;
  wire \learn_count_reg[20]_i_1_n_3 ;
  wire \learn_count_reg[20]_i_1_n_4 ;
  wire \learn_count_reg[20]_i_1_n_5 ;
  wire \learn_count_reg[20]_i_1_n_6 ;
  wire \learn_count_reg[20]_i_1_n_7 ;
  wire \learn_count_reg[24]_i_1_n_0 ;
  wire \learn_count_reg[24]_i_1_n_1 ;
  wire \learn_count_reg[24]_i_1_n_2 ;
  wire \learn_count_reg[24]_i_1_n_3 ;
  wire \learn_count_reg[24]_i_1_n_4 ;
  wire \learn_count_reg[24]_i_1_n_5 ;
  wire \learn_count_reg[24]_i_1_n_6 ;
  wire \learn_count_reg[24]_i_1_n_7 ;
  wire \learn_count_reg[28]_i_1_n_1 ;
  wire \learn_count_reg[28]_i_1_n_2 ;
  wire \learn_count_reg[28]_i_1_n_3 ;
  wire \learn_count_reg[28]_i_1_n_4 ;
  wire \learn_count_reg[28]_i_1_n_5 ;
  wire \learn_count_reg[28]_i_1_n_6 ;
  wire \learn_count_reg[28]_i_1_n_7 ;
  wire \learn_count_reg[4]_i_1_n_0 ;
  wire \learn_count_reg[4]_i_1_n_1 ;
  wire \learn_count_reg[4]_i_1_n_2 ;
  wire \learn_count_reg[4]_i_1_n_3 ;
  wire \learn_count_reg[4]_i_1_n_4 ;
  wire \learn_count_reg[4]_i_1_n_5 ;
  wire \learn_count_reg[4]_i_1_n_6 ;
  wire \learn_count_reg[4]_i_1_n_7 ;
  wire \learn_count_reg[8]_i_1_n_0 ;
  wire \learn_count_reg[8]_i_1_n_1 ;
  wire \learn_count_reg[8]_i_1_n_2 ;
  wire \learn_count_reg[8]_i_1_n_3 ;
  wire \learn_count_reg[8]_i_1_n_4 ;
  wire \learn_count_reg[8]_i_1_n_5 ;
  wire \learn_count_reg[8]_i_1_n_6 ;
  wire \learn_count_reg[8]_i_1_n_7 ;
  wire [0:0]learn_max;
  wire \learn_max[29]_i_1_n_0 ;
  wire [3:0]\learn_max_reg[15]_0 ;
  wire [3:0]\learn_max_reg[23]_0 ;
  wire [29:0]\learn_max_reg[29]_0 ;
  wire [2:0]\learn_max_reg[29]_1 ;
  wire \learn_max_reg[29]_2 ;
  wire [29:0]\learn_max_reg[29]_3 ;
  wire \m_axis_qrs_width[0]_i_1_n_0 ;
  wire \m_axis_qrs_width[10]_i_1_n_0 ;
  wire \m_axis_qrs_width[11]_i_1_n_0 ;
  wire \m_axis_qrs_width[12]_i_1_n_0 ;
  wire \m_axis_qrs_width[13]_i_1_n_0 ;
  wire \m_axis_qrs_width[14]_i_1_n_0 ;
  wire \m_axis_qrs_width[15]_i_1_n_0 ;
  wire \m_axis_qrs_width[15]_i_2_n_0 ;
  wire \m_axis_qrs_width[1]_i_1_n_0 ;
  wire \m_axis_qrs_width[2]_i_1_n_0 ;
  wire \m_axis_qrs_width[3]_i_1_n_0 ;
  wire \m_axis_qrs_width[4]_i_1_n_0 ;
  wire \m_axis_qrs_width[5]_i_1_n_0 ;
  wire \m_axis_qrs_width[6]_i_1_n_0 ;
  wire \m_axis_qrs_width[7]_i_1_n_0 ;
  wire \m_axis_qrs_width[8]_i_1_n_0 ;
  wire \m_axis_qrs_width[9]_i_1_n_0 ;
  wire \m_axis_qrs_width_reg[5]_0 ;
  wire m_axis_r_peak_i_1_n_0;
  wire \m_axis_tdata[19]_i_2_n_0 ;
  wire \m_axis_tdata[19]_i_3_n_0 ;
  wire [19:0]\m_axis_tdata_reg[19] ;
  wire m_axis_tlast_reg_0;
  wire m_axis_tready;
  wire m_axis_tvalid_reg_0;
  wire m_axis_tvalid_reg_1;
  wire [29:0]mwi;
  wire mwi_v;
  wire [31:1]next_elapsed;
  wire [31:1]next_elapsed0;
  wire [31:0]npki;
  wire \npki[11]_i_10_n_0 ;
  wire \npki[11]_i_11_n_0 ;
  wire \npki[11]_i_3_n_0 ;
  wire \npki[11]_i_4_n_0 ;
  wire \npki[11]_i_5_n_0 ;
  wire \npki[11]_i_6_n_0 ;
  wire \npki[11]_i_8_n_0 ;
  wire \npki[11]_i_9_n_0 ;
  wire \npki[15]_i_10_n_0 ;
  wire \npki[15]_i_11_n_0 ;
  wire \npki[15]_i_3_n_0 ;
  wire \npki[15]_i_4_n_0 ;
  wire \npki[15]_i_5_n_0 ;
  wire \npki[15]_i_6_n_0 ;
  wire \npki[15]_i_8_n_0 ;
  wire \npki[15]_i_9_n_0 ;
  wire \npki[19]_i_10_n_0 ;
  wire \npki[19]_i_11_n_0 ;
  wire \npki[19]_i_3_n_0 ;
  wire \npki[19]_i_4_n_0 ;
  wire \npki[19]_i_5_n_0 ;
  wire \npki[19]_i_6_n_0 ;
  wire \npki[19]_i_8_n_0 ;
  wire \npki[19]_i_9_n_0 ;
  wire \npki[23]_i_10_n_0 ;
  wire \npki[23]_i_11_n_0 ;
  wire \npki[23]_i_3_n_0 ;
  wire \npki[23]_i_4_n_0 ;
  wire \npki[23]_i_5_n_0 ;
  wire \npki[23]_i_6_n_0 ;
  wire \npki[23]_i_8_n_0 ;
  wire \npki[23]_i_9_n_0 ;
  wire \npki[27]_i_10_n_0 ;
  wire \npki[27]_i_11_n_0 ;
  wire \npki[27]_i_3_n_0 ;
  wire \npki[27]_i_4_n_0 ;
  wire \npki[27]_i_5_n_0 ;
  wire \npki[27]_i_6_n_0 ;
  wire \npki[27]_i_8_n_0 ;
  wire \npki[27]_i_9_n_0 ;
  wire \npki[31]_i_10_n_0 ;
  wire \npki[31]_i_11_n_0 ;
  wire \npki[31]_i_12_n_0 ;
  wire \npki[31]_i_14_n_0 ;
  wire \npki[31]_i_15_n_0 ;
  wire \npki[31]_i_16_n_0 ;
  wire \npki[31]_i_1_n_0 ;
  wire \npki[31]_i_21_n_0 ;
  wire \npki[31]_i_22_n_0 ;
  wire \npki[31]_i_23_n_0 ;
  wire \npki[31]_i_24_n_0 ;
  wire \npki[31]_i_26_n_0 ;
  wire \npki[31]_i_27_n_0 ;
  wire \npki[31]_i_28_n_0 ;
  wire \npki[31]_i_29_n_0 ;
  wire \npki[31]_i_30_n_0 ;
  wire \npki[31]_i_31_n_0 ;
  wire \npki[31]_i_32_n_0 ;
  wire \npki[31]_i_33_n_0 ;
  wire \npki[31]_i_35_n_0 ;
  wire \npki[31]_i_36_n_0 ;
  wire \npki[31]_i_37_n_0 ;
  wire \npki[31]_i_38_n_0 ;
  wire \npki[31]_i_45_n_0 ;
  wire \npki[31]_i_46_n_0 ;
  wire \npki[31]_i_47_n_0 ;
  wire \npki[31]_i_48_n_0 ;
  wire \npki[31]_i_49_n_0 ;
  wire \npki[31]_i_50_n_0 ;
  wire \npki[31]_i_51_n_0 ;
  wire \npki[31]_i_52_n_0 ;
  wire \npki[31]_i_54_n_0 ;
  wire \npki[31]_i_55_n_0 ;
  wire \npki[31]_i_56_n_0 ;
  wire \npki[31]_i_57_n_0 ;
  wire \npki[31]_i_62_n_0 ;
  wire \npki[31]_i_63_n_0 ;
  wire \npki[31]_i_64_n_0 ;
  wire \npki[31]_i_65_n_0 ;
  wire \npki[31]_i_66_n_0 ;
  wire \npki[31]_i_67_n_0 ;
  wire \npki[31]_i_68_n_0 ;
  wire \npki[31]_i_69_n_0 ;
  wire \npki[31]_i_70_n_0 ;
  wire \npki[31]_i_71_n_0 ;
  wire \npki[31]_i_72_n_0 ;
  wire \npki[31]_i_73_n_0 ;
  wire \npki[31]_i_74_n_0 ;
  wire \npki[31]_i_75_n_0 ;
  wire \npki[31]_i_76_n_0 ;
  wire \npki[31]_i_77_n_0 ;
  wire \npki[31]_i_7_n_0 ;
  wire \npki[31]_i_8_n_0 ;
  wire \npki[31]_i_9_n_0 ;
  wire \npki[3]_i_10_n_0 ;
  wire \npki[3]_i_11_n_0 ;
  wire \npki[3]_i_3_n_0 ;
  wire \npki[3]_i_4_n_0 ;
  wire \npki[3]_i_5_n_0 ;
  wire \npki[3]_i_6_n_0 ;
  wire \npki[3]_i_8_n_0 ;
  wire \npki[3]_i_9_n_0 ;
  wire \npki[7]_i_10_n_0 ;
  wire \npki[7]_i_11_n_0 ;
  wire \npki[7]_i_3_n_0 ;
  wire \npki[7]_i_4_n_0 ;
  wire \npki[7]_i_5_n_0 ;
  wire \npki[7]_i_6_n_0 ;
  wire \npki[7]_i_8_n_0 ;
  wire \npki[7]_i_9_n_0 ;
  wire [2:0]\npki_reg[0]_0 ;
  wire \npki_reg[11]_i_2_n_0 ;
  wire \npki_reg[11]_i_2_n_1 ;
  wire \npki_reg[11]_i_2_n_2 ;
  wire \npki_reg[11]_i_2_n_3 ;
  wire \npki_reg[11]_i_7_n_0 ;
  wire \npki_reg[11]_i_7_n_1 ;
  wire \npki_reg[11]_i_7_n_2 ;
  wire \npki_reg[11]_i_7_n_3 ;
  wire \npki_reg[11]_i_7_n_4 ;
  wire \npki_reg[11]_i_7_n_5 ;
  wire \npki_reg[11]_i_7_n_6 ;
  wire \npki_reg[11]_i_7_n_7 ;
  wire \npki_reg[15]_i_2_n_0 ;
  wire \npki_reg[15]_i_2_n_1 ;
  wire \npki_reg[15]_i_2_n_2 ;
  wire \npki_reg[15]_i_2_n_3 ;
  wire \npki_reg[15]_i_7_n_0 ;
  wire \npki_reg[15]_i_7_n_1 ;
  wire \npki_reg[15]_i_7_n_2 ;
  wire \npki_reg[15]_i_7_n_3 ;
  wire \npki_reg[15]_i_7_n_4 ;
  wire \npki_reg[15]_i_7_n_5 ;
  wire \npki_reg[15]_i_7_n_6 ;
  wire \npki_reg[15]_i_7_n_7 ;
  wire \npki_reg[19]_i_2_n_0 ;
  wire \npki_reg[19]_i_2_n_1 ;
  wire \npki_reg[19]_i_2_n_2 ;
  wire \npki_reg[19]_i_2_n_3 ;
  wire \npki_reg[19]_i_7_n_0 ;
  wire \npki_reg[19]_i_7_n_1 ;
  wire \npki_reg[19]_i_7_n_2 ;
  wire \npki_reg[19]_i_7_n_3 ;
  wire \npki_reg[19]_i_7_n_4 ;
  wire \npki_reg[19]_i_7_n_5 ;
  wire \npki_reg[19]_i_7_n_6 ;
  wire \npki_reg[19]_i_7_n_7 ;
  wire \npki_reg[23]_i_2_n_0 ;
  wire \npki_reg[23]_i_2_n_1 ;
  wire \npki_reg[23]_i_2_n_2 ;
  wire \npki_reg[23]_i_2_n_3 ;
  wire \npki_reg[23]_i_7_n_0 ;
  wire \npki_reg[23]_i_7_n_1 ;
  wire \npki_reg[23]_i_7_n_2 ;
  wire \npki_reg[23]_i_7_n_3 ;
  wire \npki_reg[23]_i_7_n_4 ;
  wire \npki_reg[23]_i_7_n_5 ;
  wire \npki_reg[23]_i_7_n_6 ;
  wire \npki_reg[23]_i_7_n_7 ;
  wire \npki_reg[27]_i_2_n_0 ;
  wire \npki_reg[27]_i_2_n_1 ;
  wire \npki_reg[27]_i_2_n_2 ;
  wire \npki_reg[27]_i_2_n_3 ;
  wire \npki_reg[27]_i_7_n_0 ;
  wire \npki_reg[27]_i_7_n_1 ;
  wire \npki_reg[27]_i_7_n_2 ;
  wire \npki_reg[27]_i_7_n_3 ;
  wire \npki_reg[27]_i_7_n_4 ;
  wire \npki_reg[27]_i_7_n_5 ;
  wire \npki_reg[27]_i_7_n_6 ;
  wire \npki_reg[27]_i_7_n_7 ;
  wire [29:0]\npki_reg[30]_0 ;
  wire [3:0]\npki_reg[30]_1 ;
  wire [3:0]\npki_reg[31]_i_13_0 ;
  wire \npki_reg[31]_i_13_n_0 ;
  wire \npki_reg[31]_i_13_n_1 ;
  wire \npki_reg[31]_i_13_n_2 ;
  wire \npki_reg[31]_i_13_n_3 ;
  wire \npki_reg[31]_i_20_n_3 ;
  wire \npki_reg[31]_i_25_n_0 ;
  wire \npki_reg[31]_i_25_n_1 ;
  wire \npki_reg[31]_i_25_n_2 ;
  wire \npki_reg[31]_i_25_n_3 ;
  wire [3:0]\npki_reg[31]_i_34_0 ;
  wire \npki_reg[31]_i_34_n_0 ;
  wire \npki_reg[31]_i_34_n_1 ;
  wire \npki_reg[31]_i_34_n_2 ;
  wire \npki_reg[31]_i_34_n_3 ;
  wire \npki_reg[31]_i_3_n_2 ;
  wire \npki_reg[31]_i_3_n_3 ;
  wire \npki_reg[31]_i_43_n_0 ;
  wire \npki_reg[31]_i_43_n_1 ;
  wire \npki_reg[31]_i_43_n_2 ;
  wire \npki_reg[31]_i_43_n_3 ;
  wire \npki_reg[31]_i_43_n_4 ;
  wire \npki_reg[31]_i_43_n_5 ;
  wire \npki_reg[31]_i_43_n_6 ;
  wire \npki_reg[31]_i_43_n_7 ;
  wire \npki_reg[31]_i_44_n_0 ;
  wire \npki_reg[31]_i_44_n_1 ;
  wire \npki_reg[31]_i_44_n_2 ;
  wire \npki_reg[31]_i_44_n_3 ;
  wire [3:0]\npki_reg[31]_i_4_0 ;
  wire \npki_reg[31]_i_4_n_2 ;
  wire \npki_reg[31]_i_4_n_3 ;
  wire \npki_reg[31]_i_53_n_0 ;
  wire \npki_reg[31]_i_53_n_1 ;
  wire \npki_reg[31]_i_53_n_2 ;
  wire \npki_reg[31]_i_53_n_3 ;
  wire \npki_reg[31]_i_5_n_1 ;
  wire \npki_reg[31]_i_5_n_2 ;
  wire \npki_reg[31]_i_5_n_3 ;
  wire \npki_reg[31]_i_6_n_0 ;
  wire \npki_reg[31]_i_6_n_1 ;
  wire \npki_reg[31]_i_6_n_2 ;
  wire \npki_reg[31]_i_6_n_3 ;
  wire \npki_reg[3]_i_2_n_0 ;
  wire \npki_reg[3]_i_2_n_1 ;
  wire \npki_reg[3]_i_2_n_2 ;
  wire \npki_reg[3]_i_2_n_3 ;
  wire \npki_reg[3]_i_7_n_0 ;
  wire \npki_reg[3]_i_7_n_1 ;
  wire \npki_reg[3]_i_7_n_2 ;
  wire \npki_reg[3]_i_7_n_3 ;
  wire \npki_reg[3]_i_7_n_4 ;
  wire \npki_reg[7]_i_2_n_0 ;
  wire \npki_reg[7]_i_2_n_1 ;
  wire \npki_reg[7]_i_2_n_2 ;
  wire \npki_reg[7]_i_2_n_3 ;
  wire \npki_reg[7]_i_7_n_0 ;
  wire \npki_reg[7]_i_7_n_1 ;
  wire \npki_reg[7]_i_7_n_2 ;
  wire \npki_reg[7]_i_7_n_3 ;
  wire \npki_reg[7]_i_7_n_4 ;
  wire \npki_reg[7]_i_7_n_5 ;
  wire \npki_reg[7]_i_7_n_6 ;
  wire \npki_reg[7]_i_7_n_7 ;
  wire \npki_reg_n_0_[0] ;
  wire \npki_reg_n_0_[10] ;
  wire \npki_reg_n_0_[11] ;
  wire \npki_reg_n_0_[12] ;
  wire \npki_reg_n_0_[13] ;
  wire \npki_reg_n_0_[14] ;
  wire \npki_reg_n_0_[15] ;
  wire \npki_reg_n_0_[16] ;
  wire \npki_reg_n_0_[17] ;
  wire \npki_reg_n_0_[18] ;
  wire \npki_reg_n_0_[19] ;
  wire \npki_reg_n_0_[1] ;
  wire \npki_reg_n_0_[20] ;
  wire \npki_reg_n_0_[21] ;
  wire \npki_reg_n_0_[22] ;
  wire \npki_reg_n_0_[23] ;
  wire \npki_reg_n_0_[24] ;
  wire \npki_reg_n_0_[25] ;
  wire \npki_reg_n_0_[26] ;
  wire \npki_reg_n_0_[27] ;
  wire \npki_reg_n_0_[28] ;
  wire \npki_reg_n_0_[29] ;
  wire \npki_reg_n_0_[2] ;
  wire \npki_reg_n_0_[30] ;
  wire \npki_reg_n_0_[31] ;
  wire \npki_reg_n_0_[3] ;
  wire \npki_reg_n_0_[4] ;
  wire \npki_reg_n_0_[5] ;
  wire \npki_reg_n_0_[6] ;
  wire \npki_reg_n_0_[7] ;
  wire \npki_reg_n_0_[8] ;
  wire \npki_reg_n_0_[9] ;
  wire [3:0]\out_r_reg[15] ;
  wire [3:0]\out_r_reg[23] ;
  wire [3:0]\out_r_reg[7] ;
  wire p_0_in;
  wire [31:30]p_0_in_0;
  wire p_1_in;
  wire [31:0]p_1_in__0;
  wire peak;
  wire peak0;
  wire peak08_in;
  wire \pending_class[1]_i_12_n_0 ;
  wire \pending_class[1]_i_5_n_0 ;
  wire \pending_class[1]_i_6_n_0 ;
  wire [0:0]\pending_class_reg[0] ;
  wire [19:0]\prev1_reg[19]_0 ;
  wire \prev1_reg[29]_0 ;
  wire [29:0]prev2;
  wire \rr_avg[11]_i_2_n_0 ;
  wire \rr_avg[11]_i_3_n_0 ;
  wire \rr_avg[11]_i_4_n_0 ;
  wire \rr_avg[11]_i_5_n_0 ;
  wire \rr_avg[11]_i_6_n_0 ;
  wire \rr_avg[11]_i_7_n_0 ;
  wire \rr_avg[11]_i_8_n_0 ;
  wire \rr_avg[11]_i_9_n_0 ;
  wire \rr_avg[15]_i_2_n_0 ;
  wire \rr_avg[15]_i_3_n_0 ;
  wire \rr_avg[15]_i_4_n_0 ;
  wire \rr_avg[15]_i_5_n_0 ;
  wire \rr_avg[15]_i_6_n_0 ;
  wire \rr_avg[15]_i_7_n_0 ;
  wire \rr_avg[15]_i_8_n_0 ;
  wire \rr_avg[15]_i_9_n_0 ;
  wire \rr_avg[19]_i_2_n_0 ;
  wire \rr_avg[19]_i_3_n_0 ;
  wire \rr_avg[19]_i_4_n_0 ;
  wire \rr_avg[19]_i_5_n_0 ;
  wire \rr_avg[19]_i_6_n_0 ;
  wire \rr_avg[19]_i_7_n_0 ;
  wire \rr_avg[19]_i_8_n_0 ;
  wire \rr_avg[19]_i_9_n_0 ;
  wire \rr_avg[23]_i_2_n_0 ;
  wire \rr_avg[23]_i_3_n_0 ;
  wire \rr_avg[23]_i_4_n_0 ;
  wire \rr_avg[23]_i_5_n_0 ;
  wire \rr_avg[23]_i_6_n_0 ;
  wire \rr_avg[23]_i_7_n_0 ;
  wire \rr_avg[23]_i_8_n_0 ;
  wire \rr_avg[23]_i_9_n_0 ;
  wire \rr_avg[27]_i_2_n_0 ;
  wire \rr_avg[27]_i_3_n_0 ;
  wire \rr_avg[27]_i_4_n_0 ;
  wire \rr_avg[27]_i_5_n_0 ;
  wire \rr_avg[27]_i_6_n_0 ;
  wire \rr_avg[27]_i_7_n_0 ;
  wire \rr_avg[27]_i_8_n_0 ;
  wire \rr_avg[27]_i_9_n_0 ;
  wire \rr_avg[31]_i_1_n_0 ;
  wire \rr_avg[31]_i_3_n_0 ;
  wire \rr_avg[31]_i_4_n_0 ;
  wire \rr_avg[31]_i_5_n_0 ;
  wire \rr_avg[31]_i_6_n_0 ;
  wire \rr_avg[31]_i_7_n_0 ;
  wire \rr_avg[31]_i_8_n_0 ;
  wire \rr_avg[3]_i_2_n_0 ;
  wire \rr_avg[3]_i_3_n_0 ;
  wire \rr_avg[3]_i_4_n_0 ;
  wire \rr_avg[3]_i_5_n_0 ;
  wire \rr_avg[3]_i_6_n_0 ;
  wire \rr_avg[3]_i_7_n_0 ;
  wire \rr_avg[3]_i_8_n_0 ;
  wire \rr_avg[3]_i_9_n_0 ;
  wire \rr_avg[7]_i_2_n_0 ;
  wire \rr_avg[7]_i_3_n_0 ;
  wire \rr_avg[7]_i_4_n_0 ;
  wire \rr_avg[7]_i_5_n_0 ;
  wire \rr_avg[7]_i_6_n_0 ;
  wire \rr_avg[7]_i_7_n_0 ;
  wire \rr_avg[7]_i_8_n_0 ;
  wire \rr_avg[7]_i_9_n_0 ;
  wire [31:0]rr_avg__0;
  wire \rr_avg_reg[11]_i_1_n_0 ;
  wire \rr_avg_reg[11]_i_1_n_1 ;
  wire \rr_avg_reg[11]_i_1_n_2 ;
  wire \rr_avg_reg[11]_i_1_n_3 ;
  wire \rr_avg_reg[11]_i_1_n_4 ;
  wire \rr_avg_reg[11]_i_1_n_5 ;
  wire \rr_avg_reg[11]_i_1_n_6 ;
  wire \rr_avg_reg[11]_i_1_n_7 ;
  wire \rr_avg_reg[15]_i_1_n_0 ;
  wire \rr_avg_reg[15]_i_1_n_1 ;
  wire \rr_avg_reg[15]_i_1_n_2 ;
  wire \rr_avg_reg[15]_i_1_n_3 ;
  wire \rr_avg_reg[15]_i_1_n_4 ;
  wire \rr_avg_reg[15]_i_1_n_5 ;
  wire \rr_avg_reg[15]_i_1_n_6 ;
  wire \rr_avg_reg[15]_i_1_n_7 ;
  wire \rr_avg_reg[19]_i_1_n_0 ;
  wire \rr_avg_reg[19]_i_1_n_1 ;
  wire \rr_avg_reg[19]_i_1_n_2 ;
  wire \rr_avg_reg[19]_i_1_n_3 ;
  wire \rr_avg_reg[19]_i_1_n_4 ;
  wire \rr_avg_reg[19]_i_1_n_5 ;
  wire \rr_avg_reg[19]_i_1_n_6 ;
  wire \rr_avg_reg[19]_i_1_n_7 ;
  wire \rr_avg_reg[23]_i_1_n_0 ;
  wire \rr_avg_reg[23]_i_1_n_1 ;
  wire \rr_avg_reg[23]_i_1_n_2 ;
  wire \rr_avg_reg[23]_i_1_n_3 ;
  wire \rr_avg_reg[23]_i_1_n_4 ;
  wire \rr_avg_reg[23]_i_1_n_5 ;
  wire \rr_avg_reg[23]_i_1_n_6 ;
  wire \rr_avg_reg[23]_i_1_n_7 ;
  wire \rr_avg_reg[27]_i_1_n_0 ;
  wire \rr_avg_reg[27]_i_1_n_1 ;
  wire \rr_avg_reg[27]_i_1_n_2 ;
  wire \rr_avg_reg[27]_i_1_n_3 ;
  wire \rr_avg_reg[27]_i_1_n_4 ;
  wire \rr_avg_reg[27]_i_1_n_5 ;
  wire \rr_avg_reg[27]_i_1_n_6 ;
  wire \rr_avg_reg[27]_i_1_n_7 ;
  wire \rr_avg_reg[31]_i_2_n_1 ;
  wire \rr_avg_reg[31]_i_2_n_2 ;
  wire \rr_avg_reg[31]_i_2_n_3 ;
  wire \rr_avg_reg[31]_i_2_n_4 ;
  wire \rr_avg_reg[31]_i_2_n_5 ;
  wire \rr_avg_reg[31]_i_2_n_6 ;
  wire \rr_avg_reg[31]_i_2_n_7 ;
  wire \rr_avg_reg[3]_i_1_n_0 ;
  wire \rr_avg_reg[3]_i_1_n_1 ;
  wire \rr_avg_reg[3]_i_1_n_2 ;
  wire \rr_avg_reg[3]_i_1_n_3 ;
  wire \rr_avg_reg[3]_i_1_n_4 ;
  wire \rr_avg_reg[3]_i_1_n_5 ;
  wire \rr_avg_reg[3]_i_1_n_6 ;
  wire \rr_avg_reg[3]_i_1_n_7 ;
  wire \rr_avg_reg[7]_i_1_n_0 ;
  wire \rr_avg_reg[7]_i_1_n_1 ;
  wire \rr_avg_reg[7]_i_1_n_2 ;
  wire \rr_avg_reg[7]_i_1_n_3 ;
  wire \rr_avg_reg[7]_i_1_n_4 ;
  wire \rr_avg_reg[7]_i_1_n_5 ;
  wire \rr_avg_reg[7]_i_1_n_6 ;
  wire \rr_avg_reg[7]_i_1_n_7 ;
  wire sel;
  wire [31:0]spki;
  wire \spki[11]_i_10_n_0 ;
  wire \spki[11]_i_11_n_0 ;
  wire \spki[11]_i_12_n_0 ;
  wire \spki[11]_i_13_n_0 ;
  wire \spki[11]_i_14_n_0 ;
  wire \spki[11]_i_15_n_0 ;
  wire \spki[11]_i_16_n_0 ;
  wire \spki[11]_i_3_n_0 ;
  wire \spki[11]_i_4_n_0 ;
  wire \spki[11]_i_5_n_0 ;
  wire \spki[11]_i_6_n_0 ;
  wire \spki[11]_i_9_n_0 ;
  wire \spki[15]_i_10_n_0 ;
  wire \spki[15]_i_11_n_0 ;
  wire \spki[15]_i_12_n_0 ;
  wire \spki[15]_i_13_n_0 ;
  wire \spki[15]_i_14_n_0 ;
  wire \spki[15]_i_15_n_0 ;
  wire \spki[15]_i_16_n_0 ;
  wire \spki[15]_i_3_n_0 ;
  wire \spki[15]_i_4_n_0 ;
  wire \spki[15]_i_5_n_0 ;
  wire \spki[15]_i_6_n_0 ;
  wire \spki[15]_i_9_n_0 ;
  wire \spki[19]_i_10_n_0 ;
  wire \spki[19]_i_11_n_0 ;
  wire \spki[19]_i_12_n_0 ;
  wire \spki[19]_i_13_n_0 ;
  wire \spki[19]_i_14_n_0 ;
  wire \spki[19]_i_15_n_0 ;
  wire \spki[19]_i_16_n_0 ;
  wire \spki[19]_i_3_n_0 ;
  wire \spki[19]_i_4_n_0 ;
  wire \spki[19]_i_5_n_0 ;
  wire \spki[19]_i_6_n_0 ;
  wire \spki[19]_i_9_n_0 ;
  wire \spki[23]_i_10_n_0 ;
  wire \spki[23]_i_11_n_0 ;
  wire \spki[23]_i_12_n_0 ;
  wire \spki[23]_i_13_n_0 ;
  wire \spki[23]_i_14_n_0 ;
  wire \spki[23]_i_15_n_0 ;
  wire \spki[23]_i_16_n_0 ;
  wire \spki[23]_i_3_n_0 ;
  wire \spki[23]_i_4_n_0 ;
  wire \spki[23]_i_5_n_0 ;
  wire \spki[23]_i_6_n_0 ;
  wire \spki[23]_i_9_n_0 ;
  wire \spki[27]_i_10_n_0 ;
  wire \spki[27]_i_11_n_0 ;
  wire \spki[27]_i_12_n_0 ;
  wire \spki[27]_i_13_n_0 ;
  wire \spki[27]_i_14_n_0 ;
  wire \spki[27]_i_15_n_0 ;
  wire \spki[27]_i_16_n_0 ;
  wire \spki[27]_i_3_n_0 ;
  wire \spki[27]_i_4_n_0 ;
  wire \spki[27]_i_5_n_0 ;
  wire \spki[27]_i_6_n_0 ;
  wire \spki[27]_i_9_n_0 ;
  wire \spki[31]_i_14_n_0 ;
  wire \spki[31]_i_15_n_0 ;
  wire \spki[31]_i_16_n_0 ;
  wire \spki[31]_i_17_n_0 ;
  wire \spki[31]_i_18_n_0 ;
  wire \spki[31]_i_19_n_0 ;
  wire \spki[31]_i_1_n_0 ;
  wire \spki[31]_i_4_n_0 ;
  wire \spki[31]_i_5_n_0 ;
  wire \spki[31]_i_6_n_0 ;
  wire \spki[31]_i_7_n_0 ;
  wire \spki[3]_i_10_n_0 ;
  wire \spki[3]_i_11_n_0 ;
  wire \spki[3]_i_12_n_0 ;
  wire \spki[3]_i_13_n_0 ;
  wire \spki[3]_i_14_n_0 ;
  wire \spki[3]_i_15_n_0 ;
  wire \spki[3]_i_16_n_0 ;
  wire \spki[3]_i_3_n_0 ;
  wire \spki[3]_i_4_n_0 ;
  wire \spki[3]_i_5_n_0 ;
  wire \spki[3]_i_6_n_0 ;
  wire \spki[3]_i_9_n_0 ;
  wire \spki[7]_i_10_n_0 ;
  wire \spki[7]_i_11_n_0 ;
  wire \spki[7]_i_12_n_0 ;
  wire \spki[7]_i_13_n_0 ;
  wire \spki[7]_i_14_n_0 ;
  wire \spki[7]_i_15_n_0 ;
  wire \spki[7]_i_16_n_0 ;
  wire \spki[7]_i_3_n_0 ;
  wire \spki[7]_i_4_n_0 ;
  wire \spki[7]_i_5_n_0 ;
  wire \spki[7]_i_6_n_0 ;
  wire \spki[7]_i_9_n_0 ;
  wire \spki_reg[11]_i_2_n_0 ;
  wire \spki_reg[11]_i_2_n_1 ;
  wire \spki_reg[11]_i_2_n_2 ;
  wire \spki_reg[11]_i_2_n_3 ;
  wire \spki_reg[11]_i_7_n_0 ;
  wire \spki_reg[11]_i_7_n_1 ;
  wire \spki_reg[11]_i_7_n_2 ;
  wire \spki_reg[11]_i_7_n_3 ;
  wire \spki_reg[11]_i_7_n_4 ;
  wire \spki_reg[11]_i_7_n_5 ;
  wire \spki_reg[11]_i_7_n_6 ;
  wire \spki_reg[11]_i_7_n_7 ;
  wire \spki_reg[11]_i_8_n_0 ;
  wire \spki_reg[11]_i_8_n_1 ;
  wire \spki_reg[11]_i_8_n_2 ;
  wire \spki_reg[11]_i_8_n_3 ;
  wire \spki_reg[11]_i_8_n_4 ;
  wire \spki_reg[11]_i_8_n_5 ;
  wire \spki_reg[11]_i_8_n_6 ;
  wire \spki_reg[11]_i_8_n_7 ;
  wire \spki_reg[15]_i_2_n_0 ;
  wire \spki_reg[15]_i_2_n_1 ;
  wire \spki_reg[15]_i_2_n_2 ;
  wire \spki_reg[15]_i_2_n_3 ;
  wire \spki_reg[15]_i_7_n_0 ;
  wire \spki_reg[15]_i_7_n_1 ;
  wire \spki_reg[15]_i_7_n_2 ;
  wire \spki_reg[15]_i_7_n_3 ;
  wire \spki_reg[15]_i_7_n_4 ;
  wire \spki_reg[15]_i_7_n_5 ;
  wire \spki_reg[15]_i_7_n_6 ;
  wire \spki_reg[15]_i_7_n_7 ;
  wire \spki_reg[15]_i_8_n_0 ;
  wire \spki_reg[15]_i_8_n_1 ;
  wire \spki_reg[15]_i_8_n_2 ;
  wire \spki_reg[15]_i_8_n_3 ;
  wire \spki_reg[15]_i_8_n_4 ;
  wire \spki_reg[15]_i_8_n_5 ;
  wire \spki_reg[15]_i_8_n_6 ;
  wire \spki_reg[15]_i_8_n_7 ;
  wire \spki_reg[19]_i_2_n_0 ;
  wire \spki_reg[19]_i_2_n_1 ;
  wire \spki_reg[19]_i_2_n_2 ;
  wire \spki_reg[19]_i_2_n_3 ;
  wire \spki_reg[19]_i_7_n_0 ;
  wire \spki_reg[19]_i_7_n_1 ;
  wire \spki_reg[19]_i_7_n_2 ;
  wire \spki_reg[19]_i_7_n_3 ;
  wire \spki_reg[19]_i_7_n_4 ;
  wire \spki_reg[19]_i_7_n_5 ;
  wire \spki_reg[19]_i_7_n_6 ;
  wire \spki_reg[19]_i_7_n_7 ;
  wire \spki_reg[19]_i_8_n_0 ;
  wire \spki_reg[19]_i_8_n_1 ;
  wire \spki_reg[19]_i_8_n_2 ;
  wire \spki_reg[19]_i_8_n_3 ;
  wire \spki_reg[19]_i_8_n_4 ;
  wire \spki_reg[19]_i_8_n_5 ;
  wire \spki_reg[19]_i_8_n_6 ;
  wire \spki_reg[19]_i_8_n_7 ;
  wire \spki_reg[23]_i_2_n_0 ;
  wire \spki_reg[23]_i_2_n_1 ;
  wire \spki_reg[23]_i_2_n_2 ;
  wire \spki_reg[23]_i_2_n_3 ;
  wire \spki_reg[23]_i_7_n_0 ;
  wire \spki_reg[23]_i_7_n_1 ;
  wire \spki_reg[23]_i_7_n_2 ;
  wire \spki_reg[23]_i_7_n_3 ;
  wire \spki_reg[23]_i_7_n_4 ;
  wire \spki_reg[23]_i_7_n_5 ;
  wire \spki_reg[23]_i_7_n_6 ;
  wire \spki_reg[23]_i_7_n_7 ;
  wire \spki_reg[23]_i_8_n_0 ;
  wire \spki_reg[23]_i_8_n_1 ;
  wire \spki_reg[23]_i_8_n_2 ;
  wire \spki_reg[23]_i_8_n_3 ;
  wire \spki_reg[23]_i_8_n_4 ;
  wire \spki_reg[23]_i_8_n_5 ;
  wire \spki_reg[23]_i_8_n_6 ;
  wire \spki_reg[23]_i_8_n_7 ;
  wire \spki_reg[27]_i_2_n_0 ;
  wire \spki_reg[27]_i_2_n_1 ;
  wire \spki_reg[27]_i_2_n_2 ;
  wire \spki_reg[27]_i_2_n_3 ;
  wire \spki_reg[27]_i_7_n_0 ;
  wire \spki_reg[27]_i_7_n_1 ;
  wire \spki_reg[27]_i_7_n_2 ;
  wire \spki_reg[27]_i_7_n_3 ;
  wire \spki_reg[27]_i_7_n_4 ;
  wire \spki_reg[27]_i_7_n_5 ;
  wire \spki_reg[27]_i_7_n_6 ;
  wire \spki_reg[27]_i_7_n_7 ;
  wire \spki_reg[27]_i_8_n_0 ;
  wire \spki_reg[27]_i_8_n_1 ;
  wire \spki_reg[27]_i_8_n_2 ;
  wire \spki_reg[27]_i_8_n_3 ;
  wire \spki_reg[27]_i_8_n_4 ;
  wire \spki_reg[27]_i_8_n_5 ;
  wire \spki_reg[27]_i_8_n_6 ;
  wire \spki_reg[27]_i_8_n_7 ;
  wire \spki_reg[31]_i_10_n_0 ;
  wire \spki_reg[31]_i_10_n_1 ;
  wire \spki_reg[31]_i_10_n_2 ;
  wire \spki_reg[31]_i_10_n_3 ;
  wire \spki_reg[31]_i_10_n_4 ;
  wire \spki_reg[31]_i_10_n_5 ;
  wire \spki_reg[31]_i_10_n_6 ;
  wire \spki_reg[31]_i_10_n_7 ;
  wire \spki_reg[31]_i_11_n_0 ;
  wire \spki_reg[31]_i_11_n_1 ;
  wire \spki_reg[31]_i_11_n_2 ;
  wire \spki_reg[31]_i_11_n_3 ;
  wire \spki_reg[31]_i_11_n_4 ;
  wire \spki_reg[31]_i_11_n_5 ;
  wire \spki_reg[31]_i_11_n_6 ;
  wire \spki_reg[31]_i_11_n_7 ;
  wire \spki_reg[31]_i_3_n_1 ;
  wire \spki_reg[31]_i_3_n_2 ;
  wire \spki_reg[31]_i_3_n_3 ;
  wire \spki_reg[31]_i_8_n_3 ;
  wire \spki_reg[31]_i_9_n_3 ;
  wire \spki_reg[3]_i_2_n_0 ;
  wire \spki_reg[3]_i_2_n_1 ;
  wire \spki_reg[3]_i_2_n_2 ;
  wire \spki_reg[3]_i_2_n_3 ;
  wire \spki_reg[3]_i_7_n_0 ;
  wire \spki_reg[3]_i_7_n_1 ;
  wire \spki_reg[3]_i_7_n_2 ;
  wire \spki_reg[3]_i_7_n_3 ;
  wire \spki_reg[3]_i_7_n_4 ;
  wire \spki_reg[3]_i_8_n_0 ;
  wire \spki_reg[3]_i_8_n_1 ;
  wire \spki_reg[3]_i_8_n_2 ;
  wire \spki_reg[3]_i_8_n_3 ;
  wire \spki_reg[3]_i_8_n_4 ;
  wire \spki_reg[7]_i_2_n_0 ;
  wire \spki_reg[7]_i_2_n_1 ;
  wire \spki_reg[7]_i_2_n_2 ;
  wire \spki_reg[7]_i_2_n_3 ;
  wire \spki_reg[7]_i_7_n_0 ;
  wire \spki_reg[7]_i_7_n_1 ;
  wire \spki_reg[7]_i_7_n_2 ;
  wire \spki_reg[7]_i_7_n_3 ;
  wire \spki_reg[7]_i_7_n_4 ;
  wire \spki_reg[7]_i_7_n_5 ;
  wire \spki_reg[7]_i_7_n_6 ;
  wire \spki_reg[7]_i_7_n_7 ;
  wire \spki_reg[7]_i_8_n_0 ;
  wire \spki_reg[7]_i_8_n_1 ;
  wire \spki_reg[7]_i_8_n_2 ;
  wire \spki_reg[7]_i_8_n_3 ;
  wire \spki_reg[7]_i_8_n_4 ;
  wire \spki_reg[7]_i_8_n_5 ;
  wire \spki_reg[7]_i_8_n_6 ;
  wire \spki_reg[7]_i_8_n_7 ;
  wire \spki_reg_n_0_[0] ;
  wire \spki_reg_n_0_[10] ;
  wire \spki_reg_n_0_[11] ;
  wire \spki_reg_n_0_[12] ;
  wire \spki_reg_n_0_[13] ;
  wire \spki_reg_n_0_[14] ;
  wire \spki_reg_n_0_[15] ;
  wire \spki_reg_n_0_[16] ;
  wire \spki_reg_n_0_[17] ;
  wire \spki_reg_n_0_[18] ;
  wire \spki_reg_n_0_[19] ;
  wire \spki_reg_n_0_[1] ;
  wire \spki_reg_n_0_[20] ;
  wire \spki_reg_n_0_[21] ;
  wire \spki_reg_n_0_[22] ;
  wire \spki_reg_n_0_[23] ;
  wire \spki_reg_n_0_[24] ;
  wire \spki_reg_n_0_[25] ;
  wire \spki_reg_n_0_[26] ;
  wire \spki_reg_n_0_[27] ;
  wire \spki_reg_n_0_[28] ;
  wire \spki_reg_n_0_[29] ;
  wire \spki_reg_n_0_[2] ;
  wire \spki_reg_n_0_[30] ;
  wire \spki_reg_n_0_[31] ;
  wire \spki_reg_n_0_[3] ;
  wire \spki_reg_n_0_[4] ;
  wire \spki_reg_n_0_[5] ;
  wire \spki_reg_n_0_[6] ;
  wire \spki_reg_n_0_[7] ;
  wire \spki_reg_n_0_[8] ;
  wire \spki_reg_n_0_[9] ;
  wire state1;
  wire state210_in;
  wire [31:30]threshold;
  wire [31:2]threshold_delta;
  wire [31:0]timeout;
  wire [15:0]width_qrs;
  wire [0:0]width_run;
  wire \width_run[0]_i_15_n_0 ;
  wire \width_run[0]_i_16_n_0 ;
  wire \width_run[0]_i_26_n_0 ;
  wire \width_run[0]_i_5_n_0 ;
  wire \width_run[0]_i_6_n_0 ;
  wire [15:0]width_run_reg;
  wire \width_run_reg[0]_0 ;
  wire \width_run_reg[0]_i_3_n_0 ;
  wire \width_run_reg[0]_i_3_n_1 ;
  wire \width_run_reg[0]_i_3_n_2 ;
  wire \width_run_reg[0]_i_3_n_3 ;
  wire \width_run_reg[0]_i_3_n_4 ;
  wire \width_run_reg[0]_i_3_n_5 ;
  wire \width_run_reg[0]_i_3_n_6 ;
  wire \width_run_reg[0]_i_3_n_7 ;
  wire \width_run_reg[12]_i_1_n_1 ;
  wire \width_run_reg[12]_i_1_n_2 ;
  wire \width_run_reg[12]_i_1_n_3 ;
  wire \width_run_reg[12]_i_1_n_4 ;
  wire \width_run_reg[12]_i_1_n_5 ;
  wire \width_run_reg[12]_i_1_n_6 ;
  wire \width_run_reg[12]_i_1_n_7 ;
  wire \width_run_reg[4]_i_1_n_0 ;
  wire \width_run_reg[4]_i_1_n_1 ;
  wire \width_run_reg[4]_i_1_n_2 ;
  wire \width_run_reg[4]_i_1_n_3 ;
  wire \width_run_reg[4]_i_1_n_4 ;
  wire \width_run_reg[4]_i_1_n_5 ;
  wire \width_run_reg[4]_i_1_n_6 ;
  wire \width_run_reg[4]_i_1_n_7 ;
  wire \width_run_reg[8]_i_1_n_0 ;
  wire \width_run_reg[8]_i_1_n_1 ;
  wire \width_run_reg[8]_i_1_n_2 ;
  wire \width_run_reg[8]_i_1_n_3 ;
  wire \width_run_reg[8]_i_1_n_4 ;
  wire \width_run_reg[8]_i_1_n_5 ;
  wire \width_run_reg[8]_i_1_n_6 ;
  wire \width_run_reg[8]_i_1_n_7 ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_109_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_118_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_144_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_162_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_21_O_UNCONNECTED ;
  wire [3:3]\NLW_FSM_onehot_state_reg[1]_i_22_CO_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_27_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_39_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_52_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_62_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_77_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_8_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_onehot_state_reg[1]_i_90_O_UNCONNECTED ;
  wire [1:0]\NLW_candidate_reg[29]_i_137_O_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_14_O_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_21_O_UNCONNECTED ;
  wire [3:3]\NLW_candidate_reg[29]_i_30_CO_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_32_O_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_41_O_UNCONNECTED ;
  wire [3:3]\NLW_candidate_reg[29]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_6_O_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_60_O_UNCONNECTED ;
  wire [3:1]\NLW_candidate_reg[29]_i_87_CO_UNCONNECTED ;
  wire [3:0]\NLW_candidate_reg[29]_i_87_O_UNCONNECTED ;
  wire [3:2]\NLW_elapsed_reg[31]_i_8_CO_UNCONNECTED ;
  wire [3:3]\NLW_elapsed_reg[31]_i_8_O_UNCONNECTED ;
  wire [3:3]\NLW_learn_count_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_13_O_UNCONNECTED ;
  wire [3:1]\NLW_npki_reg[31]_i_20_CO_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_20_O_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_25_O_UNCONNECTED ;
  wire [3:3]\NLW_npki_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_3_O_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_34_O_UNCONNECTED ;
  wire [3:3]\NLW_npki_reg[31]_i_4_CO_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_44_O_UNCONNECTED ;
  wire [3:3]\NLW_npki_reg[31]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_53_O_UNCONNECTED ;
  wire [3:0]\NLW_npki_reg[31]_i_6_O_UNCONNECTED ;
  wire [2:0]\NLW_npki_reg[3]_i_7_O_UNCONNECTED ;
  wire [3:3]\NLW_rr_avg_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_spki_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:1]\NLW_spki_reg[31]_i_8_CO_UNCONNECTED ;
  wire [3:0]\NLW_spki_reg[31]_i_8_O_UNCONNECTED ;
  wire [3:1]\NLW_spki_reg[31]_i_9_CO_UNCONNECTED ;
  wire [3:0]\NLW_spki_reg[31]_i_9_O_UNCONNECTED ;
  wire [2:0]\NLW_spki_reg[3]_i_7_O_UNCONNECTED ;
  wire [2:0]\NLW_spki_reg[3]_i_8_O_UNCONNECTED ;
  wire [3:3]\NLW_width_run_reg[12]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h0F0BFF000B0BFF00)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(state1),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(learn_max),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .I4(p_1_in__0[0]),
        .I5(\FSM_onehot_state[0]_i_2_n_0 ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \FSM_onehot_state[0]_i_2 
       (.I0(\FSM_onehot_state[1]_i_10_n_0 ),
        .I1(\FSM_onehot_state[1]_i_15_n_0 ),
        .I2(\FSM_onehot_state[0]_i_3_n_0 ),
        .I3(\FSM_onehot_state[0]_i_4_n_0 ),
        .I4(\FSM_onehot_state[1]_i_12_n_0 ),
        .I5(\FSM_onehot_state[1]_i_13_n_0 ),
        .O(\FSM_onehot_state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEFEA)) 
    \FSM_onehot_state[0]_i_3 
       (.I0(next_elapsed[8]),
        .I1(\elapsed_reg_n_0_[7] ),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(next_elapsed0[7]),
        .I4(next_elapsed[12]),
        .I5(next_elapsed[9]),
        .O(\FSM_onehot_state[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEFEE)) 
    \FSM_onehot_state[0]_i_4 
       (.I0(next_elapsed[18]),
        .I1(\elapsed_reg_n_0_[19] ),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(next_elapsed0[19]),
        .I4(next_elapsed[17]),
        .I5(next_elapsed[20]),
        .O(\FSM_onehot_state[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF4F4F4FFF4F4F000)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(state1),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(learn_max),
        .I3(p_1_in__0[0]),
        .I4(\FSM_onehot_state[1]_i_4_n_0 ),
        .I5(p_1_in),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h10111010FFFFFFFF)) 
    \FSM_onehot_state[1]_i_10 
       (.I0(next_elapsed[4]),
        .I1(next_elapsed[5]),
        .I2(\FSM_onehot_state[1]_i_28_n_0 ),
        .I3(\FSM_onehot_state[1]_i_29_n_0 ),
        .I4(\FSM_onehot_state[1]_i_30_n_0 ),
        .I5(\FSM_onehot_state[1]_i_31_n_0 ),
        .O(\FSM_onehot_state[1]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    \FSM_onehot_state[1]_i_100 
       (.I0(\FSM_onehot_state[1]_i_96_n_0 ),
        .I1(rr_avg__0[23]),
        .I2(rr_avg__0[25]),
        .I3(rr_avg__0[21]),
        .I4(rr_avg__0[28]),
        .I5(\FSM_onehot_state[1]_i_107_n_0 ),
        .O(\FSM_onehot_state[1]_i_100_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_101 
       (.I0(\FSM_onehot_state[1]_i_97_n_0 ),
        .I1(rr_avg__0[20]),
        .I2(rr_avg__0[22]),
        .I3(rr_avg__0[24]),
        .I4(rr_avg__0[27]),
        .I5(\FSM_onehot_state[1]_i_132_n_0 ),
        .O(\FSM_onehot_state[1]_i_101_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \FSM_onehot_state[1]_i_102 
       (.I0(\FSM_onehot_state[1]_i_98_n_0 ),
        .I1(rr_avg__0[26]),
        .I2(rr_avg__0[20]),
        .I3(rr_avg__0[22]),
        .I4(rr_avg__0[24]),
        .I5(\FSM_onehot_state[1]_i_133_n_0 ),
        .O(\FSM_onehot_state[1]_i_102_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \FSM_onehot_state[1]_i_103 
       (.I0(\FSM_onehot_state[1]_i_99_n_0 ),
        .I1(rr_avg__0[25]),
        .I2(rr_avg__0[19]),
        .I3(rr_avg__0[21]),
        .I4(rr_avg__0[23]),
        .I5(\FSM_onehot_state[1]_i_134_n_0 ),
        .O(\FSM_onehot_state[1]_i_103_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_104 
       (.I0(rr_avg__0[25]),
        .I1(rr_avg__0[29]),
        .I2(rr_avg__0[27]),
        .O(\FSM_onehot_state[1]_i_104_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \FSM_onehot_state[1]_i_105 
       (.I0(rr_avg__0[23]),
        .I1(rr_avg__0[25]),
        .I2(rr_avg__0[27]),
        .O(\FSM_onehot_state[1]_i_105_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_106 
       (.I0(rr_avg__0[24]),
        .I1(rr_avg__0[26]),
        .I2(rr_avg__0[22]),
        .O(\FSM_onehot_state[1]_i_106_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_107 
       (.I0(rr_avg__0[22]),
        .I1(rr_avg__0[26]),
        .I2(rr_avg__0[24]),
        .O(\FSM_onehot_state[1]_i_107_n_0 ));
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_108 
       (.I0(rr_avg__0[27]),
        .I1(rr_avg__0[29]),
        .I2(rr_avg__0[25]),
        .O(\FSM_onehot_state[1]_i_108_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_onehot_state[1]_i_11 
       (.I0(\FSM_onehot_state[1]_i_32_n_0 ),
        .I1(\FSM_onehot_state[1]_i_33_n_0 ),
        .I2(\FSM_onehot_state[1]_i_34_n_0 ),
        .I3(\FSM_onehot_state[1]_i_35_n_0 ),
        .I4(\FSM_onehot_state[1]_i_36_n_0 ),
        .I5(\FSM_onehot_state[1]_i_37_n_0 ),
        .O(\FSM_onehot_state[1]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_110 
       (.I0(Q[15]),
        .I1(\npki_reg[30]_0 [15]),
        .I2(Q[14]),
        .I3(\npki_reg[30]_0 [14]),
        .O(\FSM_onehot_state[1]_i_110_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_111 
       (.I0(Q[13]),
        .I1(\npki_reg[30]_0 [13]),
        .I2(Q[12]),
        .I3(\npki_reg[30]_0 [12]),
        .O(\FSM_onehot_state[1]_i_111_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_112 
       (.I0(Q[11]),
        .I1(\npki_reg[30]_0 [11]),
        .I2(Q[10]),
        .I3(\npki_reg[30]_0 [10]),
        .O(\FSM_onehot_state[1]_i_112_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_113 
       (.I0(Q[9]),
        .I1(\npki_reg[30]_0 [9]),
        .I2(Q[8]),
        .I3(\npki_reg[30]_0 [8]),
        .O(\FSM_onehot_state[1]_i_113_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_114 
       (.I0(\npki_reg[30]_0 [15]),
        .I1(Q[15]),
        .I2(\npki_reg[30]_0 [14]),
        .I3(Q[14]),
        .O(\FSM_onehot_state[1]_i_114_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_115 
       (.I0(\npki_reg[30]_0 [13]),
        .I1(Q[13]),
        .I2(\npki_reg[30]_0 [12]),
        .I3(Q[12]),
        .O(\FSM_onehot_state[1]_i_115_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_116 
       (.I0(\npki_reg[30]_0 [11]),
        .I1(Q[11]),
        .I2(\npki_reg[30]_0 [10]),
        .I3(Q[10]),
        .O(\FSM_onehot_state[1]_i_116_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_117 
       (.I0(\npki_reg[30]_0 [9]),
        .I1(Q[9]),
        .I2(\npki_reg[30]_0 [8]),
        .I3(Q[8]),
        .O(\FSM_onehot_state[1]_i_117_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_onehot_state[1]_i_12 
       (.I0(next_elapsed[24]),
        .I1(next_elapsed[21]),
        .I2(next_elapsed[22]),
        .I3(next_elapsed[23]),
        .I4(\FSM_onehot_state[1]_i_38_n_0 ),
        .I5(next_elapsed[30]),
        .O(\FSM_onehot_state[1]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_120 
       (.I0(timeout[15]),
        .I1(next_elapsed0[15]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[15] ),
        .O(\FSM_onehot_state[1]_i_120_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_121 
       (.I0(timeout[14]),
        .I1(next_elapsed0[14]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[14] ),
        .O(\FSM_onehot_state[1]_i_121_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_122 
       (.I0(timeout[13]),
        .I1(next_elapsed0[13]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[13] ),
        .O(\FSM_onehot_state[1]_i_122_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_123 
       (.I0(timeout[12]),
        .I1(next_elapsed0[12]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[12] ),
        .O(\FSM_onehot_state[1]_i_123_n_0 ));
  LUT5 #(
    .INIT(32'hD4DD44D4)) 
    \FSM_onehot_state[1]_i_124 
       (.I0(\FSM_onehot_state[1]_i_158_n_0 ),
        .I1(rr_avg__0[23]),
        .I2(rr_avg__0[16]),
        .I3(rr_avg__0[18]),
        .I4(rr_avg__0[20]),
        .O(\FSM_onehot_state[1]_i_124_n_0 ));
  LUT5 #(
    .INIT(32'h8EE8E88E)) 
    \FSM_onehot_state[1]_i_125 
       (.I0(\FSM_onehot_state[1]_i_159_n_0 ),
        .I1(rr_avg__0[22]),
        .I2(rr_avg__0[20]),
        .I3(rr_avg__0[18]),
        .I4(rr_avg__0[16]),
        .O(\FSM_onehot_state[1]_i_125_n_0 ));
  LUT5 #(
    .INIT(32'h2BB2B22B)) 
    \FSM_onehot_state[1]_i_126 
       (.I0(rr_avg__0[21]),
        .I1(\FSM_onehot_state[1]_i_160_n_0 ),
        .I2(rr_avg__0[19]),
        .I3(rr_avg__0[17]),
        .I4(rr_avg__0[15]),
        .O(\FSM_onehot_state[1]_i_126_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \FSM_onehot_state[1]_i_127 
       (.I0(rr_avg__0[15]),
        .I1(rr_avg__0[17]),
        .I2(rr_avg__0[13]),
        .I3(rr_avg__0[20]),
        .I4(\FSM_onehot_state[1]_i_161_n_0 ),
        .O(\FSM_onehot_state[1]_i_127_n_0 ));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    \FSM_onehot_state[1]_i_128 
       (.I0(\FSM_onehot_state[1]_i_124_n_0 ),
        .I1(rr_avg__0[19]),
        .I2(rr_avg__0[21]),
        .I3(rr_avg__0[17]),
        .I4(rr_avg__0[24]),
        .I5(\FSM_onehot_state[1]_i_135_n_0 ),
        .O(\FSM_onehot_state[1]_i_128_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_129 
       (.I0(\FSM_onehot_state[1]_i_125_n_0 ),
        .I1(rr_avg__0[16]),
        .I2(rr_avg__0[18]),
        .I3(rr_avg__0[20]),
        .I4(rr_avg__0[23]),
        .I5(\FSM_onehot_state[1]_i_158_n_0 ),
        .O(\FSM_onehot_state[1]_i_129_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_onehot_state[1]_i_13 
       (.I0(next_elapsed[13]),
        .I1(next_elapsed[16]),
        .I2(next_elapsed[15]),
        .I3(next_elapsed[14]),
        .I4(next_elapsed[10]),
        .I5(next_elapsed[11]),
        .O(\FSM_onehot_state[1]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \FSM_onehot_state[1]_i_130 
       (.I0(\FSM_onehot_state[1]_i_126_n_0 ),
        .I1(rr_avg__0[22]),
        .I2(rr_avg__0[16]),
        .I3(rr_avg__0[18]),
        .I4(rr_avg__0[20]),
        .I5(\FSM_onehot_state[1]_i_159_n_0 ),
        .O(\FSM_onehot_state[1]_i_130_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \FSM_onehot_state[1]_i_131 
       (.I0(\FSM_onehot_state[1]_i_127_n_0 ),
        .I1(rr_avg__0[21]),
        .I2(rr_avg__0[15]),
        .I3(rr_avg__0[17]),
        .I4(rr_avg__0[19]),
        .I5(\FSM_onehot_state[1]_i_160_n_0 ),
        .O(\FSM_onehot_state[1]_i_131_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_132 
       (.I0(rr_avg__0[21]),
        .I1(rr_avg__0[25]),
        .I2(rr_avg__0[23]),
        .O(\FSM_onehot_state[1]_i_132_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \FSM_onehot_state[1]_i_133 
       (.I0(rr_avg__0[19]),
        .I1(rr_avg__0[21]),
        .I2(rr_avg__0[23]),
        .O(\FSM_onehot_state[1]_i_133_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_134 
       (.I0(rr_avg__0[20]),
        .I1(rr_avg__0[22]),
        .I2(rr_avg__0[18]),
        .O(\FSM_onehot_state[1]_i_134_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_135 
       (.I0(rr_avg__0[18]),
        .I1(rr_avg__0[22]),
        .I2(rr_avg__0[20]),
        .O(\FSM_onehot_state[1]_i_135_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_136 
       (.I0(Q[7]),
        .I1(\npki_reg[30]_0 [7]),
        .I2(Q[6]),
        .I3(\npki_reg[30]_0 [6]),
        .O(\FSM_onehot_state[1]_i_136_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_137 
       (.I0(Q[5]),
        .I1(\npki_reg[30]_0 [5]),
        .I2(Q[4]),
        .I3(\npki_reg[30]_0 [4]),
        .O(\FSM_onehot_state[1]_i_137_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_138 
       (.I0(Q[3]),
        .I1(\npki_reg[30]_0 [3]),
        .I2(Q[2]),
        .I3(\npki_reg[30]_0 [2]),
        .O(\FSM_onehot_state[1]_i_138_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_139 
       (.I0(Q[1]),
        .I1(\npki_reg[30]_0 [1]),
        .I2(Q[0]),
        .I3(\npki_reg[30]_0 [0]),
        .O(\FSM_onehot_state[1]_i_139_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_onehot_state[1]_i_14 
       (.I0(next_elapsed[20]),
        .I1(next_elapsed[17]),
        .I2(next_elapsed[19]),
        .I3(next_elapsed[18]),
        .I4(\FSM_onehot_state[1]_i_35_n_0 ),
        .I5(\FSM_onehot_state[1]_i_34_n_0 ),
        .O(\FSM_onehot_state[1]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_140 
       (.I0(\npki_reg[30]_0 [7]),
        .I1(Q[7]),
        .I2(\npki_reg[30]_0 [6]),
        .I3(Q[6]),
        .O(\FSM_onehot_state[1]_i_140_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_141 
       (.I0(\npki_reg[30]_0 [5]),
        .I1(Q[5]),
        .I2(\npki_reg[30]_0 [4]),
        .I3(Q[4]),
        .O(\FSM_onehot_state[1]_i_141_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_142 
       (.I0(\npki_reg[30]_0 [3]),
        .I1(Q[3]),
        .I2(\npki_reg[30]_0 [2]),
        .I3(Q[2]),
        .O(\FSM_onehot_state[1]_i_142_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_143 
       (.I0(\npki_reg[30]_0 [1]),
        .I1(Q[1]),
        .I2(\npki_reg[30]_0 [0]),
        .I3(Q[0]),
        .O(\FSM_onehot_state[1]_i_143_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_146 
       (.I0(timeout[11]),
        .I1(next_elapsed0[11]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[11] ),
        .O(\FSM_onehot_state[1]_i_146_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_147 
       (.I0(timeout[10]),
        .I1(next_elapsed0[10]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[10] ),
        .O(\FSM_onehot_state[1]_i_147_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_148 
       (.I0(timeout[9]),
        .I1(next_elapsed0[9]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[9] ),
        .O(\FSM_onehot_state[1]_i_148_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_149 
       (.I0(timeout[8]),
        .I1(next_elapsed0[8]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[8] ),
        .O(\FSM_onehot_state[1]_i_149_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEFEE)) 
    \FSM_onehot_state[1]_i_15 
       (.I0(next_elapsed[27]),
        .I1(\elapsed_reg_n_0_[26] ),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(next_elapsed0[26]),
        .I4(next_elapsed[28]),
        .I5(next_elapsed[25]),
        .O(\FSM_onehot_state[1]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hD4DD44D4)) 
    \FSM_onehot_state[1]_i_150 
       (.I0(\FSM_onehot_state[1]_i_176_n_0 ),
        .I1(rr_avg__0[19]),
        .I2(rr_avg__0[12]),
        .I3(rr_avg__0[14]),
        .I4(rr_avg__0[16]),
        .O(\FSM_onehot_state[1]_i_150_n_0 ));
  LUT5 #(
    .INIT(32'h8EE8E88E)) 
    \FSM_onehot_state[1]_i_151 
       (.I0(\FSM_onehot_state[1]_i_177_n_0 ),
        .I1(rr_avg__0[18]),
        .I2(rr_avg__0[16]),
        .I3(rr_avg__0[14]),
        .I4(rr_avg__0[12]),
        .O(\FSM_onehot_state[1]_i_151_n_0 ));
  LUT5 #(
    .INIT(32'h2BB2B22B)) 
    \FSM_onehot_state[1]_i_152 
       (.I0(rr_avg__0[17]),
        .I1(\FSM_onehot_state[1]_i_178_n_0 ),
        .I2(rr_avg__0[15]),
        .I3(rr_avg__0[13]),
        .I4(rr_avg__0[11]),
        .O(\FSM_onehot_state[1]_i_152_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \FSM_onehot_state[1]_i_153 
       (.I0(rr_avg__0[11]),
        .I1(rr_avg__0[13]),
        .I2(rr_avg__0[9]),
        .I3(rr_avg__0[16]),
        .I4(\FSM_onehot_state[1]_i_179_n_0 ),
        .O(\FSM_onehot_state[1]_i_153_n_0 ));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    \FSM_onehot_state[1]_i_154 
       (.I0(\FSM_onehot_state[1]_i_150_n_0 ),
        .I1(rr_avg__0[15]),
        .I2(rr_avg__0[17]),
        .I3(rr_avg__0[13]),
        .I4(rr_avg__0[20]),
        .I5(\FSM_onehot_state[1]_i_161_n_0 ),
        .O(\FSM_onehot_state[1]_i_154_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_155 
       (.I0(\FSM_onehot_state[1]_i_151_n_0 ),
        .I1(rr_avg__0[12]),
        .I2(rr_avg__0[14]),
        .I3(rr_avg__0[16]),
        .I4(rr_avg__0[19]),
        .I5(\FSM_onehot_state[1]_i_176_n_0 ),
        .O(\FSM_onehot_state[1]_i_155_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \FSM_onehot_state[1]_i_156 
       (.I0(\FSM_onehot_state[1]_i_152_n_0 ),
        .I1(rr_avg__0[18]),
        .I2(rr_avg__0[12]),
        .I3(rr_avg__0[14]),
        .I4(rr_avg__0[16]),
        .I5(\FSM_onehot_state[1]_i_177_n_0 ),
        .O(\FSM_onehot_state[1]_i_156_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \FSM_onehot_state[1]_i_157 
       (.I0(\FSM_onehot_state[1]_i_153_n_0 ),
        .I1(rr_avg__0[17]),
        .I2(rr_avg__0[11]),
        .I3(rr_avg__0[13]),
        .I4(rr_avg__0[15]),
        .I5(\FSM_onehot_state[1]_i_178_n_0 ),
        .O(\FSM_onehot_state[1]_i_157_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_158 
       (.I0(rr_avg__0[17]),
        .I1(rr_avg__0[21]),
        .I2(rr_avg__0[19]),
        .O(\FSM_onehot_state[1]_i_158_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \FSM_onehot_state[1]_i_159 
       (.I0(rr_avg__0[15]),
        .I1(rr_avg__0[17]),
        .I2(rr_avg__0[19]),
        .O(\FSM_onehot_state[1]_i_159_n_0 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_onehot_state[1]_i_16 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_reg[2]_0 ),
        .I2(\prev1_reg[29]_0 ),
        .O(\FSM_onehot_state[1]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_160 
       (.I0(rr_avg__0[16]),
        .I1(rr_avg__0[18]),
        .I2(rr_avg__0[14]),
        .O(\FSM_onehot_state[1]_i_160_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_161 
       (.I0(rr_avg__0[14]),
        .I1(rr_avg__0[18]),
        .I2(rr_avg__0[16]),
        .O(\FSM_onehot_state[1]_i_161_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_164 
       (.I0(timeout[7]),
        .I1(next_elapsed0[7]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[7] ),
        .O(\FSM_onehot_state[1]_i_164_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_165 
       (.I0(timeout[6]),
        .I1(next_elapsed0[6]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[6] ),
        .O(\FSM_onehot_state[1]_i_165_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_166 
       (.I0(timeout[5]),
        .I1(next_elapsed0[5]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[5] ),
        .O(\FSM_onehot_state[1]_i_166_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_167 
       (.I0(timeout[4]),
        .I1(next_elapsed0[4]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[4] ),
        .O(\FSM_onehot_state[1]_i_167_n_0 ));
  LUT5 #(
    .INIT(32'hD4DD44D4)) 
    \FSM_onehot_state[1]_i_168 
       (.I0(\FSM_onehot_state[1]_i_193_n_0 ),
        .I1(rr_avg__0[15]),
        .I2(rr_avg__0[8]),
        .I3(rr_avg__0[10]),
        .I4(rr_avg__0[12]),
        .O(\FSM_onehot_state[1]_i_168_n_0 ));
  LUT5 #(
    .INIT(32'h8EE8E88E)) 
    \FSM_onehot_state[1]_i_169 
       (.I0(\FSM_onehot_state[1]_i_194_n_0 ),
        .I1(rr_avg__0[14]),
        .I2(rr_avg__0[12]),
        .I3(rr_avg__0[10]),
        .I4(rr_avg__0[8]),
        .O(\FSM_onehot_state[1]_i_169_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[1]_i_17 
       (.I0(\candidate_reg_n_0_[5] ),
        .I1(\candidate_reg_n_0_[4] ),
        .I2(\candidate_reg_n_0_[7] ),
        .I3(\candidate_reg_n_0_[6] ),
        .O(\FSM_onehot_state[1]_i_17_n_0 ));
  LUT5 #(
    .INIT(32'h6900FF69)) 
    \FSM_onehot_state[1]_i_170 
       (.I0(rr_avg__0[11]),
        .I1(rr_avg__0[9]),
        .I2(rr_avg__0[7]),
        .I3(rr_avg__0[13]),
        .I4(\FSM_onehot_state[1]_i_195_n_0 ),
        .O(\FSM_onehot_state[1]_i_170_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \FSM_onehot_state[1]_i_171 
       (.I0(rr_avg__0[7]),
        .I1(rr_avg__0[9]),
        .I2(rr_avg__0[5]),
        .I3(rr_avg__0[12]),
        .I4(\FSM_onehot_state[1]_i_196_n_0 ),
        .O(\FSM_onehot_state[1]_i_171_n_0 ));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    \FSM_onehot_state[1]_i_172 
       (.I0(\FSM_onehot_state[1]_i_168_n_0 ),
        .I1(rr_avg__0[11]),
        .I2(rr_avg__0[13]),
        .I3(rr_avg__0[9]),
        .I4(rr_avg__0[16]),
        .I5(\FSM_onehot_state[1]_i_179_n_0 ),
        .O(\FSM_onehot_state[1]_i_172_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_173 
       (.I0(\FSM_onehot_state[1]_i_169_n_0 ),
        .I1(rr_avg__0[8]),
        .I2(rr_avg__0[10]),
        .I3(rr_avg__0[12]),
        .I4(rr_avg__0[15]),
        .I5(\FSM_onehot_state[1]_i_193_n_0 ),
        .O(\FSM_onehot_state[1]_i_173_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \FSM_onehot_state[1]_i_174 
       (.I0(\FSM_onehot_state[1]_i_170_n_0 ),
        .I1(rr_avg__0[14]),
        .I2(rr_avg__0[8]),
        .I3(rr_avg__0[10]),
        .I4(rr_avg__0[12]),
        .I5(\FSM_onehot_state[1]_i_194_n_0 ),
        .O(\FSM_onehot_state[1]_i_174_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \FSM_onehot_state[1]_i_175 
       (.I0(\FSM_onehot_state[1]_i_171_n_0 ),
        .I1(rr_avg__0[13]),
        .I2(rr_avg__0[7]),
        .I3(rr_avg__0[9]),
        .I4(rr_avg__0[11]),
        .I5(\FSM_onehot_state[1]_i_195_n_0 ),
        .O(\FSM_onehot_state[1]_i_175_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_176 
       (.I0(rr_avg__0[13]),
        .I1(rr_avg__0[17]),
        .I2(rr_avg__0[15]),
        .O(\FSM_onehot_state[1]_i_176_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \FSM_onehot_state[1]_i_177 
       (.I0(rr_avg__0[11]),
        .I1(rr_avg__0[13]),
        .I2(rr_avg__0[15]),
        .O(\FSM_onehot_state[1]_i_177_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_178 
       (.I0(rr_avg__0[12]),
        .I1(rr_avg__0[14]),
        .I2(rr_avg__0[10]),
        .O(\FSM_onehot_state[1]_i_178_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_179 
       (.I0(rr_avg__0[10]),
        .I1(rr_avg__0[14]),
        .I2(rr_avg__0[12]),
        .O(\FSM_onehot_state[1]_i_179_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[1]_i_18 
       (.I0(\candidate_reg_n_0_[13] ),
        .I1(\candidate_reg_n_0_[12] ),
        .I2(\candidate_reg_n_0_[15] ),
        .I3(\candidate_reg_n_0_[14] ),
        .O(\FSM_onehot_state[1]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h9A95)) 
    \FSM_onehot_state[1]_i_181 
       (.I0(timeout[3]),
        .I1(\elapsed_reg_n_0_[3] ),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(next_elapsed0[3]),
        .O(\FSM_onehot_state[1]_i_181_n_0 ));
  LUT4 #(
    .INIT(16'h9A95)) 
    \FSM_onehot_state[1]_i_182 
       (.I0(timeout[2]),
        .I1(\elapsed_reg_n_0_[2] ),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(next_elapsed0[2]),
        .O(\FSM_onehot_state[1]_i_182_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \FSM_onehot_state[1]_i_183 
       (.I0(timeout[1]),
        .I1(next_elapsed0[1]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_183_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_184 
       (.I0(timeout[0]),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(\elapsed_reg_n_0_[0] ),
        .O(\FSM_onehot_state[1]_i_184_n_0 ));
  LUT5 #(
    .INIT(32'hD4DD44D4)) 
    \FSM_onehot_state[1]_i_185 
       (.I0(\FSM_onehot_state[1]_i_205_n_0 ),
        .I1(rr_avg__0[11]),
        .I2(rr_avg__0[4]),
        .I3(rr_avg__0[6]),
        .I4(rr_avg__0[8]),
        .O(\FSM_onehot_state[1]_i_185_n_0 ));
  LUT5 #(
    .INIT(32'hFF696900)) 
    \FSM_onehot_state[1]_i_186 
       (.I0(rr_avg__0[8]),
        .I1(rr_avg__0[6]),
        .I2(rr_avg__0[4]),
        .I3(rr_avg__0[10]),
        .I4(\FSM_onehot_state[1]_i_206_n_0 ),
        .O(\FSM_onehot_state[1]_i_186_n_0 ));
  LUT5 #(
    .INIT(32'h6900FF69)) 
    \FSM_onehot_state[1]_i_187 
       (.I0(rr_avg__0[7]),
        .I1(rr_avg__0[5]),
        .I2(rr_avg__0[3]),
        .I3(rr_avg__0[9]),
        .I4(\FSM_onehot_state[1]_i_207_n_0 ),
        .O(\FSM_onehot_state[1]_i_187_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \FSM_onehot_state[1]_i_188 
       (.I0(rr_avg__0[3]),
        .I1(rr_avg__0[5]),
        .I2(rr_avg__0[1]),
        .I3(rr_avg__0[8]),
        .I4(\FSM_onehot_state[1]_i_208_n_0 ),
        .O(\FSM_onehot_state[1]_i_188_n_0 ));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    \FSM_onehot_state[1]_i_189 
       (.I0(\FSM_onehot_state[1]_i_185_n_0 ),
        .I1(rr_avg__0[7]),
        .I2(rr_avg__0[9]),
        .I3(rr_avg__0[5]),
        .I4(rr_avg__0[12]),
        .I5(\FSM_onehot_state[1]_i_196_n_0 ),
        .O(\FSM_onehot_state[1]_i_189_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_onehot_state[1]_i_19 
       (.I0(\candidate_reg_n_0_[16] ),
        .I1(\candidate_reg_n_0_[19] ),
        .I2(\candidate_reg_n_0_[17] ),
        .I3(\candidate_reg_n_0_[18] ),
        .I4(\candidate_reg_n_0_[23] ),
        .I5(\candidate_reg_n_0_[20] ),
        .O(\FSM_onehot_state[1]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_190 
       (.I0(\FSM_onehot_state[1]_i_186_n_0 ),
        .I1(rr_avg__0[4]),
        .I2(rr_avg__0[6]),
        .I3(rr_avg__0[8]),
        .I4(rr_avg__0[11]),
        .I5(\FSM_onehot_state[1]_i_205_n_0 ),
        .O(\FSM_onehot_state[1]_i_190_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \FSM_onehot_state[1]_i_191 
       (.I0(\FSM_onehot_state[1]_i_187_n_0 ),
        .I1(rr_avg__0[10]),
        .I2(rr_avg__0[4]),
        .I3(rr_avg__0[6]),
        .I4(rr_avg__0[8]),
        .I5(\FSM_onehot_state[1]_i_206_n_0 ),
        .O(\FSM_onehot_state[1]_i_191_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \FSM_onehot_state[1]_i_192 
       (.I0(\FSM_onehot_state[1]_i_188_n_0 ),
        .I1(rr_avg__0[9]),
        .I2(rr_avg__0[3]),
        .I3(rr_avg__0[5]),
        .I4(rr_avg__0[7]),
        .I5(\FSM_onehot_state[1]_i_207_n_0 ),
        .O(\FSM_onehot_state[1]_i_192_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_193 
       (.I0(rr_avg__0[9]),
        .I1(rr_avg__0[13]),
        .I2(rr_avg__0[11]),
        .O(\FSM_onehot_state[1]_i_193_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \FSM_onehot_state[1]_i_194 
       (.I0(rr_avg__0[7]),
        .I1(rr_avg__0[9]),
        .I2(rr_avg__0[11]),
        .O(\FSM_onehot_state[1]_i_194_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_195 
       (.I0(rr_avg__0[8]),
        .I1(rr_avg__0[10]),
        .I2(rr_avg__0[6]),
        .O(\FSM_onehot_state[1]_i_195_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_196 
       (.I0(rr_avg__0[6]),
        .I1(rr_avg__0[10]),
        .I2(rr_avg__0[8]),
        .O(\FSM_onehot_state[1]_i_196_n_0 ));
  LUT5 #(
    .INIT(32'hD444DDD4)) 
    \FSM_onehot_state[1]_i_197 
       (.I0(\FSM_onehot_state[1]_i_209_n_0 ),
        .I1(rr_avg__0[7]),
        .I2(rr_avg__0[4]),
        .I3(rr_avg__0[6]),
        .I4(rr_avg__0[2]),
        .O(\FSM_onehot_state[1]_i_197_n_0 ));
  LUT5 #(
    .INIT(32'h2BD4D42B)) 
    \FSM_onehot_state[1]_i_198 
       (.I0(rr_avg__0[2]),
        .I1(rr_avg__0[6]),
        .I2(rr_avg__0[4]),
        .I3(\FSM_onehot_state[1]_i_209_n_0 ),
        .I4(rr_avg__0[7]),
        .O(\FSM_onehot_state[1]_i_198_n_0 ));
  LUT5 #(
    .INIT(32'h96696969)) 
    \FSM_onehot_state[1]_i_199 
       (.I0(rr_avg__0[4]),
        .I1(rr_avg__0[6]),
        .I2(rr_avg__0[2]),
        .I3(rr_avg__0[5]),
        .I4(rr_avg__0[0]),
        .O(\FSM_onehot_state[1]_i_199_n_0 ));
  LUT5 #(
    .INIT(32'h0000FE00)) 
    \FSM_onehot_state[1]_i_2 
       (.I0(\FSM_onehot_state[1]_i_5_n_0 ),
        .I1(\FSM_onehot_state[1]_i_6_n_0 ),
        .I2(\FSM_onehot_state[1]_i_7_n_0 ),
        .I3(p_1_in),
        .I4(\FSM_onehot_state_reg[1]_i_8_n_0 ),
        .O(state1));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[1]_i_20 
       (.I0(\candidate_reg_n_0_[22] ),
        .I1(\candidate_reg_n_0_[21] ),
        .I2(\candidate_reg_n_0_[26] ),
        .I3(\candidate_reg_n_0_[25] ),
        .O(\FSM_onehot_state[1]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \FSM_onehot_state[1]_i_200 
       (.I0(rr_avg__0[3]),
        .I1(rr_avg__0[1]),
        .O(\FSM_onehot_state[1]_i_200_n_0 ));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    \FSM_onehot_state[1]_i_201 
       (.I0(\FSM_onehot_state[1]_i_197_n_0 ),
        .I1(rr_avg__0[3]),
        .I2(rr_avg__0[5]),
        .I3(rr_avg__0[1]),
        .I4(rr_avg__0[8]),
        .I5(\FSM_onehot_state[1]_i_208_n_0 ),
        .O(\FSM_onehot_state[1]_i_201_n_0 ));
  LUT6 #(
    .INIT(64'h9669AAAAAAAAAAAA)) 
    \FSM_onehot_state[1]_i_202 
       (.I0(\FSM_onehot_state[1]_i_198_n_0 ),
        .I1(rr_avg__0[2]),
        .I2(rr_avg__0[6]),
        .I3(rr_avg__0[4]),
        .I4(rr_avg__0[0]),
        .I5(rr_avg__0[5]),
        .O(\FSM_onehot_state[1]_i_202_n_0 ));
  LUT5 #(
    .INIT(32'h78788778)) 
    \FSM_onehot_state[1]_i_203 
       (.I0(rr_avg__0[0]),
        .I1(rr_avg__0[5]),
        .I2(\FSM_onehot_state[1]_i_208_n_0 ),
        .I3(rr_avg__0[1]),
        .I4(rr_avg__0[3]),
        .O(\FSM_onehot_state[1]_i_203_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \FSM_onehot_state[1]_i_204 
       (.I0(rr_avg__0[1]),
        .I1(rr_avg__0[3]),
        .I2(rr_avg__0[5]),
        .I3(rr_avg__0[0]),
        .O(\FSM_onehot_state[1]_i_204_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_205 
       (.I0(rr_avg__0[5]),
        .I1(rr_avg__0[9]),
        .I2(rr_avg__0[7]),
        .O(\FSM_onehot_state[1]_i_205_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \FSM_onehot_state[1]_i_206 
       (.I0(rr_avg__0[3]),
        .I1(rr_avg__0[5]),
        .I2(rr_avg__0[7]),
        .O(\FSM_onehot_state[1]_i_206_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT3 #(
    .INIT(8'h2B)) 
    \FSM_onehot_state[1]_i_207 
       (.I0(rr_avg__0[4]),
        .I1(rr_avg__0[6]),
        .I2(rr_avg__0[2]),
        .O(\FSM_onehot_state[1]_i_207_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_208 
       (.I0(rr_avg__0[2]),
        .I1(rr_avg__0[6]),
        .I2(rr_avg__0[4]),
        .O(\FSM_onehot_state[1]_i_208_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_209 
       (.I0(rr_avg__0[1]),
        .I1(rr_avg__0[5]),
        .I2(rr_avg__0[3]),
        .O(\FSM_onehot_state[1]_i_209_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_23 
       (.I0(timeout[31]),
        .I1(next_elapsed0[31]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[31] ),
        .O(\FSM_onehot_state[1]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_24 
       (.I0(timeout[30]),
        .I1(next_elapsed0[30]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[30] ),
        .O(\FSM_onehot_state[1]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_25 
       (.I0(timeout[29]),
        .I1(next_elapsed0[29]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[29] ),
        .O(\FSM_onehot_state[1]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_26 
       (.I0(timeout[28]),
        .I1(next_elapsed0[28]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[28] ),
        .O(\FSM_onehot_state[1]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h00450000FF75FFFF)) 
    \FSM_onehot_state[1]_i_28 
       (.I0(next_elapsed0[3]),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(\elapsed_reg_n_0_[3] ),
        .O(\FSM_onehot_state[1]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hDFDFFFDFDADAAADA)) 
    \FSM_onehot_state[1]_i_29 
       (.I0(\elapsed_reg_n_0_[0] ),
        .I1(next_elapsed0[1]),
        .I2(\FSM_onehot_state[1]_i_60_n_0 ),
        .I3(\elapsed[31]_i_5_n_0 ),
        .I4(\elapsed[31]_i_4_n_0 ),
        .I5(\elapsed_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAEFFFFFFFF)) 
    \FSM_onehot_state[1]_i_3 
       (.I0(\FSM_onehot_state[1]_i_9_n_0 ),
        .I1(\FSM_onehot_state[1]_i_10_n_0 ),
        .I2(\FSM_onehot_state[1]_i_11_n_0 ),
        .I3(\FSM_onehot_state[1]_i_12_n_0 ),
        .I4(\FSM_onehot_state[1]_i_13_n_0 ),
        .I5(p_1_in),
        .O(\FSM_onehot_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00450000FF75FFFF)) 
    \FSM_onehot_state[1]_i_30 
       (.I0(next_elapsed0[2]),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(\elapsed_reg_n_0_[2] ),
        .O(\FSM_onehot_state[1]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \FSM_onehot_state[1]_i_31 
       (.I0(\elapsed_reg_n_0_[6] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[6]),
        .O(\FSM_onehot_state[1]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCCCCFECC)) 
    \FSM_onehot_state[1]_i_32 
       (.I0(next_elapsed0[25]),
        .I1(\elapsed_reg_n_0_[25] ),
        .I2(next_elapsed0[28]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[28] ),
        .O(\FSM_onehot_state[1]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCCCCFECC)) 
    \FSM_onehot_state[1]_i_33 
       (.I0(next_elapsed0[26]),
        .I1(\elapsed_reg_n_0_[26] ),
        .I2(next_elapsed0[27]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[27] ),
        .O(\FSM_onehot_state[1]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFAFFCCCCFACC)) 
    \FSM_onehot_state[1]_i_34 
       (.I0(next_elapsed0[7]),
        .I1(\elapsed_reg_n_0_[7] ),
        .I2(next_elapsed0[8]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[8] ),
        .O(\FSM_onehot_state[1]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFAFFCCCCFACC)) 
    \FSM_onehot_state[1]_i_35 
       (.I0(next_elapsed0[9]),
        .I1(\elapsed_reg_n_0_[9] ),
        .I2(next_elapsed0[12]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[12] ),
        .O(\FSM_onehot_state[1]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCCCCFECC)) 
    \FSM_onehot_state[1]_i_36 
       (.I0(next_elapsed0[19]),
        .I1(\elapsed_reg_n_0_[19] ),
        .I2(next_elapsed0[18]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[18] ),
        .O(\FSM_onehot_state[1]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCCCCFECC)) 
    \FSM_onehot_state[1]_i_37 
       (.I0(next_elapsed0[20]),
        .I1(\elapsed_reg_n_0_[20] ),
        .I2(next_elapsed0[17]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[17] ),
        .O(\FSM_onehot_state[1]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCCCCFECC)) 
    \FSM_onehot_state[1]_i_38 
       (.I0(next_elapsed0[29]),
        .I1(\elapsed_reg_n_0_[29] ),
        .I2(next_elapsed0[31]),
        .I3(\FSM_onehot_state[1]_i_60_n_0 ),
        .I4(\FSM_onehot_state[1]_i_61_n_0 ),
        .I5(\elapsed_reg_n_0_[31] ),
        .O(\FSM_onehot_state[1]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFEFFFF)) 
    \FSM_onehot_state[1]_i_4 
       (.I0(\FSM_onehot_state[1]_i_13_n_0 ),
        .I1(\FSM_onehot_state[1]_i_12_n_0 ),
        .I2(\FSM_onehot_state[1]_i_14_n_0 ),
        .I3(\FSM_onehot_state[1]_i_15_n_0 ),
        .I4(\FSM_onehot_state[1]_i_10_n_0 ),
        .I5(\FSM_onehot_state[1]_i_16_n_0 ),
        .O(\FSM_onehot_state[1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_41 
       (.I0(timeout[27]),
        .I1(next_elapsed0[27]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[27] ),
        .O(\FSM_onehot_state[1]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_42 
       (.I0(timeout[26]),
        .I1(next_elapsed0[26]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[26] ),
        .O(\FSM_onehot_state[1]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_43 
       (.I0(timeout[25]),
        .I1(next_elapsed0[25]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[25] ),
        .O(\FSM_onehot_state[1]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_44 
       (.I0(timeout[24]),
        .I1(next_elapsed0[24]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[24] ),
        .O(\FSM_onehot_state[1]_i_44_n_0 ));
  LUT5 #(
    .INIT(32'hB200FFB2)) 
    \FSM_onehot_state[1]_i_45 
       (.I0(rr_avg__0[27]),
        .I1(rr_avg__0[29]),
        .I2(rr_avg__0[31]),
        .I3(rr_avg__0[28]),
        .I4(rr_avg__0[30]),
        .O(\FSM_onehot_state[1]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h008E8E008E00008E)) 
    \FSM_onehot_state[1]_i_46 
       (.I0(rr_avg__0[26]),
        .I1(rr_avg__0[30]),
        .I2(rr_avg__0[28]),
        .I3(rr_avg__0[27]),
        .I4(rr_avg__0[29]),
        .I5(rr_avg__0[31]),
        .O(\FSM_onehot_state[1]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'h6900000069696900)) 
    \FSM_onehot_state[1]_i_47 
       (.I0(rr_avg__0[28]),
        .I1(rr_avg__0[30]),
        .I2(rr_avg__0[26]),
        .I3(rr_avg__0[25]),
        .I4(rr_avg__0[29]),
        .I5(rr_avg__0[27]),
        .O(\FSM_onehot_state[1]_i_47_n_0 ));
  LUT3 #(
    .INIT(8'h65)) 
    \FSM_onehot_state[1]_i_48 
       (.I0(rr_avg__0[30]),
        .I1(rr_avg__0[31]),
        .I2(rr_avg__0[29]),
        .O(\FSM_onehot_state[1]_i_48_n_0 ));
  LUT5 #(
    .INIT(32'h2B44DD2B)) 
    \FSM_onehot_state[1]_i_49 
       (.I0(rr_avg__0[30]),
        .I1(rr_avg__0[28]),
        .I2(rr_avg__0[27]),
        .I3(rr_avg__0[31]),
        .I4(rr_avg__0[29]),
        .O(\FSM_onehot_state[1]_i_49_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_onehot_state[1]_i_5 
       (.I0(\candidate_reg_n_0_[0] ),
        .I1(\candidate_reg_n_0_[3] ),
        .I2(\candidate_reg_n_0_[1] ),
        .I3(\candidate_reg_n_0_[2] ),
        .I4(\FSM_onehot_state[1]_i_17_n_0 ),
        .O(\FSM_onehot_state[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_50 
       (.I0(\FSM_onehot_state[1]_i_46_n_0 ),
        .I1(rr_avg__0[27]),
        .I2(rr_avg__0[29]),
        .I3(rr_avg__0[31]),
        .I4(rr_avg__0[28]),
        .I5(rr_avg__0[30]),
        .O(\FSM_onehot_state[1]_i_50_n_0 ));
  LUT5 #(
    .INIT(32'h66969699)) 
    \FSM_onehot_state[1]_i_51 
       (.I0(\FSM_onehot_state[1]_i_47_n_0 ),
        .I1(\FSM_onehot_state[1]_i_76_n_0 ),
        .I2(rr_avg__0[28]),
        .I3(rr_avg__0[30]),
        .I4(rr_avg__0[26]),
        .O(\FSM_onehot_state[1]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_53 
       (.I0(Q[29]),
        .I1(\npki_reg[30]_0 [29]),
        .I2(Q[28]),
        .I3(\npki_reg[30]_0 [28]),
        .O(\FSM_onehot_state[1]_i_53_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_54 
       (.I0(Q[27]),
        .I1(\npki_reg[30]_0 [27]),
        .I2(Q[26]),
        .I3(\npki_reg[30]_0 [26]),
        .O(\FSM_onehot_state[1]_i_54_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_55 
       (.I0(Q[25]),
        .I1(\npki_reg[30]_0 [25]),
        .I2(Q[24]),
        .I3(\npki_reg[30]_0 [24]),
        .O(\FSM_onehot_state[1]_i_55_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_onehot_state[1]_i_56 
       (.I0(threshold[30]),
        .I1(threshold[31]),
        .O(\FSM_onehot_state[1]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_57 
       (.I0(\npki_reg[30]_0 [29]),
        .I1(Q[29]),
        .I2(\npki_reg[30]_0 [28]),
        .I3(Q[28]),
        .O(\FSM_onehot_state[1]_i_57_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_58 
       (.I0(\npki_reg[30]_0 [27]),
        .I1(Q[27]),
        .I2(\npki_reg[30]_0 [26]),
        .I3(Q[26]),
        .O(\FSM_onehot_state[1]_i_58_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_59 
       (.I0(\npki_reg[30]_0 [25]),
        .I1(Q[25]),
        .I2(\npki_reg[30]_0 [24]),
        .I3(Q[24]),
        .O(\FSM_onehot_state[1]_i_59_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_onehot_state[1]_i_6 
       (.I0(\candidate_reg_n_0_[8] ),
        .I1(\candidate_reg_n_0_[9] ),
        .I2(\candidate_reg_n_0_[10] ),
        .I3(\candidate_reg_n_0_[11] ),
        .I4(\FSM_onehot_state[1]_i_18_n_0 ),
        .O(\FSM_onehot_state[1]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \FSM_onehot_state[1]_i_60 
       (.I0(\elapsed[31]_i_12_n_0 ),
        .I1(\FSM_onehot_state[1]_i_86_n_0 ),
        .I2(\elapsed[31]_i_11_n_0 ),
        .I3(\FSM_onehot_state[1]_i_87_n_0 ),
        .O(\FSM_onehot_state[1]_i_60_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \FSM_onehot_state[1]_i_61 
       (.I0(\elapsed[31]_i_10_n_0 ),
        .I1(\FSM_onehot_state[1]_i_88_n_0 ),
        .I2(\elapsed[31]_i_9_n_0 ),
        .I3(\FSM_onehot_state[1]_i_89_n_0 ),
        .O(\FSM_onehot_state[1]_i_61_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_64 
       (.I0(timeout[23]),
        .I1(next_elapsed0[23]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[23] ),
        .O(\FSM_onehot_state[1]_i_64_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_65 
       (.I0(timeout[22]),
        .I1(next_elapsed0[22]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[22] ),
        .O(\FSM_onehot_state[1]_i_65_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_66 
       (.I0(timeout[21]),
        .I1(next_elapsed0[21]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[21] ),
        .O(\FSM_onehot_state[1]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_67 
       (.I0(timeout[20]),
        .I1(next_elapsed0[20]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[20] ),
        .O(\FSM_onehot_state[1]_i_67_n_0 ));
  LUT5 #(
    .INIT(32'hD4DD44D4)) 
    \FSM_onehot_state[1]_i_68 
       (.I0(\FSM_onehot_state[1]_i_104_n_0 ),
        .I1(rr_avg__0[31]),
        .I2(rr_avg__0[24]),
        .I3(rr_avg__0[26]),
        .I4(rr_avg__0[28]),
        .O(\FSM_onehot_state[1]_i_68_n_0 ));
  LUT5 #(
    .INIT(32'h8EE8E88E)) 
    \FSM_onehot_state[1]_i_69 
       (.I0(\FSM_onehot_state[1]_i_105_n_0 ),
        .I1(rr_avg__0[30]),
        .I2(rr_avg__0[28]),
        .I3(rr_avg__0[26]),
        .I4(rr_avg__0[24]),
        .O(\FSM_onehot_state[1]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_onehot_state[1]_i_7 
       (.I0(\FSM_onehot_state[1]_i_19_n_0 ),
        .I1(\FSM_onehot_state[1]_i_20_n_0 ),
        .I2(\candidate_reg_n_0_[29] ),
        .I3(\candidate_reg_n_0_[28] ),
        .I4(\candidate_reg_n_0_[27] ),
        .I5(\candidate_reg_n_0_[24] ),
        .O(\FSM_onehot_state[1]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h2BB2B22B)) 
    \FSM_onehot_state[1]_i_70 
       (.I0(rr_avg__0[29]),
        .I1(\FSM_onehot_state[1]_i_106_n_0 ),
        .I2(rr_avg__0[27]),
        .I3(rr_avg__0[25]),
        .I4(rr_avg__0[23]),
        .O(\FSM_onehot_state[1]_i_70_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \FSM_onehot_state[1]_i_71 
       (.I0(rr_avg__0[23]),
        .I1(rr_avg__0[25]),
        .I2(rr_avg__0[21]),
        .I3(rr_avg__0[28]),
        .I4(\FSM_onehot_state[1]_i_107_n_0 ),
        .O(\FSM_onehot_state[1]_i_71_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \FSM_onehot_state[1]_i_72 
       (.I0(\FSM_onehot_state[1]_i_68_n_0 ),
        .I1(\FSM_onehot_state[1]_i_108_n_0 ),
        .I2(rr_avg__0[26]),
        .I3(rr_avg__0[30]),
        .I4(rr_avg__0[28]),
        .O(\FSM_onehot_state[1]_i_72_n_0 ));
  LUT6 #(
    .INIT(64'h9A5965A665A69A59)) 
    \FSM_onehot_state[1]_i_73 
       (.I0(\FSM_onehot_state[1]_i_69_n_0 ),
        .I1(rr_avg__0[24]),
        .I2(rr_avg__0[26]),
        .I3(rr_avg__0[28]),
        .I4(rr_avg__0[31]),
        .I5(\FSM_onehot_state[1]_i_104_n_0 ),
        .O(\FSM_onehot_state[1]_i_73_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \FSM_onehot_state[1]_i_74 
       (.I0(\FSM_onehot_state[1]_i_70_n_0 ),
        .I1(rr_avg__0[30]),
        .I2(rr_avg__0[24]),
        .I3(rr_avg__0[26]),
        .I4(rr_avg__0[28]),
        .I5(\FSM_onehot_state[1]_i_105_n_0 ),
        .O(\FSM_onehot_state[1]_i_74_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \FSM_onehot_state[1]_i_75 
       (.I0(\FSM_onehot_state[1]_i_71_n_0 ),
        .I1(rr_avg__0[29]),
        .I2(rr_avg__0[23]),
        .I3(rr_avg__0[25]),
        .I4(rr_avg__0[27]),
        .I5(\FSM_onehot_state[1]_i_106_n_0 ),
        .O(\FSM_onehot_state[1]_i_75_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \FSM_onehot_state[1]_i_76 
       (.I0(rr_avg__0[31]),
        .I1(rr_avg__0[29]),
        .I2(rr_avg__0[27]),
        .O(\FSM_onehot_state[1]_i_76_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_78 
       (.I0(Q[23]),
        .I1(\npki_reg[30]_0 [23]),
        .I2(Q[22]),
        .I3(\npki_reg[30]_0 [22]),
        .O(\FSM_onehot_state[1]_i_78_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_79 
       (.I0(Q[21]),
        .I1(\npki_reg[30]_0 [21]),
        .I2(Q[20]),
        .I3(\npki_reg[30]_0 [20]),
        .O(\FSM_onehot_state[1]_i_79_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_80 
       (.I0(Q[19]),
        .I1(\npki_reg[30]_0 [19]),
        .I2(Q[18]),
        .I3(\npki_reg[30]_0 [18]),
        .O(\FSM_onehot_state[1]_i_80_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \FSM_onehot_state[1]_i_81 
       (.I0(Q[17]),
        .I1(\npki_reg[30]_0 [17]),
        .I2(Q[16]),
        .I3(\npki_reg[30]_0 [16]),
        .O(\FSM_onehot_state[1]_i_81_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_82 
       (.I0(\npki_reg[30]_0 [23]),
        .I1(Q[23]),
        .I2(\npki_reg[30]_0 [22]),
        .I3(Q[22]),
        .O(\FSM_onehot_state[1]_i_82_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_83 
       (.I0(\npki_reg[30]_0 [21]),
        .I1(Q[21]),
        .I2(\npki_reg[30]_0 [20]),
        .I3(Q[20]),
        .O(\FSM_onehot_state[1]_i_83_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_84 
       (.I0(\npki_reg[30]_0 [19]),
        .I1(Q[19]),
        .I2(\npki_reg[30]_0 [18]),
        .I3(Q[18]),
        .O(\FSM_onehot_state[1]_i_84_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \FSM_onehot_state[1]_i_85 
       (.I0(\npki_reg[30]_0 [17]),
        .I1(Q[17]),
        .I2(\npki_reg[30]_0 [16]),
        .I3(Q[16]),
        .O(\FSM_onehot_state[1]_i_85_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \FSM_onehot_state[1]_i_86 
       (.I0(\elapsed_reg_n_0_[23] ),
        .I1(\elapsed_reg_n_0_[26] ),
        .I2(\elapsed_reg_n_0_[24] ),
        .I3(\elapsed_reg_n_0_[25] ),
        .O(\FSM_onehot_state[1]_i_86_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[1]_i_87 
       (.I0(\elapsed_reg_n_0_[19] ),
        .I1(\elapsed_reg_n_0_[22] ),
        .I2(\elapsed_reg_n_0_[20] ),
        .I3(\elapsed_reg_n_0_[21] ),
        .O(\FSM_onehot_state[1]_i_87_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \FSM_onehot_state[1]_i_88 
       (.I0(\elapsed_reg_n_0_[9] ),
        .I1(\elapsed_reg_n_0_[12] ),
        .I2(\elapsed_reg_n_0_[10] ),
        .I3(\elapsed_reg_n_0_[11] ),
        .O(\FSM_onehot_state[1]_i_88_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_onehot_state[1]_i_89 
       (.I0(\elapsed_reg_n_0_[5] ),
        .I1(\elapsed_reg_n_0_[8] ),
        .I2(\elapsed_reg_n_0_[6] ),
        .I3(\elapsed_reg_n_0_[7] ),
        .O(\FSM_onehot_state[1]_i_89_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \FSM_onehot_state[1]_i_9 
       (.I0(state210_in),
        .I1(peak08_in),
        .I2(peak0),
        .O(\FSM_onehot_state[1]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_92 
       (.I0(timeout[19]),
        .I1(next_elapsed0[19]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[19] ),
        .O(\FSM_onehot_state[1]_i_92_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_93 
       (.I0(timeout[18]),
        .I1(next_elapsed0[18]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[18] ),
        .O(\FSM_onehot_state[1]_i_93_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_94 
       (.I0(timeout[17]),
        .I1(next_elapsed0[17]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[17] ),
        .O(\FSM_onehot_state[1]_i_94_n_0 ));
  LUT4 #(
    .INIT(16'hAA59)) 
    \FSM_onehot_state[1]_i_95 
       (.I0(timeout[16]),
        .I1(next_elapsed0[16]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[16] ),
        .O(\FSM_onehot_state[1]_i_95_n_0 ));
  LUT5 #(
    .INIT(32'hD4DD44D4)) 
    \FSM_onehot_state[1]_i_96 
       (.I0(\FSM_onehot_state[1]_i_132_n_0 ),
        .I1(rr_avg__0[27]),
        .I2(rr_avg__0[20]),
        .I3(rr_avg__0[22]),
        .I4(rr_avg__0[24]),
        .O(\FSM_onehot_state[1]_i_96_n_0 ));
  LUT5 #(
    .INIT(32'h8EE8E88E)) 
    \FSM_onehot_state[1]_i_97 
       (.I0(\FSM_onehot_state[1]_i_133_n_0 ),
        .I1(rr_avg__0[26]),
        .I2(rr_avg__0[24]),
        .I3(rr_avg__0[22]),
        .I4(rr_avg__0[20]),
        .O(\FSM_onehot_state[1]_i_97_n_0 ));
  LUT5 #(
    .INIT(32'h2BB2B22B)) 
    \FSM_onehot_state[1]_i_98 
       (.I0(rr_avg__0[25]),
        .I1(\FSM_onehot_state[1]_i_134_n_0 ),
        .I2(rr_avg__0[23]),
        .I3(rr_avg__0[21]),
        .I4(rr_avg__0[19]),
        .O(\FSM_onehot_state[1]_i_98_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \FSM_onehot_state[1]_i_99 
       (.I0(rr_avg__0[19]),
        .I1(rr_avg__0[21]),
        .I2(rr_avg__0[17]),
        .I3(rr_avg__0[24]),
        .I4(\FSM_onehot_state[1]_i_135_n_0 ),
        .O(\FSM_onehot_state[1]_i_99_n_0 ));
  LUT2 #(
    .INIT(4'h4)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(p_1_in__0[0]),
        .I1(learn_max),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000075770000)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(det_v),
        .I1(\learn_max_reg[29]_2 ),
        .I2(m_axis_tready),
        .I3(\elapsed_reg[1]_0 ),
        .I4(mwi_v),
        .I5(\FSM_onehot_state_reg[2]_0 ),
        .O(p_1_in__0[0]));
  (* FSM_ENCODED_STATES = "iSTATE:100,iSTATE0:010,iSTATE1:001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[0] ),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "iSTATE:100,iSTATE0:010,iSTATE1:001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(p_1_in),
        .R(p_0_in));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_109 
       (.CI(1'b0),
        .CO({\FSM_onehot_state_reg[1]_i_109_n_0 ,\FSM_onehot_state_reg[1]_i_109_n_1 ,\FSM_onehot_state_reg[1]_i_109_n_2 ,\FSM_onehot_state_reg[1]_i_109_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_136_n_0 ,\FSM_onehot_state[1]_i_137_n_0 ,\FSM_onehot_state[1]_i_138_n_0 ,\FSM_onehot_state[1]_i_139_n_0 }),
        .O(\NLW_FSM_onehot_state_reg[1]_i_109_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_140_n_0 ,\FSM_onehot_state[1]_i_141_n_0 ,\FSM_onehot_state[1]_i_142_n_0 ,\FSM_onehot_state[1]_i_143_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_118 
       (.CI(\FSM_onehot_state_reg[1]_i_144_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_118_n_0 ,\FSM_onehot_state_reg[1]_i_118_n_1 ,\FSM_onehot_state_reg[1]_i_118_n_2 ,\FSM_onehot_state_reg[1]_i_118_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[11:8]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_118_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_146_n_0 ,\FSM_onehot_state[1]_i_147_n_0 ,\FSM_onehot_state[1]_i_148_n_0 ,\FSM_onehot_state[1]_i_149_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_119 
       (.CI(\FSM_onehot_state_reg[1]_i_145_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_119_n_0 ,\FSM_onehot_state_reg[1]_i_119_n_1 ,\FSM_onehot_state_reg[1]_i_119_n_2 ,\FSM_onehot_state_reg[1]_i_119_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_150_n_0 ,\FSM_onehot_state[1]_i_151_n_0 ,\FSM_onehot_state[1]_i_152_n_0 ,\FSM_onehot_state[1]_i_153_n_0 }),
        .O(timeout[15:12]),
        .S({\FSM_onehot_state[1]_i_154_n_0 ,\FSM_onehot_state[1]_i_155_n_0 ,\FSM_onehot_state[1]_i_156_n_0 ,\FSM_onehot_state[1]_i_157_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_144 
       (.CI(\FSM_onehot_state_reg[1]_i_162_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_144_n_0 ,\FSM_onehot_state_reg[1]_i_144_n_1 ,\FSM_onehot_state_reg[1]_i_144_n_2 ,\FSM_onehot_state_reg[1]_i_144_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[7:4]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_144_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_164_n_0 ,\FSM_onehot_state[1]_i_165_n_0 ,\FSM_onehot_state[1]_i_166_n_0 ,\FSM_onehot_state[1]_i_167_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_145 
       (.CI(\FSM_onehot_state_reg[1]_i_163_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_145_n_0 ,\FSM_onehot_state_reg[1]_i_145_n_1 ,\FSM_onehot_state_reg[1]_i_145_n_2 ,\FSM_onehot_state_reg[1]_i_145_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_168_n_0 ,\FSM_onehot_state[1]_i_169_n_0 ,\FSM_onehot_state[1]_i_170_n_0 ,\FSM_onehot_state[1]_i_171_n_0 }),
        .O(timeout[11:8]),
        .S({\FSM_onehot_state[1]_i_172_n_0 ,\FSM_onehot_state[1]_i_173_n_0 ,\FSM_onehot_state[1]_i_174_n_0 ,\FSM_onehot_state[1]_i_175_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_162 
       (.CI(1'b0),
        .CO({\FSM_onehot_state_reg[1]_i_162_n_0 ,\FSM_onehot_state_reg[1]_i_162_n_1 ,\FSM_onehot_state_reg[1]_i_162_n_2 ,\FSM_onehot_state_reg[1]_i_162_n_3 }),
        .CYINIT(1'b1),
        .DI(timeout[3:0]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_162_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_181_n_0 ,\FSM_onehot_state[1]_i_182_n_0 ,\FSM_onehot_state[1]_i_183_n_0 ,\FSM_onehot_state[1]_i_184_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_163 
       (.CI(\FSM_onehot_state_reg[1]_i_180_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_163_n_0 ,\FSM_onehot_state_reg[1]_i_163_n_1 ,\FSM_onehot_state_reg[1]_i_163_n_2 ,\FSM_onehot_state_reg[1]_i_163_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_185_n_0 ,\FSM_onehot_state[1]_i_186_n_0 ,\FSM_onehot_state[1]_i_187_n_0 ,\FSM_onehot_state[1]_i_188_n_0 }),
        .O(timeout[7:4]),
        .S({\FSM_onehot_state[1]_i_189_n_0 ,\FSM_onehot_state[1]_i_190_n_0 ,\FSM_onehot_state[1]_i_191_n_0 ,\FSM_onehot_state[1]_i_192_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_180 
       (.CI(1'b0),
        .CO({\FSM_onehot_state_reg[1]_i_180_n_0 ,\FSM_onehot_state_reg[1]_i_180_n_1 ,\FSM_onehot_state_reg[1]_i_180_n_2 ,\FSM_onehot_state_reg[1]_i_180_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_197_n_0 ,\FSM_onehot_state[1]_i_198_n_0 ,\FSM_onehot_state[1]_i_199_n_0 ,\FSM_onehot_state[1]_i_200_n_0 }),
        .O(timeout[3:0]),
        .S({\FSM_onehot_state[1]_i_201_n_0 ,\FSM_onehot_state[1]_i_202_n_0 ,\FSM_onehot_state[1]_i_203_n_0 ,\FSM_onehot_state[1]_i_204_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_21 
       (.CI(\FSM_onehot_state_reg[1]_i_39_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_21_n_0 ,\FSM_onehot_state_reg[1]_i_21_n_1 ,\FSM_onehot_state_reg[1]_i_21_n_2 ,\FSM_onehot_state_reg[1]_i_21_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[27:24]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_21_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_41_n_0 ,\FSM_onehot_state[1]_i_42_n_0 ,\FSM_onehot_state[1]_i_43_n_0 ,\FSM_onehot_state[1]_i_44_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_22 
       (.CI(\FSM_onehot_state_reg[1]_i_40_n_0 ),
        .CO({\NLW_FSM_onehot_state_reg[1]_i_22_CO_UNCONNECTED [3],\FSM_onehot_state_reg[1]_i_22_n_1 ,\FSM_onehot_state_reg[1]_i_22_n_2 ,\FSM_onehot_state_reg[1]_i_22_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\FSM_onehot_state[1]_i_45_n_0 ,\FSM_onehot_state[1]_i_46_n_0 ,\FSM_onehot_state[1]_i_47_n_0 }),
        .O(timeout[31:28]),
        .S({\FSM_onehot_state[1]_i_48_n_0 ,\FSM_onehot_state[1]_i_49_n_0 ,\FSM_onehot_state[1]_i_50_n_0 ,\FSM_onehot_state[1]_i_51_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_27 
       (.CI(\FSM_onehot_state_reg[1]_i_52_n_0 ),
        .CO({state210_in,\FSM_onehot_state_reg[1]_i_27_n_1 ,\FSM_onehot_state_reg[1]_i_27_n_2 ,\FSM_onehot_state_reg[1]_i_27_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\FSM_onehot_state[1]_i_53_n_0 ,\FSM_onehot_state[1]_i_54_n_0 ,\FSM_onehot_state[1]_i_55_n_0 }),
        .O(\NLW_FSM_onehot_state_reg[1]_i_27_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_56_n_0 ,\FSM_onehot_state[1]_i_57_n_0 ,\FSM_onehot_state[1]_i_58_n_0 ,\FSM_onehot_state[1]_i_59_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_39 
       (.CI(\FSM_onehot_state_reg[1]_i_62_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_39_n_0 ,\FSM_onehot_state_reg[1]_i_39_n_1 ,\FSM_onehot_state_reg[1]_i_39_n_2 ,\FSM_onehot_state_reg[1]_i_39_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[23:20]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_39_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_64_n_0 ,\FSM_onehot_state[1]_i_65_n_0 ,\FSM_onehot_state[1]_i_66_n_0 ,\FSM_onehot_state[1]_i_67_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_40 
       (.CI(\FSM_onehot_state_reg[1]_i_63_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_40_n_0 ,\FSM_onehot_state_reg[1]_i_40_n_1 ,\FSM_onehot_state_reg[1]_i_40_n_2 ,\FSM_onehot_state_reg[1]_i_40_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_68_n_0 ,\FSM_onehot_state[1]_i_69_n_0 ,\FSM_onehot_state[1]_i_70_n_0 ,\FSM_onehot_state[1]_i_71_n_0 }),
        .O(timeout[27:24]),
        .S({\FSM_onehot_state[1]_i_72_n_0 ,\FSM_onehot_state[1]_i_73_n_0 ,\FSM_onehot_state[1]_i_74_n_0 ,\FSM_onehot_state[1]_i_75_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_52 
       (.CI(\FSM_onehot_state_reg[1]_i_77_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_52_n_0 ,\FSM_onehot_state_reg[1]_i_52_n_1 ,\FSM_onehot_state_reg[1]_i_52_n_2 ,\FSM_onehot_state_reg[1]_i_52_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_78_n_0 ,\FSM_onehot_state[1]_i_79_n_0 ,\FSM_onehot_state[1]_i_80_n_0 ,\FSM_onehot_state[1]_i_81_n_0 }),
        .O(\NLW_FSM_onehot_state_reg[1]_i_52_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_82_n_0 ,\FSM_onehot_state[1]_i_83_n_0 ,\FSM_onehot_state[1]_i_84_n_0 ,\FSM_onehot_state[1]_i_85_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_62 
       (.CI(\FSM_onehot_state_reg[1]_i_90_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_62_n_0 ,\FSM_onehot_state_reg[1]_i_62_n_1 ,\FSM_onehot_state_reg[1]_i_62_n_2 ,\FSM_onehot_state_reg[1]_i_62_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[19:16]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_62_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_92_n_0 ,\FSM_onehot_state[1]_i_93_n_0 ,\FSM_onehot_state[1]_i_94_n_0 ,\FSM_onehot_state[1]_i_95_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_63 
       (.CI(\FSM_onehot_state_reg[1]_i_91_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_63_n_0 ,\FSM_onehot_state_reg[1]_i_63_n_1 ,\FSM_onehot_state_reg[1]_i_63_n_2 ,\FSM_onehot_state_reg[1]_i_63_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_96_n_0 ,\FSM_onehot_state[1]_i_97_n_0 ,\FSM_onehot_state[1]_i_98_n_0 ,\FSM_onehot_state[1]_i_99_n_0 }),
        .O(timeout[23:20]),
        .S({\FSM_onehot_state[1]_i_100_n_0 ,\FSM_onehot_state[1]_i_101_n_0 ,\FSM_onehot_state[1]_i_102_n_0 ,\FSM_onehot_state[1]_i_103_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_77 
       (.CI(\FSM_onehot_state_reg[1]_i_109_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_77_n_0 ,\FSM_onehot_state_reg[1]_i_77_n_1 ,\FSM_onehot_state_reg[1]_i_77_n_2 ,\FSM_onehot_state_reg[1]_i_77_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_110_n_0 ,\FSM_onehot_state[1]_i_111_n_0 ,\FSM_onehot_state[1]_i_112_n_0 ,\FSM_onehot_state[1]_i_113_n_0 }),
        .O(\NLW_FSM_onehot_state_reg[1]_i_77_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_114_n_0 ,\FSM_onehot_state[1]_i_115_n_0 ,\FSM_onehot_state[1]_i_116_n_0 ,\FSM_onehot_state[1]_i_117_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_8 
       (.CI(\FSM_onehot_state_reg[1]_i_21_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_8_n_0 ,\FSM_onehot_state_reg[1]_i_8_n_1 ,\FSM_onehot_state_reg[1]_i_8_n_2 ,\FSM_onehot_state_reg[1]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[31:28]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_8_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_23_n_0 ,\FSM_onehot_state[1]_i_24_n_0 ,\FSM_onehot_state[1]_i_25_n_0 ,\FSM_onehot_state[1]_i_26_n_0 }));
  CARRY4 \FSM_onehot_state_reg[1]_i_90 
       (.CI(\FSM_onehot_state_reg[1]_i_118_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_90_n_0 ,\FSM_onehot_state_reg[1]_i_90_n_1 ,\FSM_onehot_state_reg[1]_i_90_n_2 ,\FSM_onehot_state_reg[1]_i_90_n_3 }),
        .CYINIT(1'b0),
        .DI(timeout[15:12]),
        .O(\NLW_FSM_onehot_state_reg[1]_i_90_O_UNCONNECTED [3:0]),
        .S({\FSM_onehot_state[1]_i_120_n_0 ,\FSM_onehot_state[1]_i_121_n_0 ,\FSM_onehot_state[1]_i_122_n_0 ,\FSM_onehot_state[1]_i_123_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \FSM_onehot_state_reg[1]_i_91 
       (.CI(\FSM_onehot_state_reg[1]_i_119_n_0 ),
        .CO({\FSM_onehot_state_reg[1]_i_91_n_0 ,\FSM_onehot_state_reg[1]_i_91_n_1 ,\FSM_onehot_state_reg[1]_i_91_n_2 ,\FSM_onehot_state_reg[1]_i_91_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_onehot_state[1]_i_124_n_0 ,\FSM_onehot_state[1]_i_125_n_0 ,\FSM_onehot_state[1]_i_126_n_0 ,\FSM_onehot_state[1]_i_127_n_0 }),
        .O(timeout[19:16]),
        .S({\FSM_onehot_state[1]_i_128_n_0 ,\FSM_onehot_state[1]_i_129_n_0 ,\FSM_onehot_state[1]_i_130_n_0 ,\FSM_onehot_state[1]_i_131_n_0 }));
  (* FSM_ENCODED_STATES = "iSTATE:100,iSTATE0:010,iSTATE1:001" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(learn_max),
        .S(p_0_in));
  LUT5 #(
    .INIT(32'h4500FFFF)) 
    \candidate[29]_i_1 
       (.I0(learn_max),
        .I1(state1),
        .I2(\FSM_onehot_state[1]_i_3_n_0 ),
        .I3(\prev1_reg[29]_0 ),
        .I4(aresetn),
        .O(\candidate[29]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \candidate[29]_i_10 
       (.I0(threshold[31]),
        .O(\candidate[29]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_100 
       (.I0(\npki_reg_n_0_[15] ),
        .I1(threshold_delta[17]),
        .O(\candidate[29]_i_100_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_101 
       (.I0(\npki_reg_n_0_[14] ),
        .I1(threshold_delta[16]),
        .O(\candidate[29]_i_101_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_102 
       (.I0(\npki_reg_n_0_[13] ),
        .I1(threshold_delta[15]),
        .O(\candidate[29]_i_102_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_103 
       (.I0(\npki_reg_n_0_[12] ),
        .I1(threshold_delta[14]),
        .O(\candidate[29]_i_103_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_104 
       (.I0(\npki_reg_n_0_[11] ),
        .I1(threshold_delta[13]),
        .O(\candidate[29]_i_104_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_105 
       (.I0(\npki_reg_n_0_[10] ),
        .I1(threshold_delta[12]),
        .O(\candidate[29]_i_105_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_106 
       (.I0(\npki_reg_n_0_[9] ),
        .I1(threshold_delta[11]),
        .O(\candidate[29]_i_106_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_107 
       (.I0(\npki_reg_n_0_[8] ),
        .I1(threshold_delta[10]),
        .O(\candidate[29]_i_107_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_11 
       (.I0(threshold[30]),
        .I1(Q[29]),
        .I2(\npki_reg[30]_0 [29]),
        .I3(Q[28]),
        .O(\candidate[29]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_110 
       (.I0(\spki_reg_n_0_[31] ),
        .I1(\npki_reg_n_0_[31] ),
        .O(\candidate[29]_i_110_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_111 
       (.I0(\spki_reg_n_0_[30] ),
        .I1(\npki_reg_n_0_[30] ),
        .O(\candidate[29]_i_111_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_112 
       (.I0(\spki_reg_n_0_[29] ),
        .I1(\npki_reg_n_0_[29] ),
        .O(\candidate[29]_i_112_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_113 
       (.I0(\spki_reg_n_0_[28] ),
        .I1(\npki_reg_n_0_[28] ),
        .O(\candidate[29]_i_113_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_114 
       (.I0(\spki_reg_n_0_[27] ),
        .I1(\npki_reg_n_0_[27] ),
        .O(\candidate[29]_i_114_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_115 
       (.I0(\spki_reg_n_0_[26] ),
        .I1(\npki_reg_n_0_[26] ),
        .O(\candidate[29]_i_115_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_116 
       (.I0(\spki_reg_n_0_[25] ),
        .I1(\npki_reg_n_0_[25] ),
        .O(\candidate[29]_i_116_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_117 
       (.I0(\spki_reg_n_0_[24] ),
        .I1(\npki_reg_n_0_[24] ),
        .O(\candidate[29]_i_117_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_118 
       (.I0(\npki_reg_n_0_[7] ),
        .I1(threshold_delta[9]),
        .O(\candidate[29]_i_118_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_119 
       (.I0(\npki_reg_n_0_[6] ),
        .I1(threshold_delta[8]),
        .O(\candidate[29]_i_119_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_12 
       (.I0(\npki_reg[30]_0 [28]),
        .I1(Q[27]),
        .I2(\npki_reg[30]_0 [27]),
        .I3(Q[26]),
        .O(\candidate[29]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_120 
       (.I0(\npki_reg_n_0_[5] ),
        .I1(threshold_delta[7]),
        .O(\candidate[29]_i_120_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_121 
       (.I0(\npki_reg_n_0_[4] ),
        .I1(threshold_delta[6]),
        .O(\candidate[29]_i_121_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_122 
       (.I0(\npki_reg_n_0_[3] ),
        .I1(threshold_delta[5]),
        .O(\candidate[29]_i_122_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_123 
       (.I0(\npki_reg_n_0_[2] ),
        .I1(threshold_delta[4]),
        .O(\candidate[29]_i_123_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_124 
       (.I0(\npki_reg_n_0_[1] ),
        .I1(threshold_delta[3]),
        .O(\candidate[29]_i_124_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_125 
       (.I0(\npki_reg_n_0_[0] ),
        .I1(threshold_delta[2]),
        .O(\candidate[29]_i_125_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_128 
       (.I0(\spki_reg_n_0_[23] ),
        .I1(\npki_reg_n_0_[23] ),
        .O(\candidate[29]_i_128_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_129 
       (.I0(\spki_reg_n_0_[22] ),
        .I1(\npki_reg_n_0_[22] ),
        .O(\candidate[29]_i_129_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_13 
       (.I0(\npki_reg[30]_0 [26]),
        .I1(Q[25]),
        .I2(\npki_reg[30]_0 [25]),
        .I3(Q[24]),
        .O(\candidate[29]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_130 
       (.I0(\spki_reg_n_0_[21] ),
        .I1(\npki_reg_n_0_[21] ),
        .O(\candidate[29]_i_130_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_131 
       (.I0(\spki_reg_n_0_[20] ),
        .I1(\npki_reg_n_0_[20] ),
        .O(\candidate[29]_i_131_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_132 
       (.I0(\spki_reg_n_0_[19] ),
        .I1(\npki_reg_n_0_[19] ),
        .O(\candidate[29]_i_132_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_133 
       (.I0(\spki_reg_n_0_[18] ),
        .I1(\npki_reg_n_0_[18] ),
        .O(\candidate[29]_i_133_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_134 
       (.I0(\spki_reg_n_0_[17] ),
        .I1(\npki_reg_n_0_[17] ),
        .O(\candidate[29]_i_134_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_135 
       (.I0(\spki_reg_n_0_[16] ),
        .I1(\npki_reg_n_0_[16] ),
        .O(\candidate[29]_i_135_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_138 
       (.I0(\spki_reg_n_0_[15] ),
        .I1(\npki_reg_n_0_[15] ),
        .O(\candidate[29]_i_138_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_139 
       (.I0(\spki_reg_n_0_[14] ),
        .I1(\npki_reg_n_0_[14] ),
        .O(\candidate[29]_i_139_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_140 
       (.I0(\spki_reg_n_0_[13] ),
        .I1(\npki_reg_n_0_[13] ),
        .O(\candidate[29]_i_140_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_141 
       (.I0(\spki_reg_n_0_[12] ),
        .I1(\npki_reg_n_0_[12] ),
        .O(\candidate[29]_i_141_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_142 
       (.I0(\spki_reg_n_0_[11] ),
        .I1(\npki_reg_n_0_[11] ),
        .O(\candidate[29]_i_142_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_143 
       (.I0(\spki_reg_n_0_[10] ),
        .I1(\npki_reg_n_0_[10] ),
        .O(\candidate[29]_i_143_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_144 
       (.I0(\spki_reg_n_0_[9] ),
        .I1(\npki_reg_n_0_[9] ),
        .O(\candidate[29]_i_144_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_145 
       (.I0(\spki_reg_n_0_[8] ),
        .I1(\npki_reg_n_0_[8] ),
        .O(\candidate[29]_i_145_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_146 
       (.I0(\spki_reg_n_0_[7] ),
        .I1(\npki_reg_n_0_[7] ),
        .O(\candidate[29]_i_146_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_147 
       (.I0(\spki_reg_n_0_[6] ),
        .I1(\npki_reg_n_0_[6] ),
        .O(\candidate[29]_i_147_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_148 
       (.I0(\spki_reg_n_0_[5] ),
        .I1(\npki_reg_n_0_[5] ),
        .O(\candidate[29]_i_148_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_149 
       (.I0(\spki_reg_n_0_[4] ),
        .I1(\npki_reg_n_0_[4] ),
        .O(\candidate[29]_i_149_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_15 
       (.I0(Q[29]),
        .I1(\candidate_reg_n_0_[29] ),
        .I2(Q[28]),
        .I3(\candidate_reg_n_0_[28] ),
        .O(\candidate[29]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_150 
       (.I0(\spki_reg_n_0_[3] ),
        .I1(\npki_reg_n_0_[3] ),
        .O(\candidate[29]_i_150_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_151 
       (.I0(\spki_reg_n_0_[2] ),
        .I1(\npki_reg_n_0_[2] ),
        .O(\candidate[29]_i_151_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_152 
       (.I0(\spki_reg_n_0_[1] ),
        .I1(\npki_reg_n_0_[1] ),
        .O(\candidate[29]_i_152_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_153 
       (.I0(\spki_reg_n_0_[0] ),
        .I1(\npki_reg_n_0_[0] ),
        .O(\candidate[29]_i_153_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_16 
       (.I0(Q[27]),
        .I1(\candidate_reg_n_0_[27] ),
        .I2(Q[26]),
        .I3(\candidate_reg_n_0_[26] ),
        .O(\candidate[29]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_17 
       (.I0(Q[25]),
        .I1(\candidate_reg_n_0_[25] ),
        .I2(Q[24]),
        .I3(\candidate_reg_n_0_[24] ),
        .O(\candidate[29]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_18 
       (.I0(\candidate_reg_n_0_[29] ),
        .I1(Q[29]),
        .I2(\candidate_reg_n_0_[28] ),
        .I3(Q[28]),
        .O(\candidate[29]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_19 
       (.I0(\candidate_reg_n_0_[27] ),
        .I1(Q[27]),
        .I2(\candidate_reg_n_0_[26] ),
        .I3(Q[26]),
        .O(\candidate[29]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \candidate[29]_i_2 
       (.I0(\FSM_onehot_state[0]_i_2_n_0 ),
        .I1(p_1_in),
        .I2(\candidate[29]_i_3_n_0 ),
        .I3(candidate2),
        .I4(candidate1),
        .I5(p_1_in__0[31]),
        .O(\candidate[29]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_20 
       (.I0(\candidate_reg_n_0_[25] ),
        .I1(Q[25]),
        .I2(\candidate_reg_n_0_[24] ),
        .I3(Q[24]),
        .O(\candidate[29]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_22 
       (.I0(Q[23]),
        .I1(\npki_reg[30]_0 [24]),
        .I2(Q[22]),
        .I3(\npki_reg[30]_0 [23]),
        .O(\candidate[29]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_23 
       (.I0(Q[21]),
        .I1(\npki_reg[30]_0 [22]),
        .I2(Q[20]),
        .I3(\npki_reg[30]_0 [21]),
        .O(\candidate[29]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_24 
       (.I0(Q[19]),
        .I1(\npki_reg[30]_0 [20]),
        .I2(Q[18]),
        .I3(\npki_reg[30]_0 [19]),
        .O(\candidate[29]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_25 
       (.I0(Q[17]),
        .I1(\npki_reg[30]_0 [18]),
        .I2(Q[16]),
        .I3(\npki_reg[30]_0 [17]),
        .O(\candidate[29]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_26 
       (.I0(\npki_reg[30]_0 [24]),
        .I1(Q[23]),
        .I2(\npki_reg[30]_0 [23]),
        .I3(Q[22]),
        .O(\candidate[29]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_27 
       (.I0(\npki_reg[30]_0 [22]),
        .I1(Q[21]),
        .I2(\npki_reg[30]_0 [21]),
        .I3(Q[20]),
        .O(\candidate[29]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_28 
       (.I0(\npki_reg[30]_0 [20]),
        .I1(Q[19]),
        .I2(\npki_reg[30]_0 [19]),
        .I3(Q[18]),
        .O(\candidate[29]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_29 
       (.I0(\npki_reg[30]_0 [18]),
        .I1(Q[17]),
        .I2(\npki_reg[30]_0 [17]),
        .I3(Q[16]),
        .O(\candidate[29]_i_29_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \candidate[29]_i_3 
       (.I0(peak0),
        .I1(peak08_in),
        .O(\candidate[29]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_33 
       (.I0(Q[23]),
        .I1(\candidate_reg_n_0_[23] ),
        .I2(Q[22]),
        .I3(\candidate_reg_n_0_[22] ),
        .O(\candidate[29]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_34 
       (.I0(Q[21]),
        .I1(\candidate_reg_n_0_[21] ),
        .I2(Q[20]),
        .I3(\candidate_reg_n_0_[20] ),
        .O(\candidate[29]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_35 
       (.I0(Q[19]),
        .I1(\candidate_reg_n_0_[19] ),
        .I2(Q[18]),
        .I3(\candidate_reg_n_0_[18] ),
        .O(\candidate[29]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_36 
       (.I0(Q[17]),
        .I1(\candidate_reg_n_0_[17] ),
        .I2(Q[16]),
        .I3(\candidate_reg_n_0_[16] ),
        .O(\candidate[29]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_37 
       (.I0(\candidate_reg_n_0_[23] ),
        .I1(Q[23]),
        .I2(\candidate_reg_n_0_[22] ),
        .I3(Q[22]),
        .O(\candidate[29]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_38 
       (.I0(\candidate_reg_n_0_[21] ),
        .I1(Q[21]),
        .I2(\candidate_reg_n_0_[20] ),
        .I3(Q[20]),
        .O(\candidate[29]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_39 
       (.I0(\candidate_reg_n_0_[19] ),
        .I1(Q[19]),
        .I2(\candidate_reg_n_0_[18] ),
        .I3(Q[18]),
        .O(\candidate[29]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_40 
       (.I0(\candidate_reg_n_0_[17] ),
        .I1(Q[17]),
        .I2(\candidate_reg_n_0_[16] ),
        .I3(Q[16]),
        .O(\candidate[29]_i_40_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_42 
       (.I0(Q[15]),
        .I1(\npki_reg[30]_0 [16]),
        .I2(Q[14]),
        .I3(\npki_reg[30]_0 [15]),
        .O(\candidate[29]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_43 
       (.I0(Q[13]),
        .I1(\npki_reg[30]_0 [14]),
        .I2(Q[12]),
        .I3(\npki_reg[30]_0 [13]),
        .O(\candidate[29]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_44 
       (.I0(Q[11]),
        .I1(\npki_reg[30]_0 [12]),
        .I2(Q[10]),
        .I3(\npki_reg[30]_0 [11]),
        .O(\candidate[29]_i_44_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_45 
       (.I0(Q[9]),
        .I1(\npki_reg[30]_0 [10]),
        .I2(Q[8]),
        .I3(\npki_reg[30]_0 [9]),
        .O(\candidate[29]_i_45_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_46 
       (.I0(\npki_reg[30]_0 [16]),
        .I1(Q[15]),
        .I2(\npki_reg[30]_0 [15]),
        .I3(Q[14]),
        .O(\candidate[29]_i_46_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_47 
       (.I0(\npki_reg[30]_0 [14]),
        .I1(Q[13]),
        .I2(\npki_reg[30]_0 [13]),
        .I3(Q[12]),
        .O(\candidate[29]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_48 
       (.I0(\npki_reg[30]_0 [12]),
        .I1(Q[11]),
        .I2(\npki_reg[30]_0 [11]),
        .I3(Q[10]),
        .O(\candidate[29]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_49 
       (.I0(\npki_reg[30]_0 [10]),
        .I1(Q[9]),
        .I2(\npki_reg[30]_0 [9]),
        .I3(Q[8]),
        .O(\candidate[29]_i_49_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_52 
       (.I0(\candidate_reg[29]_i_87_n_3 ),
        .I1(\npki_reg_n_0_[31] ),
        .O(\candidate[29]_i_52_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \candidate[29]_i_53 
       (.I0(\candidate_reg[29]_i_87_n_3 ),
        .I1(\npki_reg_n_0_[30] ),
        .O(\candidate[29]_i_53_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_54 
       (.I0(\npki_reg_n_0_[29] ),
        .I1(threshold_delta[31]),
        .O(\candidate[29]_i_54_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_55 
       (.I0(\npki_reg_n_0_[28] ),
        .I1(threshold_delta[30]),
        .O(\candidate[29]_i_55_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_56 
       (.I0(\npki_reg_n_0_[27] ),
        .I1(threshold_delta[29]),
        .O(\candidate[29]_i_56_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_57 
       (.I0(\npki_reg_n_0_[26] ),
        .I1(threshold_delta[28]),
        .O(\candidate[29]_i_57_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_58 
       (.I0(\npki_reg_n_0_[25] ),
        .I1(threshold_delta[27]),
        .O(\candidate[29]_i_58_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_59 
       (.I0(\npki_reg_n_0_[24] ),
        .I1(threshold_delta[26]),
        .O(\candidate[29]_i_59_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_61 
       (.I0(Q[15]),
        .I1(\candidate_reg_n_0_[15] ),
        .I2(Q[14]),
        .I3(\candidate_reg_n_0_[14] ),
        .O(\candidate[29]_i_61_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_62 
       (.I0(Q[13]),
        .I1(\candidate_reg_n_0_[13] ),
        .I2(Q[12]),
        .I3(\candidate_reg_n_0_[12] ),
        .O(\candidate[29]_i_62_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_63 
       (.I0(Q[11]),
        .I1(\candidate_reg_n_0_[11] ),
        .I2(Q[10]),
        .I3(\candidate_reg_n_0_[10] ),
        .O(\candidate[29]_i_63_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_64 
       (.I0(Q[9]),
        .I1(\candidate_reg_n_0_[9] ),
        .I2(Q[8]),
        .I3(\candidate_reg_n_0_[8] ),
        .O(\candidate[29]_i_64_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_65 
       (.I0(\candidate_reg_n_0_[15] ),
        .I1(Q[15]),
        .I2(\candidate_reg_n_0_[14] ),
        .I3(Q[14]),
        .O(\candidate[29]_i_65_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_66 
       (.I0(\candidate_reg_n_0_[13] ),
        .I1(Q[13]),
        .I2(\candidate_reg_n_0_[12] ),
        .I3(Q[12]),
        .O(\candidate[29]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_67 
       (.I0(\candidate_reg_n_0_[11] ),
        .I1(Q[11]),
        .I2(\candidate_reg_n_0_[10] ),
        .I3(Q[10]),
        .O(\candidate[29]_i_67_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_68 
       (.I0(\candidate_reg_n_0_[9] ),
        .I1(Q[9]),
        .I2(\candidate_reg_n_0_[8] ),
        .I3(Q[8]),
        .O(\candidate[29]_i_68_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_69 
       (.I0(Q[7]),
        .I1(\npki_reg[30]_0 [8]),
        .I2(Q[6]),
        .I3(\npki_reg[30]_0 [7]),
        .O(\candidate[29]_i_69_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_7 
       (.I0(Q[29]),
        .I1(threshold[30]),
        .I2(Q[28]),
        .I3(\npki_reg[30]_0 [29]),
        .O(\candidate[29]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_70 
       (.I0(Q[5]),
        .I1(\npki_reg[30]_0 [6]),
        .I2(Q[4]),
        .I3(\npki_reg[30]_0 [5]),
        .O(\candidate[29]_i_70_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_71 
       (.I0(Q[3]),
        .I1(\npki_reg[30]_0 [4]),
        .I2(Q[2]),
        .I3(\npki_reg[30]_0 [3]),
        .O(\candidate[29]_i_71_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_72 
       (.I0(Q[1]),
        .I1(\npki_reg[30]_0 [2]),
        .I2(Q[0]),
        .I3(\npki_reg[30]_0 [1]),
        .O(\candidate[29]_i_72_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_73 
       (.I0(\npki_reg[30]_0 [8]),
        .I1(Q[7]),
        .I2(\npki_reg[30]_0 [7]),
        .I3(Q[6]),
        .O(\candidate[29]_i_73_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_74 
       (.I0(\npki_reg[30]_0 [6]),
        .I1(Q[5]),
        .I2(\npki_reg[30]_0 [5]),
        .I3(Q[4]),
        .O(\candidate[29]_i_74_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_75 
       (.I0(\npki_reg[30]_0 [4]),
        .I1(Q[3]),
        .I2(\npki_reg[30]_0 [3]),
        .I3(Q[2]),
        .O(\candidate[29]_i_75_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_76 
       (.I0(\npki_reg[30]_0 [2]),
        .I1(Q[1]),
        .I2(\npki_reg[30]_0 [1]),
        .I3(Q[0]),
        .O(\candidate[29]_i_76_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_79 
       (.I0(\npki_reg_n_0_[23] ),
        .I1(threshold_delta[25]),
        .O(\candidate[29]_i_79_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_8 
       (.I0(Q[27]),
        .I1(\npki_reg[30]_0 [28]),
        .I2(Q[26]),
        .I3(\npki_reg[30]_0 [27]),
        .O(\candidate[29]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_80 
       (.I0(\npki_reg_n_0_[22] ),
        .I1(threshold_delta[24]),
        .O(\candidate[29]_i_80_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_81 
       (.I0(\npki_reg_n_0_[21] ),
        .I1(threshold_delta[23]),
        .O(\candidate[29]_i_81_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_82 
       (.I0(\npki_reg_n_0_[20] ),
        .I1(threshold_delta[22]),
        .O(\candidate[29]_i_82_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_83 
       (.I0(\npki_reg_n_0_[19] ),
        .I1(threshold_delta[21]),
        .O(\candidate[29]_i_83_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_84 
       (.I0(\npki_reg_n_0_[18] ),
        .I1(threshold_delta[20]),
        .O(\candidate[29]_i_84_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_85 
       (.I0(\npki_reg_n_0_[17] ),
        .I1(threshold_delta[19]),
        .O(\candidate[29]_i_85_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \candidate[29]_i_86 
       (.I0(\npki_reg_n_0_[16] ),
        .I1(threshold_delta[18]),
        .O(\candidate[29]_i_86_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_9 
       (.I0(Q[25]),
        .I1(\npki_reg[30]_0 [26]),
        .I2(Q[24]),
        .I3(\npki_reg[30]_0 [25]),
        .O(\candidate[29]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_90 
       (.I0(Q[7]),
        .I1(\candidate_reg_n_0_[7] ),
        .I2(Q[6]),
        .I3(\candidate_reg_n_0_[6] ),
        .O(\candidate[29]_i_90_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_91 
       (.I0(Q[5]),
        .I1(\candidate_reg_n_0_[5] ),
        .I2(Q[4]),
        .I3(\candidate_reg_n_0_[4] ),
        .O(\candidate[29]_i_91_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_92 
       (.I0(Q[3]),
        .I1(\candidate_reg_n_0_[3] ),
        .I2(Q[2]),
        .I3(\candidate_reg_n_0_[2] ),
        .O(\candidate[29]_i_92_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \candidate[29]_i_93 
       (.I0(Q[1]),
        .I1(\candidate_reg_n_0_[1] ),
        .I2(Q[0]),
        .I3(\candidate_reg_n_0_[0] ),
        .O(\candidate[29]_i_93_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_94 
       (.I0(\candidate_reg_n_0_[7] ),
        .I1(Q[7]),
        .I2(\candidate_reg_n_0_[6] ),
        .I3(Q[6]),
        .O(\candidate[29]_i_94_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_95 
       (.I0(\candidate_reg_n_0_[5] ),
        .I1(Q[5]),
        .I2(\candidate_reg_n_0_[4] ),
        .I3(Q[4]),
        .O(\candidate[29]_i_95_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_96 
       (.I0(\candidate_reg_n_0_[3] ),
        .I1(Q[3]),
        .I2(\candidate_reg_n_0_[2] ),
        .I3(Q[2]),
        .O(\candidate[29]_i_96_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \candidate[29]_i_97 
       (.I0(\candidate_reg_n_0_[1] ),
        .I1(Q[1]),
        .I2(\candidate_reg_n_0_[0] ),
        .I3(Q[0]),
        .O(\candidate[29]_i_97_n_0 ));
  FDRE \candidate_reg[0] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[0]),
        .Q(\candidate_reg_n_0_[0] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[10] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[10]),
        .Q(\candidate_reg_n_0_[10] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[11] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[11]),
        .Q(\candidate_reg_n_0_[11] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[12] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[12]),
        .Q(\candidate_reg_n_0_[12] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[13] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[13]),
        .Q(\candidate_reg_n_0_[13] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[14] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[14]),
        .Q(\candidate_reg_n_0_[14] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[15] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[15]),
        .Q(\candidate_reg_n_0_[15] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[16] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[16]),
        .Q(\candidate_reg_n_0_[16] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[17] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[17]),
        .Q(\candidate_reg_n_0_[17] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[18] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[18]),
        .Q(\candidate_reg_n_0_[18] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[19] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[19]),
        .Q(\candidate_reg_n_0_[19] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[1] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[1]),
        .Q(\candidate_reg_n_0_[1] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[20] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[20]),
        .Q(\candidate_reg_n_0_[20] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[21] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[21]),
        .Q(\candidate_reg_n_0_[21] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[22] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[22]),
        .Q(\candidate_reg_n_0_[22] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[23] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[23]),
        .Q(\candidate_reg_n_0_[23] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[24] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[24]),
        .Q(\candidate_reg_n_0_[24] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[25] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[25]),
        .Q(\candidate_reg_n_0_[25] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[26] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[26]),
        .Q(\candidate_reg_n_0_[26] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[27] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[27]),
        .Q(\candidate_reg_n_0_[27] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[28] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[28]),
        .Q(\candidate_reg_n_0_[28] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[29] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[29]),
        .Q(\candidate_reg_n_0_[29] ),
        .R(\candidate[29]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_108 
       (.CI(\candidate_reg[29]_i_109_n_0 ),
        .CO({\candidate_reg[29]_i_108_n_0 ,\candidate_reg[29]_i_108_n_1 ,\candidate_reg[29]_i_108_n_2 ,\candidate_reg[29]_i_108_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[23] ,\spki_reg_n_0_[22] ,\spki_reg_n_0_[21] ,\spki_reg_n_0_[20] }),
        .O(threshold_delta[23:20]),
        .S({\candidate[29]_i_128_n_0 ,\candidate[29]_i_129_n_0 ,\candidate[29]_i_130_n_0 ,\candidate[29]_i_131_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_109 
       (.CI(\candidate_reg[29]_i_126_n_0 ),
        .CO({\candidate_reg[29]_i_109_n_0 ,\candidate_reg[29]_i_109_n_1 ,\candidate_reg[29]_i_109_n_2 ,\candidate_reg[29]_i_109_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[19] ,\spki_reg_n_0_[18] ,\spki_reg_n_0_[17] ,\spki_reg_n_0_[16] }),
        .O(threshold_delta[19:16]),
        .S({\candidate[29]_i_132_n_0 ,\candidate[29]_i_133_n_0 ,\candidate[29]_i_134_n_0 ,\candidate[29]_i_135_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_126 
       (.CI(\candidate_reg[29]_i_127_n_0 ),
        .CO({\candidate_reg[29]_i_126_n_0 ,\candidate_reg[29]_i_126_n_1 ,\candidate_reg[29]_i_126_n_2 ,\candidate_reg[29]_i_126_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[15] ,\spki_reg_n_0_[14] ,\spki_reg_n_0_[13] ,\spki_reg_n_0_[12] }),
        .O(threshold_delta[15:12]),
        .S({\candidate[29]_i_138_n_0 ,\candidate[29]_i_139_n_0 ,\candidate[29]_i_140_n_0 ,\candidate[29]_i_141_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_127 
       (.CI(\candidate_reg[29]_i_136_n_0 ),
        .CO({\candidate_reg[29]_i_127_n_0 ,\candidate_reg[29]_i_127_n_1 ,\candidate_reg[29]_i_127_n_2 ,\candidate_reg[29]_i_127_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[11] ,\spki_reg_n_0_[10] ,\spki_reg_n_0_[9] ,\spki_reg_n_0_[8] }),
        .O(threshold_delta[11:8]),
        .S({\candidate[29]_i_142_n_0 ,\candidate[29]_i_143_n_0 ,\candidate[29]_i_144_n_0 ,\candidate[29]_i_145_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_136 
       (.CI(\candidate_reg[29]_i_137_n_0 ),
        .CO({\candidate_reg[29]_i_136_n_0 ,\candidate_reg[29]_i_136_n_1 ,\candidate_reg[29]_i_136_n_2 ,\candidate_reg[29]_i_136_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[7] ,\spki_reg_n_0_[6] ,\spki_reg_n_0_[5] ,\spki_reg_n_0_[4] }),
        .O(threshold_delta[7:4]),
        .S({\candidate[29]_i_146_n_0 ,\candidate[29]_i_147_n_0 ,\candidate[29]_i_148_n_0 ,\candidate[29]_i_149_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_137 
       (.CI(1'b0),
        .CO({\candidate_reg[29]_i_137_n_0 ,\candidate_reg[29]_i_137_n_1 ,\candidate_reg[29]_i_137_n_2 ,\candidate_reg[29]_i_137_n_3 }),
        .CYINIT(1'b1),
        .DI({\spki_reg_n_0_[3] ,\spki_reg_n_0_[2] ,\spki_reg_n_0_[1] ,\spki_reg_n_0_[0] }),
        .O({threshold_delta[3:2],\NLW_candidate_reg[29]_i_137_O_UNCONNECTED [1:0]}),
        .S({\candidate[29]_i_150_n_0 ,\candidate[29]_i_151_n_0 ,\candidate[29]_i_152_n_0 ,\candidate[29]_i_153_n_0 }));
  CARRY4 \candidate_reg[29]_i_14 
       (.CI(\candidate_reg[29]_i_32_n_0 ),
        .CO({\candidate_reg[29]_i_14_n_0 ,\candidate_reg[29]_i_14_n_1 ,\candidate_reg[29]_i_14_n_2 ,\candidate_reg[29]_i_14_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate[29]_i_33_n_0 ,\candidate[29]_i_34_n_0 ,\candidate[29]_i_35_n_0 ,\candidate[29]_i_36_n_0 }),
        .O(\NLW_candidate_reg[29]_i_14_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_37_n_0 ,\candidate[29]_i_38_n_0 ,\candidate[29]_i_39_n_0 ,\candidate[29]_i_40_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_21 
       (.CI(\candidate_reg[29]_i_41_n_0 ),
        .CO({\candidate_reg[29]_i_21_n_0 ,\candidate_reg[29]_i_21_n_1 ,\candidate_reg[29]_i_21_n_2 ,\candidate_reg[29]_i_21_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate[29]_i_42_n_0 ,\candidate[29]_i_43_n_0 ,\candidate[29]_i_44_n_0 ,\candidate[29]_i_45_n_0 }),
        .O(\NLW_candidate_reg[29]_i_21_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_46_n_0 ,\candidate[29]_i_47_n_0 ,\candidate[29]_i_48_n_0 ,\candidate[29]_i_49_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_30 
       (.CI(\candidate_reg[29]_i_31_n_0 ),
        .CO({\NLW_candidate_reg[29]_i_30_CO_UNCONNECTED [3],\candidate_reg[29]_i_30_n_1 ,\candidate_reg[29]_i_30_n_2 ,\candidate_reg[29]_i_30_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\npki_reg_n_0_[30] ,\npki_reg_n_0_[29] ,\npki_reg_n_0_[28] }),
        .O({threshold,\npki_reg[30]_0 [29:28]}),
        .S({\candidate[29]_i_52_n_0 ,\candidate[29]_i_53_n_0 ,\candidate[29]_i_54_n_0 ,\candidate[29]_i_55_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_31 
       (.CI(\candidate_reg[29]_i_50_n_0 ),
        .CO({\candidate_reg[29]_i_31_n_0 ,\candidate_reg[29]_i_31_n_1 ,\candidate_reg[29]_i_31_n_2 ,\candidate_reg[29]_i_31_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[27] ,\npki_reg_n_0_[26] ,\npki_reg_n_0_[25] ,\npki_reg_n_0_[24] }),
        .O(\npki_reg[30]_0 [27:24]),
        .S({\candidate[29]_i_56_n_0 ,\candidate[29]_i_57_n_0 ,\candidate[29]_i_58_n_0 ,\candidate[29]_i_59_n_0 }));
  CARRY4 \candidate_reg[29]_i_32 
       (.CI(\candidate_reg[29]_i_60_n_0 ),
        .CO({\candidate_reg[29]_i_32_n_0 ,\candidate_reg[29]_i_32_n_1 ,\candidate_reg[29]_i_32_n_2 ,\candidate_reg[29]_i_32_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate[29]_i_61_n_0 ,\candidate[29]_i_62_n_0 ,\candidate[29]_i_63_n_0 ,\candidate[29]_i_64_n_0 }),
        .O(\NLW_candidate_reg[29]_i_32_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_65_n_0 ,\candidate[29]_i_66_n_0 ,\candidate[29]_i_67_n_0 ,\candidate[29]_i_68_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_4 
       (.CI(\candidate_reg[29]_i_6_n_0 ),
        .CO({candidate2,\candidate_reg[29]_i_4_n_1 ,\candidate_reg[29]_i_4_n_2 ,\candidate_reg[29]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\candidate[29]_i_7_n_0 ,\candidate[29]_i_8_n_0 ,\candidate[29]_i_9_n_0 }),
        .O(\NLW_candidate_reg[29]_i_4_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_10_n_0 ,\candidate[29]_i_11_n_0 ,\candidate[29]_i_12_n_0 ,\candidate[29]_i_13_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_41 
       (.CI(1'b0),
        .CO({\candidate_reg[29]_i_41_n_0 ,\candidate_reg[29]_i_41_n_1 ,\candidate_reg[29]_i_41_n_2 ,\candidate_reg[29]_i_41_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate[29]_i_69_n_0 ,\candidate[29]_i_70_n_0 ,\candidate[29]_i_71_n_0 ,\candidate[29]_i_72_n_0 }),
        .O(\NLW_candidate_reg[29]_i_41_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_73_n_0 ,\candidate[29]_i_74_n_0 ,\candidate[29]_i_75_n_0 ,\candidate[29]_i_76_n_0 }));
  CARRY4 \candidate_reg[29]_i_5 
       (.CI(\candidate_reg[29]_i_14_n_0 ),
        .CO({\NLW_candidate_reg[29]_i_5_CO_UNCONNECTED [3],candidate1,\candidate_reg[29]_i_5_n_2 ,\candidate_reg[29]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\candidate[29]_i_15_n_0 ,\candidate[29]_i_16_n_0 ,\candidate[29]_i_17_n_0 }),
        .O(\NLW_candidate_reg[29]_i_5_O_UNCONNECTED [3:0]),
        .S({1'b0,\candidate[29]_i_18_n_0 ,\candidate[29]_i_19_n_0 ,\candidate[29]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_50 
       (.CI(\candidate_reg[29]_i_51_n_0 ),
        .CO({\candidate_reg[29]_i_50_n_0 ,\candidate_reg[29]_i_50_n_1 ,\candidate_reg[29]_i_50_n_2 ,\candidate_reg[29]_i_50_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[23] ,\npki_reg_n_0_[22] ,\npki_reg_n_0_[21] ,\npki_reg_n_0_[20] }),
        .O(\npki_reg[30]_0 [23:20]),
        .S({\candidate[29]_i_79_n_0 ,\candidate[29]_i_80_n_0 ,\candidate[29]_i_81_n_0 ,\candidate[29]_i_82_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_51 
       (.CI(\candidate_reg[29]_i_77_n_0 ),
        .CO({\candidate_reg[29]_i_51_n_0 ,\candidate_reg[29]_i_51_n_1 ,\candidate_reg[29]_i_51_n_2 ,\candidate_reg[29]_i_51_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[19] ,\npki_reg_n_0_[18] ,\npki_reg_n_0_[17] ,\npki_reg_n_0_[16] }),
        .O(\npki_reg[30]_0 [19:16]),
        .S({\candidate[29]_i_83_n_0 ,\candidate[29]_i_84_n_0 ,\candidate[29]_i_85_n_0 ,\candidate[29]_i_86_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_6 
       (.CI(\candidate_reg[29]_i_21_n_0 ),
        .CO({\candidate_reg[29]_i_6_n_0 ,\candidate_reg[29]_i_6_n_1 ,\candidate_reg[29]_i_6_n_2 ,\candidate_reg[29]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate[29]_i_22_n_0 ,\candidate[29]_i_23_n_0 ,\candidate[29]_i_24_n_0 ,\candidate[29]_i_25_n_0 }),
        .O(\NLW_candidate_reg[29]_i_6_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_26_n_0 ,\candidate[29]_i_27_n_0 ,\candidate[29]_i_28_n_0 ,\candidate[29]_i_29_n_0 }));
  CARRY4 \candidate_reg[29]_i_60 
       (.CI(1'b0),
        .CO({\candidate_reg[29]_i_60_n_0 ,\candidate_reg[29]_i_60_n_1 ,\candidate_reg[29]_i_60_n_2 ,\candidate_reg[29]_i_60_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate[29]_i_90_n_0 ,\candidate[29]_i_91_n_0 ,\candidate[29]_i_92_n_0 ,\candidate[29]_i_93_n_0 }),
        .O(\NLW_candidate_reg[29]_i_60_O_UNCONNECTED [3:0]),
        .S({\candidate[29]_i_94_n_0 ,\candidate[29]_i_95_n_0 ,\candidate[29]_i_96_n_0 ,\candidate[29]_i_97_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_77 
       (.CI(\candidate_reg[29]_i_78_n_0 ),
        .CO({\candidate_reg[29]_i_77_n_0 ,\candidate_reg[29]_i_77_n_1 ,\candidate_reg[29]_i_77_n_2 ,\candidate_reg[29]_i_77_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[15] ,\npki_reg_n_0_[14] ,\npki_reg_n_0_[13] ,\npki_reg_n_0_[12] }),
        .O(\npki_reg[30]_0 [15:12]),
        .S({\candidate[29]_i_100_n_0 ,\candidate[29]_i_101_n_0 ,\candidate[29]_i_102_n_0 ,\candidate[29]_i_103_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_78 
       (.CI(\candidate_reg[29]_i_98_n_0 ),
        .CO({\candidate_reg[29]_i_78_n_0 ,\candidate_reg[29]_i_78_n_1 ,\candidate_reg[29]_i_78_n_2 ,\candidate_reg[29]_i_78_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[11] ,\npki_reg_n_0_[10] ,\npki_reg_n_0_[9] ,\npki_reg_n_0_[8] }),
        .O(\npki_reg[30]_0 [11:8]),
        .S({\candidate[29]_i_104_n_0 ,\candidate[29]_i_105_n_0 ,\candidate[29]_i_106_n_0 ,\candidate[29]_i_107_n_0 }));
  CARRY4 \candidate_reg[29]_i_87 
       (.CI(\candidate_reg[29]_i_88_n_0 ),
        .CO({\NLW_candidate_reg[29]_i_87_CO_UNCONNECTED [3:1],\candidate_reg[29]_i_87_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_candidate_reg[29]_i_87_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_88 
       (.CI(\candidate_reg[29]_i_89_n_0 ),
        .CO({\candidate_reg[29]_i_88_n_0 ,\candidate_reg[29]_i_88_n_1 ,\candidate_reg[29]_i_88_n_2 ,\candidate_reg[29]_i_88_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[31] ,\spki_reg_n_0_[30] ,\spki_reg_n_0_[29] ,\spki_reg_n_0_[28] }),
        .O(threshold_delta[31:28]),
        .S({\candidate[29]_i_110_n_0 ,\candidate[29]_i_111_n_0 ,\candidate[29]_i_112_n_0 ,\candidate[29]_i_113_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_89 
       (.CI(\candidate_reg[29]_i_108_n_0 ),
        .CO({\candidate_reg[29]_i_89_n_0 ,\candidate_reg[29]_i_89_n_1 ,\candidate_reg[29]_i_89_n_2 ,\candidate_reg[29]_i_89_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[27] ,\spki_reg_n_0_[26] ,\spki_reg_n_0_[25] ,\spki_reg_n_0_[24] }),
        .O(threshold_delta[27:24]),
        .S({\candidate[29]_i_114_n_0 ,\candidate[29]_i_115_n_0 ,\candidate[29]_i_116_n_0 ,\candidate[29]_i_117_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_98 
       (.CI(\candidate_reg[29]_i_99_n_0 ),
        .CO({\candidate_reg[29]_i_98_n_0 ,\candidate_reg[29]_i_98_n_1 ,\candidate_reg[29]_i_98_n_2 ,\candidate_reg[29]_i_98_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[7] ,\npki_reg_n_0_[6] ,\npki_reg_n_0_[5] ,\npki_reg_n_0_[4] }),
        .O(\npki_reg[30]_0 [7:4]),
        .S({\candidate[29]_i_118_n_0 ,\candidate[29]_i_119_n_0 ,\candidate[29]_i_120_n_0 ,\candidate[29]_i_121_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \candidate_reg[29]_i_99 
       (.CI(1'b0),
        .CO({\candidate_reg[29]_i_99_n_0 ,\candidate_reg[29]_i_99_n_1 ,\candidate_reg[29]_i_99_n_2 ,\candidate_reg[29]_i_99_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[3] ,\npki_reg_n_0_[2] ,\npki_reg_n_0_[1] ,\npki_reg_n_0_[0] }),
        .O(\npki_reg[30]_0 [3:0]),
        .S({\candidate[29]_i_122_n_0 ,\candidate[29]_i_123_n_0 ,\candidate[29]_i_124_n_0 ,\candidate[29]_i_125_n_0 }));
  FDRE \candidate_reg[2] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[2]),
        .Q(\candidate_reg_n_0_[2] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[3] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[3]),
        .Q(\candidate_reg_n_0_[3] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[4] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[4]),
        .Q(\candidate_reg_n_0_[4] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[5] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[5]),
        .Q(\candidate_reg_n_0_[5] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[6] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[6]),
        .Q(\candidate_reg_n_0_[6] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[7] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[7]),
        .Q(\candidate_reg_n_0_[7] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[8] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[8]),
        .Q(\candidate_reg_n_0_[8] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_reg[9] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(Q[9]),
        .Q(\candidate_reg_n_0_[9] ),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[0] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[0]),
        .Q(candidate_width__0[0]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[10] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[10]),
        .Q(candidate_width__0[10]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[11] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[11]),
        .Q(candidate_width__0[11]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[12] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[12]),
        .Q(candidate_width__0[12]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[13] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[13]),
        .Q(candidate_width__0[13]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[14] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[14]),
        .Q(candidate_width__0[14]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[15] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[15]),
        .Q(candidate_width__0[15]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[1] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[1]),
        .Q(candidate_width__0[1]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[2] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[2]),
        .Q(candidate_width__0[2]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[3] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[3]),
        .Q(candidate_width__0[3]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[4] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[4]),
        .Q(candidate_width__0[4]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[5] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[5]),
        .Q(candidate_width__0[5]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[6] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[6]),
        .Q(candidate_width__0[6]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[7] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[7]),
        .Q(candidate_width__0[7]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[8] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[8]),
        .Q(candidate_width__0[8]),
        .R(\candidate[29]_i_1_n_0 ));
  FDRE \candidate_width_reg[9] 
       (.C(aclk),
        .CE(\candidate[29]_i_2_n_0 ),
        .D(width_run_reg[9]),
        .Q(candidate_width__0[9]),
        .R(\candidate[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FFFFFF020000)) 
    \elapsed[0]_i_1 
       (.I0(\FSM_onehot_state[1]_i_3_n_0 ),
        .I1(state1),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(learn_max),
        .I4(p_1_in__0[0]),
        .I5(\elapsed_reg_n_0_[0] ),
        .O(\elapsed[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[10]_i_1 
       (.I0(\elapsed_reg_n_0_[10] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[10]),
        .O(next_elapsed[10]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[11]_i_1 
       (.I0(\elapsed_reg_n_0_[11] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[11]),
        .O(next_elapsed[11]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[12]_i_1 
       (.I0(\elapsed_reg_n_0_[12] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[12]),
        .O(next_elapsed[12]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[13]_i_1 
       (.I0(\elapsed_reg_n_0_[13] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[13]),
        .O(next_elapsed[13]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[14]_i_1 
       (.I0(\elapsed_reg_n_0_[14] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[14]),
        .O(next_elapsed[14]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[15]_i_1 
       (.I0(\elapsed_reg_n_0_[15] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[15]),
        .O(next_elapsed[15]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[16]_i_1 
       (.I0(\elapsed_reg_n_0_[16] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[16]),
        .O(next_elapsed[16]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[17]_i_1 
       (.I0(\elapsed_reg_n_0_[17] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[17]),
        .O(next_elapsed[17]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[18]_i_1 
       (.I0(\elapsed_reg_n_0_[18] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[18]),
        .O(next_elapsed[18]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[19]_i_1 
       (.I0(\elapsed_reg_n_0_[19] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[19]),
        .O(next_elapsed[19]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[1]_i_1 
       (.I0(\elapsed_reg_n_0_[1] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[1]),
        .O(next_elapsed[1]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[20]_i_1 
       (.I0(\elapsed_reg_n_0_[20] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[20]),
        .O(next_elapsed[20]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[21]_i_1 
       (.I0(\elapsed_reg_n_0_[21] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[21]),
        .O(next_elapsed[21]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[22]_i_1 
       (.I0(\elapsed_reg_n_0_[22] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[22]),
        .O(next_elapsed[22]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[23]_i_1 
       (.I0(\elapsed_reg_n_0_[23] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[23]),
        .O(next_elapsed[23]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[24]_i_1 
       (.I0(\elapsed_reg_n_0_[24] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[24]),
        .O(next_elapsed[24]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[25]_i_1 
       (.I0(\elapsed_reg_n_0_[25] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[25]),
        .O(next_elapsed[25]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[26]_i_1 
       (.I0(\elapsed_reg_n_0_[26] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[26]),
        .O(next_elapsed[26]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[27]_i_1 
       (.I0(\elapsed_reg_n_0_[27] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[27]),
        .O(next_elapsed[27]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[28]_i_1 
       (.I0(\elapsed_reg_n_0_[28] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[28]),
        .O(next_elapsed[28]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[29]_i_1 
       (.I0(\elapsed_reg_n_0_[29] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[29]),
        .O(next_elapsed[29]));
  LUT3 #(
    .INIT(8'hB8)) 
    \elapsed[2]_i_1 
       (.I0(\elapsed_reg_n_0_[2] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[2]),
        .O(next_elapsed[2]));
  LUT4 #(
    .INIT(16'hF4FF)) 
    \elapsed[2]_i_2 
       (.I0(\elapsed[31]_i_4_n_0 ),
        .I1(\elapsed[31]_i_5_n_0 ),
        .I2(\elapsed[31]_i_6_n_0 ),
        .I3(\elapsed[31]_i_7_n_0 ),
        .O(\elapsed[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[30]_i_1 
       (.I0(\elapsed_reg_n_0_[30] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[30]),
        .O(next_elapsed[30]));
  LUT5 #(
    .INIT(32'hFB00FFFF)) 
    \elapsed[31]_i_1 
       (.I0(state1),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(learn_max),
        .I3(p_1_in__0[0]),
        .I4(aresetn),
        .O(\elapsed[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \elapsed[31]_i_10 
       (.I0(\elapsed_reg_n_0_[13] ),
        .I1(\elapsed_reg_n_0_[0] ),
        .I2(\elapsed_reg_n_0_[14] ),
        .I3(\elapsed_reg_n_0_[15] ),
        .O(\elapsed[31]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \elapsed[31]_i_11 
       (.I0(\elapsed_reg_n_0_[18] ),
        .I1(\elapsed_reg_n_0_[31] ),
        .I2(\elapsed_reg_n_0_[16] ),
        .I3(\elapsed_reg_n_0_[17] ),
        .O(\elapsed[31]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \elapsed[31]_i_12 
       (.I0(\elapsed_reg_n_0_[27] ),
        .I1(\elapsed_reg_n_0_[30] ),
        .I2(\elapsed_reg_n_0_[28] ),
        .I3(\elapsed_reg_n_0_[29] ),
        .O(\elapsed[31]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0000000075770000)) 
    \elapsed[31]_i_2 
       (.I0(det_v),
        .I1(\learn_max_reg[29]_2 ),
        .I2(m_axis_tready),
        .I3(\elapsed_reg[1]_0 ),
        .I4(mwi_v),
        .I5(learn_max),
        .O(p_1_in__0[31]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAAAAAAAA)) 
    \elapsed[31]_i_3 
       (.I0(\elapsed_reg_n_0_[31] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[31]),
        .O(next_elapsed[31]));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \elapsed[31]_i_4 
       (.I0(\elapsed_reg_n_0_[7] ),
        .I1(\elapsed_reg_n_0_[6] ),
        .I2(\elapsed_reg_n_0_[8] ),
        .I3(\elapsed_reg_n_0_[5] ),
        .I4(\elapsed[31]_i_9_n_0 ),
        .O(\elapsed[31]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \elapsed[31]_i_5 
       (.I0(\elapsed_reg_n_0_[11] ),
        .I1(\elapsed_reg_n_0_[10] ),
        .I2(\elapsed_reg_n_0_[12] ),
        .I3(\elapsed_reg_n_0_[9] ),
        .I4(\elapsed[31]_i_10_n_0 ),
        .O(\elapsed[31]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \elapsed[31]_i_6 
       (.I0(\elapsed_reg_n_0_[21] ),
        .I1(\elapsed_reg_n_0_[20] ),
        .I2(\elapsed_reg_n_0_[22] ),
        .I3(\elapsed_reg_n_0_[19] ),
        .I4(\elapsed[31]_i_11_n_0 ),
        .O(\elapsed[31]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \elapsed[31]_i_7 
       (.I0(\elapsed_reg_n_0_[25] ),
        .I1(\elapsed_reg_n_0_[24] ),
        .I2(\elapsed_reg_n_0_[26] ),
        .I3(\elapsed_reg_n_0_[23] ),
        .I4(\elapsed[31]_i_12_n_0 ),
        .O(\elapsed[31]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \elapsed[31]_i_9 
       (.I0(\elapsed_reg_n_0_[3] ),
        .I1(\elapsed_reg_n_0_[4] ),
        .I2(\elapsed_reg_n_0_[1] ),
        .I3(\elapsed_reg_n_0_[2] ),
        .O(\elapsed[31]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h00F2FFFF00F20000)) 
    \elapsed[3]_i_1 
       (.I0(\FSM_onehot_state[1]_i_3_n_0 ),
        .I1(state1),
        .I2(learn_max),
        .I3(\elapsed[3]_i_2_n_0 ),
        .I4(p_1_in__0[0]),
        .I5(\elapsed_reg_n_0_[3] ),
        .O(\elapsed[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT4 #(
    .INIT(16'h0047)) 
    \elapsed[3]_i_2 
       (.I0(\elapsed_reg_n_0_[3] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[3]),
        .I3(learn_max),
        .O(\elapsed[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[4]_i_1 
       (.I0(\elapsed_reg_n_0_[4] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[4]),
        .O(next_elapsed[4]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[5]_i_1 
       (.I0(\elapsed_reg_n_0_[5] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[5]),
        .O(next_elapsed[5]));
  LUT6 #(
    .INIT(64'h00F2FFFF00F20000)) 
    \elapsed[6]_i_1 
       (.I0(\FSM_onehot_state[1]_i_3_n_0 ),
        .I1(state1),
        .I2(learn_max),
        .I3(\elapsed[6]_i_2_n_0 ),
        .I4(p_1_in__0[0]),
        .I5(\elapsed_reg_n_0_[6] ),
        .O(\elapsed[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT4 #(
    .INIT(16'h0151)) 
    \elapsed[6]_i_2 
       (.I0(learn_max),
        .I1(next_elapsed0[6]),
        .I2(\elapsed[2]_i_2_n_0 ),
        .I3(\elapsed_reg_n_0_[6] ),
        .O(\elapsed[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[7]_i_1 
       (.I0(\elapsed_reg_n_0_[7] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[7]),
        .O(next_elapsed[7]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[8]_i_1 
       (.I0(\elapsed_reg_n_0_[8] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[8]),
        .O(next_elapsed[8]));
  LUT6 #(
    .INIT(64'hAAEFAAAAAA20AAAA)) 
    \elapsed[9]_i_1 
       (.I0(\elapsed_reg_n_0_[9] ),
        .I1(\elapsed[31]_i_4_n_0 ),
        .I2(\elapsed[31]_i_5_n_0 ),
        .I3(\elapsed[31]_i_6_n_0 ),
        .I4(\elapsed[31]_i_7_n_0 ),
        .I5(next_elapsed0[9]),
        .O(next_elapsed[9]));
  FDRE \elapsed_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\elapsed[0]_i_1_n_0 ),
        .Q(\elapsed_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \elapsed_reg[10] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[10]),
        .Q(\elapsed_reg_n_0_[10] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[11] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[11]),
        .Q(\elapsed_reg_n_0_[11] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[12] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[12]),
        .Q(\elapsed_reg_n_0_[12] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[12]_i_2 
       (.CI(\elapsed_reg[8]_i_2_n_0 ),
        .CO({\elapsed_reg[12]_i_2_n_0 ,\elapsed_reg[12]_i_2_n_1 ,\elapsed_reg[12]_i_2_n_2 ,\elapsed_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[12:9]),
        .S({\elapsed_reg_n_0_[12] ,\elapsed_reg_n_0_[11] ,\elapsed_reg_n_0_[10] ,\elapsed_reg_n_0_[9] }));
  FDRE \elapsed_reg[13] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[13]),
        .Q(\elapsed_reg_n_0_[13] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[14] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[14]),
        .Q(\elapsed_reg_n_0_[14] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[15] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[15]),
        .Q(\elapsed_reg_n_0_[15] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[16] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[16]),
        .Q(\elapsed_reg_n_0_[16] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[16]_i_2 
       (.CI(\elapsed_reg[12]_i_2_n_0 ),
        .CO({\elapsed_reg[16]_i_2_n_0 ,\elapsed_reg[16]_i_2_n_1 ,\elapsed_reg[16]_i_2_n_2 ,\elapsed_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[16:13]),
        .S({\elapsed_reg_n_0_[16] ,\elapsed_reg_n_0_[15] ,\elapsed_reg_n_0_[14] ,\elapsed_reg_n_0_[13] }));
  FDRE \elapsed_reg[17] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[17]),
        .Q(\elapsed_reg_n_0_[17] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[18] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[18]),
        .Q(\elapsed_reg_n_0_[18] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[19] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[19]),
        .Q(\elapsed_reg_n_0_[19] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[1] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[1]),
        .Q(\elapsed_reg_n_0_[1] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[20] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[20]),
        .Q(\elapsed_reg_n_0_[20] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[20]_i_2 
       (.CI(\elapsed_reg[16]_i_2_n_0 ),
        .CO({\elapsed_reg[20]_i_2_n_0 ,\elapsed_reg[20]_i_2_n_1 ,\elapsed_reg[20]_i_2_n_2 ,\elapsed_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[20:17]),
        .S({\elapsed_reg_n_0_[20] ,\elapsed_reg_n_0_[19] ,\elapsed_reg_n_0_[18] ,\elapsed_reg_n_0_[17] }));
  FDRE \elapsed_reg[21] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[21]),
        .Q(\elapsed_reg_n_0_[21] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[22] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[22]),
        .Q(\elapsed_reg_n_0_[22] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[23] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[23]),
        .Q(\elapsed_reg_n_0_[23] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[24] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[24]),
        .Q(\elapsed_reg_n_0_[24] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[24]_i_2 
       (.CI(\elapsed_reg[20]_i_2_n_0 ),
        .CO({\elapsed_reg[24]_i_2_n_0 ,\elapsed_reg[24]_i_2_n_1 ,\elapsed_reg[24]_i_2_n_2 ,\elapsed_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[24:21]),
        .S({\elapsed_reg_n_0_[24] ,\elapsed_reg_n_0_[23] ,\elapsed_reg_n_0_[22] ,\elapsed_reg_n_0_[21] }));
  FDRE \elapsed_reg[25] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[25]),
        .Q(\elapsed_reg_n_0_[25] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[26] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[26]),
        .Q(\elapsed_reg_n_0_[26] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[27] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[27]),
        .Q(\elapsed_reg_n_0_[27] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[28] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[28]),
        .Q(\elapsed_reg_n_0_[28] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[28]_i_2 
       (.CI(\elapsed_reg[24]_i_2_n_0 ),
        .CO({\elapsed_reg[28]_i_2_n_0 ,\elapsed_reg[28]_i_2_n_1 ,\elapsed_reg[28]_i_2_n_2 ,\elapsed_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[28:25]),
        .S({\elapsed_reg_n_0_[28] ,\elapsed_reg_n_0_[27] ,\elapsed_reg_n_0_[26] ,\elapsed_reg_n_0_[25] }));
  FDRE \elapsed_reg[29] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[29]),
        .Q(\elapsed_reg_n_0_[29] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[2] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[2]),
        .Q(\elapsed_reg_n_0_[2] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[30] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[30]),
        .Q(\elapsed_reg_n_0_[30] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[31] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[31]),
        .Q(\elapsed_reg_n_0_[31] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[31]_i_8 
       (.CI(\elapsed_reg[28]_i_2_n_0 ),
        .CO({\NLW_elapsed_reg[31]_i_8_CO_UNCONNECTED [3:2],\elapsed_reg[31]_i_8_n_2 ,\elapsed_reg[31]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_elapsed_reg[31]_i_8_O_UNCONNECTED [3],next_elapsed0[31:29]}),
        .S({1'b0,\elapsed_reg_n_0_[31] ,\elapsed_reg_n_0_[30] ,\elapsed_reg_n_0_[29] }));
  FDRE \elapsed_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\elapsed[3]_i_1_n_0 ),
        .Q(\elapsed_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \elapsed_reg[4] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[4]),
        .Q(\elapsed_reg_n_0_[4] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\elapsed_reg[4]_i_2_n_0 ,\elapsed_reg[4]_i_2_n_1 ,\elapsed_reg[4]_i_2_n_2 ,\elapsed_reg[4]_i_2_n_3 }),
        .CYINIT(\elapsed_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[4:1]),
        .S({\elapsed_reg_n_0_[4] ,\elapsed_reg_n_0_[3] ,\elapsed_reg_n_0_[2] ,\elapsed_reg_n_0_[1] }));
  FDRE \elapsed_reg[5] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[5]),
        .Q(\elapsed_reg_n_0_[5] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\elapsed[6]_i_1_n_0 ),
        .Q(\elapsed_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \elapsed_reg[7] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[7]),
        .Q(\elapsed_reg_n_0_[7] ),
        .R(\elapsed[31]_i_1_n_0 ));
  FDRE \elapsed_reg[8] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[8]),
        .Q(\elapsed_reg_n_0_[8] ),
        .R(\elapsed[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \elapsed_reg[8]_i_2 
       (.CI(\elapsed_reg[4]_i_2_n_0 ),
        .CO({\elapsed_reg[8]_i_2_n_0 ,\elapsed_reg[8]_i_2_n_1 ,\elapsed_reg[8]_i_2_n_2 ,\elapsed_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_elapsed0[8:5]),
        .S({\elapsed_reg_n_0_[8] ,\elapsed_reg_n_0_[7] ,\elapsed_reg_n_0_[6] ,\elapsed_reg_n_0_[5] }));
  FDRE \elapsed_reg[9] 
       (.C(aclk),
        .CE(p_1_in__0[31]),
        .D(next_elapsed[9]),
        .Q(\elapsed_reg_n_0_[9] ),
        .R(\elapsed[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAEEAE00000000)) 
    have_beat_i_1
       (.I0(have_beat_reg_n_0),
        .I1(\prev1_reg[29]_0 ),
        .I2(\FSM_onehot_state[1]_i_3_n_0 ),
        .I3(state1),
        .I4(learn_max),
        .I5(aresetn),
        .O(have_beat_i_1_n_0));
  FDRE have_beat_reg
       (.C(aclk),
        .CE(1'b1),
        .D(have_beat_i_1_n_0),
        .Q(have_beat_reg_n_0),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \learn_count[0]_i_10 
       (.I0(learn_count_reg[29]),
        .I1(learn_count_reg[28]),
        .I2(learn_count_reg[30]),
        .I3(learn_count_reg[31]),
        .O(\learn_count[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \learn_count[0]_i_11 
       (.I0(learn_count_reg[6]),
        .I1(learn_count_reg[7]),
        .I2(learn_count_reg[9]),
        .I3(learn_count_reg[4]),
        .O(\learn_count[0]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \learn_count[0]_i_12 
       (.I0(learn_count_reg[12]),
        .I1(learn_count_reg[13]),
        .I2(learn_count_reg[15]),
        .I3(learn_count_reg[14]),
        .O(\learn_count[0]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA8AA)) 
    \learn_count[0]_i_3 
       (.I0(learn_max),
        .I1(\learn_count[0]_i_5_n_0 ),
        .I2(\learn_count[0]_i_6_n_0 ),
        .I3(\learn_count[0]_i_7_n_0 ),
        .I4(\learn_count[0]_i_8_n_0 ),
        .O(\FSM_onehot_state_reg[2]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \learn_count[0]_i_4 
       (.I0(learn_count_reg[0]),
        .O(\learn_count[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \learn_count[0]_i_5 
       (.I0(learn_count_reg[19]),
        .I1(learn_count_reg[18]),
        .I2(learn_count_reg[16]),
        .I3(learn_count_reg[17]),
        .I4(\learn_count[0]_i_9_n_0 ),
        .O(\learn_count[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \learn_count[0]_i_6 
       (.I0(learn_count_reg[26]),
        .I1(learn_count_reg[27]),
        .I2(learn_count_reg[25]),
        .I3(learn_count_reg[24]),
        .I4(\learn_count[0]_i_10_n_0 ),
        .O(\learn_count[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \learn_count[0]_i_7 
       (.I0(learn_count_reg[2]),
        .I1(learn_count_reg[3]),
        .I2(learn_count_reg[1]),
        .I3(learn_count_reg[0]),
        .I4(\learn_count[0]_i_11_n_0 ),
        .O(\learn_count[0]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \learn_count[0]_i_8 
       (.I0(learn_count_reg[5]),
        .I1(learn_count_reg[8]),
        .I2(learn_count_reg[10]),
        .I3(learn_count_reg[11]),
        .I4(\learn_count[0]_i_12_n_0 ),
        .O(\learn_count[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \learn_count[0]_i_9 
       (.I0(learn_count_reg[23]),
        .I1(learn_count_reg[22]),
        .I2(learn_count_reg[21]),
        .I3(learn_count_reg[20]),
        .O(\learn_count[0]_i_9_n_0 ));
  FDRE \learn_count_reg[0] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[0]_i_2_n_7 ),
        .Q(learn_count_reg[0]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\learn_count_reg[0]_i_2_n_0 ,\learn_count_reg[0]_i_2_n_1 ,\learn_count_reg[0]_i_2_n_2 ,\learn_count_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\learn_count_reg[0]_i_2_n_4 ,\learn_count_reg[0]_i_2_n_5 ,\learn_count_reg[0]_i_2_n_6 ,\learn_count_reg[0]_i_2_n_7 }),
        .S({learn_count_reg[3:1],\learn_count[0]_i_4_n_0 }));
  FDRE \learn_count_reg[10] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[8]_i_1_n_5 ),
        .Q(learn_count_reg[10]),
        .R(p_0_in));
  FDRE \learn_count_reg[11] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[8]_i_1_n_4 ),
        .Q(learn_count_reg[11]),
        .R(p_0_in));
  FDRE \learn_count_reg[12] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[12]_i_1_n_7 ),
        .Q(learn_count_reg[12]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[12]_i_1 
       (.CI(\learn_count_reg[8]_i_1_n_0 ),
        .CO({\learn_count_reg[12]_i_1_n_0 ,\learn_count_reg[12]_i_1_n_1 ,\learn_count_reg[12]_i_1_n_2 ,\learn_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[12]_i_1_n_4 ,\learn_count_reg[12]_i_1_n_5 ,\learn_count_reg[12]_i_1_n_6 ,\learn_count_reg[12]_i_1_n_7 }),
        .S(learn_count_reg[15:12]));
  FDRE \learn_count_reg[13] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[12]_i_1_n_6 ),
        .Q(learn_count_reg[13]),
        .R(p_0_in));
  FDRE \learn_count_reg[14] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[12]_i_1_n_5 ),
        .Q(learn_count_reg[14]),
        .R(p_0_in));
  FDRE \learn_count_reg[15] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[12]_i_1_n_4 ),
        .Q(learn_count_reg[15]),
        .R(p_0_in));
  FDRE \learn_count_reg[16] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[16]_i_1_n_7 ),
        .Q(learn_count_reg[16]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[16]_i_1 
       (.CI(\learn_count_reg[12]_i_1_n_0 ),
        .CO({\learn_count_reg[16]_i_1_n_0 ,\learn_count_reg[16]_i_1_n_1 ,\learn_count_reg[16]_i_1_n_2 ,\learn_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[16]_i_1_n_4 ,\learn_count_reg[16]_i_1_n_5 ,\learn_count_reg[16]_i_1_n_6 ,\learn_count_reg[16]_i_1_n_7 }),
        .S(learn_count_reg[19:16]));
  FDRE \learn_count_reg[17] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[16]_i_1_n_6 ),
        .Q(learn_count_reg[17]),
        .R(p_0_in));
  FDRE \learn_count_reg[18] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[16]_i_1_n_5 ),
        .Q(learn_count_reg[18]),
        .R(p_0_in));
  FDRE \learn_count_reg[19] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[16]_i_1_n_4 ),
        .Q(learn_count_reg[19]),
        .R(p_0_in));
  FDRE \learn_count_reg[1] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[0]_i_2_n_6 ),
        .Q(learn_count_reg[1]),
        .R(p_0_in));
  FDRE \learn_count_reg[20] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[20]_i_1_n_7 ),
        .Q(learn_count_reg[20]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[20]_i_1 
       (.CI(\learn_count_reg[16]_i_1_n_0 ),
        .CO({\learn_count_reg[20]_i_1_n_0 ,\learn_count_reg[20]_i_1_n_1 ,\learn_count_reg[20]_i_1_n_2 ,\learn_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[20]_i_1_n_4 ,\learn_count_reg[20]_i_1_n_5 ,\learn_count_reg[20]_i_1_n_6 ,\learn_count_reg[20]_i_1_n_7 }),
        .S(learn_count_reg[23:20]));
  FDRE \learn_count_reg[21] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[20]_i_1_n_6 ),
        .Q(learn_count_reg[21]),
        .R(p_0_in));
  FDRE \learn_count_reg[22] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[20]_i_1_n_5 ),
        .Q(learn_count_reg[22]),
        .R(p_0_in));
  FDRE \learn_count_reg[23] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[20]_i_1_n_4 ),
        .Q(learn_count_reg[23]),
        .R(p_0_in));
  FDRE \learn_count_reg[24] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[24]_i_1_n_7 ),
        .Q(learn_count_reg[24]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[24]_i_1 
       (.CI(\learn_count_reg[20]_i_1_n_0 ),
        .CO({\learn_count_reg[24]_i_1_n_0 ,\learn_count_reg[24]_i_1_n_1 ,\learn_count_reg[24]_i_1_n_2 ,\learn_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[24]_i_1_n_4 ,\learn_count_reg[24]_i_1_n_5 ,\learn_count_reg[24]_i_1_n_6 ,\learn_count_reg[24]_i_1_n_7 }),
        .S(learn_count_reg[27:24]));
  FDRE \learn_count_reg[25] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[24]_i_1_n_6 ),
        .Q(learn_count_reg[25]),
        .R(p_0_in));
  FDRE \learn_count_reg[26] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[24]_i_1_n_5 ),
        .Q(learn_count_reg[26]),
        .R(p_0_in));
  FDRE \learn_count_reg[27] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[24]_i_1_n_4 ),
        .Q(learn_count_reg[27]),
        .R(p_0_in));
  FDRE \learn_count_reg[28] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[28]_i_1_n_7 ),
        .Q(learn_count_reg[28]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[28]_i_1 
       (.CI(\learn_count_reg[24]_i_1_n_0 ),
        .CO({\NLW_learn_count_reg[28]_i_1_CO_UNCONNECTED [3],\learn_count_reg[28]_i_1_n_1 ,\learn_count_reg[28]_i_1_n_2 ,\learn_count_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[28]_i_1_n_4 ,\learn_count_reg[28]_i_1_n_5 ,\learn_count_reg[28]_i_1_n_6 ,\learn_count_reg[28]_i_1_n_7 }),
        .S(learn_count_reg[31:28]));
  FDRE \learn_count_reg[29] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[28]_i_1_n_6 ),
        .Q(learn_count_reg[29]),
        .R(p_0_in));
  FDRE \learn_count_reg[2] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[0]_i_2_n_5 ),
        .Q(learn_count_reg[2]),
        .R(p_0_in));
  FDRE \learn_count_reg[30] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[28]_i_1_n_5 ),
        .Q(learn_count_reg[30]),
        .R(p_0_in));
  FDRE \learn_count_reg[31] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[28]_i_1_n_4 ),
        .Q(learn_count_reg[31]),
        .R(p_0_in));
  FDRE \learn_count_reg[3] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[0]_i_2_n_4 ),
        .Q(learn_count_reg[3]),
        .R(p_0_in));
  FDRE \learn_count_reg[4] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[4]_i_1_n_7 ),
        .Q(learn_count_reg[4]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[4]_i_1 
       (.CI(\learn_count_reg[0]_i_2_n_0 ),
        .CO({\learn_count_reg[4]_i_1_n_0 ,\learn_count_reg[4]_i_1_n_1 ,\learn_count_reg[4]_i_1_n_2 ,\learn_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[4]_i_1_n_4 ,\learn_count_reg[4]_i_1_n_5 ,\learn_count_reg[4]_i_1_n_6 ,\learn_count_reg[4]_i_1_n_7 }),
        .S(learn_count_reg[7:4]));
  FDRE \learn_count_reg[5] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[4]_i_1_n_6 ),
        .Q(learn_count_reg[5]),
        .R(p_0_in));
  FDRE \learn_count_reg[6] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[4]_i_1_n_5 ),
        .Q(learn_count_reg[6]),
        .R(p_0_in));
  FDRE \learn_count_reg[7] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[4]_i_1_n_4 ),
        .Q(learn_count_reg[7]),
        .R(p_0_in));
  FDRE \learn_count_reg[8] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[8]_i_1_n_7 ),
        .Q(learn_count_reg[8]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \learn_count_reg[8]_i_1 
       (.CI(\learn_count_reg[4]_i_1_n_0 ),
        .CO({\learn_count_reg[8]_i_1_n_0 ,\learn_count_reg[8]_i_1_n_1 ,\learn_count_reg[8]_i_1_n_2 ,\learn_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\learn_count_reg[8]_i_1_n_4 ,\learn_count_reg[8]_i_1_n_5 ,\learn_count_reg[8]_i_1_n_6 ,\learn_count_reg[8]_i_1_n_7 }),
        .S(learn_count_reg[11:8]));
  FDRE \learn_count_reg[9] 
       (.C(aclk),
        .CE(sel),
        .D(\learn_count_reg[8]_i_1_n_6 ),
        .Q(learn_count_reg[9]),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h7577000000000000)) 
    \learn_max[29]_i_1 
       (.I0(det_v),
        .I1(\learn_max_reg[29]_2 ),
        .I2(m_axis_tready),
        .I3(\elapsed_reg[1]_0 ),
        .I4(mwi_v),
        .I5(learn_max),
        .O(\learn_max[29]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_10 
       (.I0(\learn_max_reg[29]_0 [25]),
        .I1(mwi[25]),
        .I2(\learn_max_reg[29]_0 [24]),
        .I3(mwi[24]),
        .O(\learn_max_reg[29]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_16 
       (.I0(\learn_max_reg[29]_0 [23]),
        .I1(mwi[23]),
        .I2(\learn_max_reg[29]_0 [22]),
        .I3(mwi[22]),
        .O(\learn_max_reg[23]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_17 
       (.I0(\learn_max_reg[29]_0 [21]),
        .I1(mwi[21]),
        .I2(\learn_max_reg[29]_0 [20]),
        .I3(mwi[20]),
        .O(\learn_max_reg[23]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_18 
       (.I0(\learn_max_reg[29]_0 [19]),
        .I1(mwi[19]),
        .I2(\learn_max_reg[29]_0 [18]),
        .I3(mwi[18]),
        .O(\learn_max_reg[23]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_19 
       (.I0(\learn_max_reg[29]_0 [17]),
        .I1(mwi[17]),
        .I2(\learn_max_reg[29]_0 [16]),
        .I3(mwi[16]),
        .O(\learn_max_reg[23]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_25 
       (.I0(\learn_max_reg[29]_0 [15]),
        .I1(mwi[15]),
        .I2(\learn_max_reg[29]_0 [14]),
        .I3(mwi[14]),
        .O(\learn_max_reg[15]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_26 
       (.I0(\learn_max_reg[29]_0 [13]),
        .I1(mwi[13]),
        .I2(\learn_max_reg[29]_0 [12]),
        .I3(mwi[12]),
        .O(\learn_max_reg[15]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_27 
       (.I0(\learn_max_reg[29]_0 [11]),
        .I1(mwi[11]),
        .I2(\learn_max_reg[29]_0 [10]),
        .I3(mwi[10]),
        .O(\learn_max_reg[15]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_28 
       (.I0(\learn_max_reg[29]_0 [9]),
        .I1(mwi[9]),
        .I2(\learn_max_reg[29]_0 [8]),
        .I3(mwi[8]),
        .O(\learn_max_reg[15]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_33 
       (.I0(\learn_max_reg[29]_0 [7]),
        .I1(mwi[7]),
        .I2(\learn_max_reg[29]_0 [6]),
        .I3(mwi[6]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_34 
       (.I0(\learn_max_reg[29]_0 [5]),
        .I1(mwi[5]),
        .I2(\learn_max_reg[29]_0 [4]),
        .I3(mwi[4]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_35 
       (.I0(\learn_max_reg[29]_0 [3]),
        .I1(mwi[3]),
        .I2(\learn_max_reg[29]_0 [2]),
        .I3(mwi[2]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_36 
       (.I0(\learn_max_reg[29]_0 [1]),
        .I1(mwi[1]),
        .I2(\learn_max_reg[29]_0 [0]),
        .I3(mwi[0]),
        .O(S[0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_8 
       (.I0(\learn_max_reg[29]_0 [29]),
        .I1(mwi[29]),
        .I2(\learn_max_reg[29]_0 [28]),
        .I3(mwi[28]),
        .O(\learn_max_reg[29]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \learn_max[29]_i_9 
       (.I0(\learn_max_reg[29]_0 [27]),
        .I1(mwi[27]),
        .I2(\learn_max_reg[29]_0 [26]),
        .I3(mwi[26]),
        .O(\learn_max_reg[29]_1 [1]));
  FDRE \learn_max_reg[0] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [0]),
        .Q(\learn_max_reg[29]_0 [0]),
        .R(p_0_in));
  FDRE \learn_max_reg[10] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [10]),
        .Q(\learn_max_reg[29]_0 [10]),
        .R(p_0_in));
  FDRE \learn_max_reg[11] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [11]),
        .Q(\learn_max_reg[29]_0 [11]),
        .R(p_0_in));
  FDRE \learn_max_reg[12] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [12]),
        .Q(\learn_max_reg[29]_0 [12]),
        .R(p_0_in));
  FDRE \learn_max_reg[13] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [13]),
        .Q(\learn_max_reg[29]_0 [13]),
        .R(p_0_in));
  FDRE \learn_max_reg[14] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [14]),
        .Q(\learn_max_reg[29]_0 [14]),
        .R(p_0_in));
  FDRE \learn_max_reg[15] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [15]),
        .Q(\learn_max_reg[29]_0 [15]),
        .R(p_0_in));
  FDRE \learn_max_reg[16] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [16]),
        .Q(\learn_max_reg[29]_0 [16]),
        .R(p_0_in));
  FDRE \learn_max_reg[17] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [17]),
        .Q(\learn_max_reg[29]_0 [17]),
        .R(p_0_in));
  FDRE \learn_max_reg[18] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [18]),
        .Q(\learn_max_reg[29]_0 [18]),
        .R(p_0_in));
  FDRE \learn_max_reg[19] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [19]),
        .Q(\learn_max_reg[29]_0 [19]),
        .R(p_0_in));
  FDRE \learn_max_reg[1] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [1]),
        .Q(\learn_max_reg[29]_0 [1]),
        .R(p_0_in));
  FDRE \learn_max_reg[20] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [20]),
        .Q(\learn_max_reg[29]_0 [20]),
        .R(p_0_in));
  FDRE \learn_max_reg[21] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [21]),
        .Q(\learn_max_reg[29]_0 [21]),
        .R(p_0_in));
  FDRE \learn_max_reg[22] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [22]),
        .Q(\learn_max_reg[29]_0 [22]),
        .R(p_0_in));
  FDRE \learn_max_reg[23] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [23]),
        .Q(\learn_max_reg[29]_0 [23]),
        .R(p_0_in));
  FDRE \learn_max_reg[24] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [24]),
        .Q(\learn_max_reg[29]_0 [24]),
        .R(p_0_in));
  FDRE \learn_max_reg[25] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [25]),
        .Q(\learn_max_reg[29]_0 [25]),
        .R(p_0_in));
  FDRE \learn_max_reg[26] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [26]),
        .Q(\learn_max_reg[29]_0 [26]),
        .R(p_0_in));
  FDRE \learn_max_reg[27] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [27]),
        .Q(\learn_max_reg[29]_0 [27]),
        .R(p_0_in));
  FDRE \learn_max_reg[28] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [28]),
        .Q(\learn_max_reg[29]_0 [28]),
        .R(p_0_in));
  FDRE \learn_max_reg[29] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [29]),
        .Q(\learn_max_reg[29]_0 [29]),
        .R(p_0_in));
  FDRE \learn_max_reg[2] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [2]),
        .Q(\learn_max_reg[29]_0 [2]),
        .R(p_0_in));
  FDRE \learn_max_reg[3] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [3]),
        .Q(\learn_max_reg[29]_0 [3]),
        .R(p_0_in));
  FDRE \learn_max_reg[4] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [4]),
        .Q(\learn_max_reg[29]_0 [4]),
        .R(p_0_in));
  FDRE \learn_max_reg[5] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [5]),
        .Q(\learn_max_reg[29]_0 [5]),
        .R(p_0_in));
  FDRE \learn_max_reg[6] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [6]),
        .Q(\learn_max_reg[29]_0 [6]),
        .R(p_0_in));
  FDRE \learn_max_reg[7] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [7]),
        .Q(\learn_max_reg[29]_0 [7]),
        .R(p_0_in));
  FDRE \learn_max_reg[8] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [8]),
        .Q(\learn_max_reg[29]_0 [8]),
        .R(p_0_in));
  FDRE \learn_max_reg[9] 
       (.C(aclk),
        .CE(\learn_max[29]_i_1_n_0 ),
        .D(\learn_max_reg[29]_3 [9]),
        .Q(\learn_max_reg[29]_0 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[0]_i_1 
       (.I0(candidate_width__0[0]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[0]),
        .O(\m_axis_qrs_width[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[10]_i_1 
       (.I0(candidate_width__0[10]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[10]),
        .O(\m_axis_qrs_width[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[11]_i_1 
       (.I0(candidate_width__0[11]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[11]),
        .O(\m_axis_qrs_width[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[12]_i_1 
       (.I0(candidate_width__0[12]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[12]),
        .O(\m_axis_qrs_width[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[13]_i_1 
       (.I0(candidate_width__0[13]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[13]),
        .O(\m_axis_qrs_width[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[14]_i_1 
       (.I0(candidate_width__0[14]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[14]),
        .O(\m_axis_qrs_width[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF200FFFF)) 
    \m_axis_qrs_width[15]_i_1 
       (.I0(\FSM_onehot_state[1]_i_3_n_0 ),
        .I1(state1),
        .I2(learn_max),
        .I3(\prev1_reg[29]_0 ),
        .I4(aresetn),
        .O(\m_axis_qrs_width[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[15]_i_2 
       (.I0(candidate_width__0[15]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[15]),
        .O(\m_axis_qrs_width[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[1]_i_1 
       (.I0(candidate_width__0[1]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[1]),
        .O(\m_axis_qrs_width[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[2]_i_1 
       (.I0(candidate_width__0[2]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[2]),
        .O(\m_axis_qrs_width[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[3]_i_1 
       (.I0(candidate_width__0[3]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[3]),
        .O(\m_axis_qrs_width[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[4]_i_1 
       (.I0(candidate_width__0[4]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[4]),
        .O(\m_axis_qrs_width[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[5]_i_1 
       (.I0(candidate_width__0[5]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[5]),
        .O(\m_axis_qrs_width[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[6]_i_1 
       (.I0(candidate_width__0[6]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[6]),
        .O(\m_axis_qrs_width[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[7]_i_1 
       (.I0(candidate_width__0[7]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[7]),
        .O(\m_axis_qrs_width[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[8]_i_1 
       (.I0(candidate_width__0[8]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[8]),
        .O(\m_axis_qrs_width[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \m_axis_qrs_width[9]_i_1 
       (.I0(candidate_width__0[9]),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(width_run_reg[9]),
        .O(\m_axis_qrs_width[9]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[0] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[0]_i_1_n_0 ),
        .Q(width_qrs[0]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[10] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[10]_i_1_n_0 ),
        .Q(width_qrs[10]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[11] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[11]_i_1_n_0 ),
        .Q(width_qrs[11]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[12] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[12]_i_1_n_0 ),
        .Q(width_qrs[12]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[13] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[13]_i_1_n_0 ),
        .Q(width_qrs[13]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[14] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[14]_i_1_n_0 ),
        .Q(width_qrs[14]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[15] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[15]_i_2_n_0 ),
        .Q(width_qrs[15]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[1] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[1]_i_1_n_0 ),
        .Q(width_qrs[1]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[2] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[2]_i_1_n_0 ),
        .Q(width_qrs[2]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[3] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[3]_i_1_n_0 ),
        .Q(width_qrs[3]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[4] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[4]_i_1_n_0 ),
        .Q(width_qrs[4]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[5] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[5]_i_1_n_0 ),
        .Q(width_qrs[5]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[6] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[6]_i_1_n_0 ),
        .Q(width_qrs[6]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[7] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[7]_i_1_n_0 ),
        .Q(width_qrs[7]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[8] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[8]_i_1_n_0 ),
        .Q(width_qrs[8]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  FDRE \m_axis_qrs_width_reg[9] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(\m_axis_qrs_width[9]_i_1_n_0 ),
        .Q(width_qrs[9]),
        .R(\m_axis_qrs_width[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h45FF450000000000)) 
    m_axis_r_peak_i_1
       (.I0(learn_max),
        .I1(state1),
        .I2(\FSM_onehot_state[1]_i_3_n_0 ),
        .I3(\prev1_reg[29]_0 ),
        .I4(peak),
        .I5(aresetn),
        .O(m_axis_r_peak_i_1_n_0));
  FDRE m_axis_r_peak_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_r_peak_i_1_n_0),
        .Q(peak),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[0]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[0]),
        .I3(\m_axis_tdata_reg[19] [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[10]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[10]),
        .I3(\m_axis_tdata_reg[19] [10]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[11]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[11]),
        .I3(\m_axis_tdata_reg[19] [11]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[12]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[12]),
        .I3(\m_axis_tdata_reg[19] [12]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[13]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[13]),
        .I3(\m_axis_tdata_reg[19] [13]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[14]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[14]),
        .I3(\m_axis_tdata_reg[19] [14]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[15]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[15]),
        .I3(\m_axis_tdata_reg[19] [15]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[16]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[16]),
        .I3(\m_axis_tdata_reg[19] [16]),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[17]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[17]),
        .I3(\m_axis_tdata_reg[19] [17]),
        .O(D[17]));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[18]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[18]),
        .I3(\m_axis_tdata_reg[19] [18]),
        .O(D[18]));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[19]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[19]),
        .I3(\m_axis_tdata_reg[19] [19]),
        .O(D[19]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \m_axis_tdata[19]_i_2 
       (.I0(\m_axis_tdata[19]_i_3_n_0 ),
        .I1(Q[24]),
        .I2(Q[25]),
        .I3(Q[22]),
        .I4(Q[23]),
        .O(\m_axis_tdata[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \m_axis_tdata[19]_i_3 
       (.I0(Q[28]),
        .I1(Q[29]),
        .I2(Q[26]),
        .I3(Q[27]),
        .I4(Q[21]),
        .I5(Q[20]),
        .O(\m_axis_tdata[19]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[1]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[1]),
        .I3(\m_axis_tdata_reg[19] [1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[2]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[2]),
        .I3(\m_axis_tdata_reg[19] [2]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[3]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[3]),
        .I3(\m_axis_tdata_reg[19] [3]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[4]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[4]),
        .I3(\m_axis_tdata_reg[19] [4]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[5]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[5]),
        .I3(\m_axis_tdata_reg[19] [5]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[6]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[6]),
        .I3(\m_axis_tdata_reg[19] [6]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[7]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[7]),
        .I3(\m_axis_tdata_reg[19] [7]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[8]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[8]),
        .I3(\m_axis_tdata_reg[19] [8]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT4 #(
    .INIT(16'hFE32)) 
    \m_axis_tdata[9]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(\learn_max_reg[29]_2 ),
        .I2(Q[9]),
        .I3(\m_axis_tdata_reg[19] [9]),
        .O(D[9]));
  FDRE m_axis_tlast_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tlast_reg_0),
        .Q(det_l),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h2)) 
    m_axis_tvalid_i_2
       (.I0(det_v),
        .I1(\learn_max_reg[29]_2 ),
        .O(m_axis_tvalid_reg_0));
  FDRE m_axis_tvalid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tvalid_reg_1),
        .Q(det_v),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[0]_i_1 
       (.I0(mwi[3]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [3]),
        .I3(learn_max),
        .I4(in12[0]),
        .O(npki[0]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[10]_i_1 
       (.I0(mwi[13]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [13]),
        .I3(learn_max),
        .I4(in12[10]),
        .O(npki[10]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[11]_i_1 
       (.I0(mwi[14]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [14]),
        .I3(learn_max),
        .I4(in12[11]),
        .O(npki[11]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[11]_i_10 
       (.I0(Q[9]),
        .I1(\npki_reg_n_0_[9] ),
        .O(\npki[11]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[11]_i_11 
       (.I0(Q[8]),
        .I1(\npki_reg_n_0_[8] ),
        .O(\npki[11]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[11]_i_3 
       (.I0(\npki_reg_n_0_[11] ),
        .I1(\npki_reg[15]_i_7_n_5 ),
        .O(\npki[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[11]_i_4 
       (.I0(\npki_reg_n_0_[10] ),
        .I1(\npki_reg[15]_i_7_n_6 ),
        .O(\npki[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[11]_i_5 
       (.I0(\npki_reg_n_0_[9] ),
        .I1(\npki_reg[15]_i_7_n_7 ),
        .O(\npki[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[11]_i_6 
       (.I0(\npki_reg_n_0_[8] ),
        .I1(\npki_reg[11]_i_7_n_4 ),
        .O(\npki[11]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[11]_i_8 
       (.I0(Q[11]),
        .I1(\npki_reg_n_0_[11] ),
        .O(\npki[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[11]_i_9 
       (.I0(Q[10]),
        .I1(\npki_reg_n_0_[10] ),
        .O(\npki[11]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[12]_i_1 
       (.I0(mwi[15]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [15]),
        .I3(learn_max),
        .I4(in12[12]),
        .O(npki[12]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[13]_i_1 
       (.I0(mwi[16]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [16]),
        .I3(learn_max),
        .I4(in12[13]),
        .O(npki[13]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[14]_i_1 
       (.I0(mwi[17]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [17]),
        .I3(learn_max),
        .I4(in12[14]),
        .O(npki[14]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[15]_i_1 
       (.I0(mwi[18]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [18]),
        .I3(learn_max),
        .I4(in12[15]),
        .O(npki[15]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[15]_i_10 
       (.I0(Q[13]),
        .I1(\npki_reg_n_0_[13] ),
        .O(\npki[15]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[15]_i_11 
       (.I0(Q[12]),
        .I1(\npki_reg_n_0_[12] ),
        .O(\npki[15]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[15]_i_3 
       (.I0(\npki_reg_n_0_[15] ),
        .I1(\npki_reg[19]_i_7_n_5 ),
        .O(\npki[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[15]_i_4 
       (.I0(\npki_reg_n_0_[14] ),
        .I1(\npki_reg[19]_i_7_n_6 ),
        .O(\npki[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[15]_i_5 
       (.I0(\npki_reg_n_0_[13] ),
        .I1(\npki_reg[19]_i_7_n_7 ),
        .O(\npki[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[15]_i_6 
       (.I0(\npki_reg_n_0_[12] ),
        .I1(\npki_reg[15]_i_7_n_4 ),
        .O(\npki[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[15]_i_8 
       (.I0(Q[15]),
        .I1(\npki_reg_n_0_[15] ),
        .O(\npki[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[15]_i_9 
       (.I0(Q[14]),
        .I1(\npki_reg_n_0_[14] ),
        .O(\npki[15]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[16]_i_1 
       (.I0(mwi[19]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [19]),
        .I3(learn_max),
        .I4(in12[16]),
        .O(npki[16]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[17]_i_1 
       (.I0(mwi[20]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [20]),
        .I3(learn_max),
        .I4(in12[17]),
        .O(npki[17]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[18]_i_1 
       (.I0(mwi[21]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [21]),
        .I3(learn_max),
        .I4(in12[18]),
        .O(npki[18]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[19]_i_1 
       (.I0(mwi[22]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [22]),
        .I3(learn_max),
        .I4(in12[19]),
        .O(npki[19]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[19]_i_10 
       (.I0(Q[17]),
        .I1(\npki_reg_n_0_[17] ),
        .O(\npki[19]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[19]_i_11 
       (.I0(Q[16]),
        .I1(\npki_reg_n_0_[16] ),
        .O(\npki[19]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[19]_i_3 
       (.I0(\npki_reg_n_0_[19] ),
        .I1(\npki_reg[23]_i_7_n_5 ),
        .O(\npki[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[19]_i_4 
       (.I0(\npki_reg_n_0_[18] ),
        .I1(\npki_reg[23]_i_7_n_6 ),
        .O(\npki[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[19]_i_5 
       (.I0(\npki_reg_n_0_[17] ),
        .I1(\npki_reg[23]_i_7_n_7 ),
        .O(\npki[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[19]_i_6 
       (.I0(\npki_reg_n_0_[16] ),
        .I1(\npki_reg[19]_i_7_n_4 ),
        .O(\npki[19]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[19]_i_8 
       (.I0(Q[19]),
        .I1(\npki_reg_n_0_[19] ),
        .O(\npki[19]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[19]_i_9 
       (.I0(Q[18]),
        .I1(\npki_reg_n_0_[18] ),
        .O(\npki[19]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[1]_i_1 
       (.I0(mwi[4]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [4]),
        .I3(learn_max),
        .I4(in12[1]),
        .O(npki[1]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[20]_i_1 
       (.I0(mwi[23]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [23]),
        .I3(learn_max),
        .I4(in12[20]),
        .O(npki[20]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[21]_i_1 
       (.I0(mwi[24]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [24]),
        .I3(learn_max),
        .I4(in12[21]),
        .O(npki[21]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[22]_i_1 
       (.I0(mwi[25]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [25]),
        .I3(learn_max),
        .I4(in12[22]),
        .O(npki[22]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[23]_i_1 
       (.I0(mwi[26]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [26]),
        .I3(learn_max),
        .I4(in12[23]),
        .O(npki[23]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[23]_i_10 
       (.I0(Q[21]),
        .I1(\npki_reg_n_0_[21] ),
        .O(\npki[23]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[23]_i_11 
       (.I0(Q[20]),
        .I1(\npki_reg_n_0_[20] ),
        .O(\npki[23]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[23]_i_3 
       (.I0(\npki_reg_n_0_[23] ),
        .I1(\npki_reg[27]_i_7_n_5 ),
        .O(\npki[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[23]_i_4 
       (.I0(\npki_reg_n_0_[22] ),
        .I1(\npki_reg[27]_i_7_n_6 ),
        .O(\npki[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[23]_i_5 
       (.I0(\npki_reg_n_0_[21] ),
        .I1(\npki_reg[27]_i_7_n_7 ),
        .O(\npki[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[23]_i_6 
       (.I0(\npki_reg_n_0_[20] ),
        .I1(\npki_reg[23]_i_7_n_4 ),
        .O(\npki[23]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[23]_i_8 
       (.I0(Q[23]),
        .I1(\npki_reg_n_0_[23] ),
        .O(\npki[23]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[23]_i_9 
       (.I0(Q[22]),
        .I1(\npki_reg_n_0_[22] ),
        .O(\npki[23]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[24]_i_1 
       (.I0(mwi[27]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [27]),
        .I3(learn_max),
        .I4(in12[24]),
        .O(npki[24]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[25]_i_1 
       (.I0(mwi[28]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [28]),
        .I3(learn_max),
        .I4(in12[25]),
        .O(npki[25]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[26]_i_1 
       (.I0(mwi[29]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [29]),
        .I3(learn_max),
        .I4(in12[26]),
        .O(npki[26]));
  LUT2 #(
    .INIT(4'h2)) 
    \npki[27]_i_1 
       (.I0(in12[27]),
        .I1(learn_max),
        .O(npki[27]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[27]_i_10 
       (.I0(Q[25]),
        .I1(\npki_reg_n_0_[25] ),
        .O(\npki[27]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[27]_i_11 
       (.I0(Q[24]),
        .I1(\npki_reg_n_0_[24] ),
        .O(\npki[27]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[27]_i_3 
       (.I0(\npki_reg_n_0_[27] ),
        .I1(\npki_reg[31]_i_43_n_5 ),
        .O(\npki[27]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[27]_i_4 
       (.I0(\npki_reg_n_0_[26] ),
        .I1(\npki_reg[31]_i_43_n_6 ),
        .O(\npki[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[27]_i_5 
       (.I0(\npki_reg_n_0_[25] ),
        .I1(\npki_reg[31]_i_43_n_7 ),
        .O(\npki[27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[27]_i_6 
       (.I0(\npki_reg_n_0_[24] ),
        .I1(\npki_reg[27]_i_7_n_4 ),
        .O(\npki[27]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[27]_i_8 
       (.I0(Q[27]),
        .I1(\npki_reg_n_0_[27] ),
        .O(\npki[27]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[27]_i_9 
       (.I0(Q[26]),
        .I1(\npki_reg_n_0_[26] ),
        .O(\npki[27]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \npki[28]_i_1 
       (.I0(in12[28]),
        .I1(learn_max),
        .O(npki[28]));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \npki[29]_i_1 
       (.I0(in12[29]),
        .I1(learn_max),
        .O(npki[29]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[2]_i_1 
       (.I0(mwi[5]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [5]),
        .I3(learn_max),
        .I4(in12[2]),
        .O(npki[2]));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \npki[30]_i_1 
       (.I0(in12[30]),
        .I1(learn_max),
        .O(npki[30]));
  LUT5 #(
    .INIT(32'hAAAA8000)) 
    \npki[31]_i_1 
       (.I0(p_1_in__0[0]),
        .I1(peak08_in),
        .I2(peak0),
        .I3(\FSM_onehot_state[1]_i_3_n_0 ),
        .I4(learn_max),
        .O(\npki[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_10 
       (.I0(prev2[29]),
        .I1(Q[29]),
        .I2(prev2[28]),
        .I3(Q[28]),
        .O(\npki[31]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_11 
       (.I0(prev2[27]),
        .I1(Q[27]),
        .I2(prev2[26]),
        .I3(Q[26]),
        .O(\npki[31]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_12 
       (.I0(prev2[25]),
        .I1(Q[25]),
        .I2(prev2[24]),
        .I3(Q[24]),
        .O(\npki[31]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_14 
       (.I0(Q[29]),
        .I1(mwi[29]),
        .I2(Q[28]),
        .I3(mwi[28]),
        .O(\npki[31]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_15 
       (.I0(Q[27]),
        .I1(mwi[27]),
        .I2(Q[26]),
        .I3(mwi[26]),
        .O(\npki[31]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_16 
       (.I0(Q[25]),
        .I1(mwi[25]),
        .I2(Q[24]),
        .I3(mwi[24]),
        .O(\npki[31]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \npki[31]_i_2 
       (.I0(in12[31]),
        .I1(learn_max),
        .O(npki[31]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[31]_i_21 
       (.I0(\npki_reg_n_0_[30] ),
        .I1(\npki_reg_n_0_[31] ),
        .O(\npki[31]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[31]_i_22 
       (.I0(\npki_reg[31]_i_20_n_3 ),
        .I1(\npki_reg_n_0_[30] ),
        .O(\npki[31]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[31]_i_23 
       (.I0(\npki_reg[31]_i_20_n_3 ),
        .I1(\npki_reg_n_0_[29] ),
        .O(\npki[31]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[31]_i_24 
       (.I0(\npki_reg_n_0_[28] ),
        .I1(\npki_reg[31]_i_43_n_4 ),
        .O(\npki[31]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_26 
       (.I0(Q[23]),
        .I1(prev2[23]),
        .I2(Q[22]),
        .I3(prev2[22]),
        .O(\npki[31]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_27 
       (.I0(Q[21]),
        .I1(prev2[21]),
        .I2(Q[20]),
        .I3(prev2[20]),
        .O(\npki[31]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_28 
       (.I0(Q[19]),
        .I1(prev2[19]),
        .I2(Q[18]),
        .I3(prev2[18]),
        .O(\npki[31]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_29 
       (.I0(Q[17]),
        .I1(prev2[17]),
        .I2(Q[16]),
        .I3(prev2[16]),
        .O(\npki[31]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_30 
       (.I0(prev2[23]),
        .I1(Q[23]),
        .I2(prev2[22]),
        .I3(Q[22]),
        .O(\npki[31]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_31 
       (.I0(prev2[21]),
        .I1(Q[21]),
        .I2(prev2[20]),
        .I3(Q[20]),
        .O(\npki[31]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_32 
       (.I0(prev2[19]),
        .I1(Q[19]),
        .I2(prev2[18]),
        .I3(Q[18]),
        .O(\npki[31]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_33 
       (.I0(prev2[17]),
        .I1(Q[17]),
        .I2(prev2[16]),
        .I3(Q[16]),
        .O(\npki[31]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_35 
       (.I0(Q[23]),
        .I1(mwi[23]),
        .I2(Q[22]),
        .I3(mwi[22]),
        .O(\npki[31]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_36 
       (.I0(Q[21]),
        .I1(mwi[21]),
        .I2(Q[20]),
        .I3(mwi[20]),
        .O(\npki[31]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_37 
       (.I0(Q[19]),
        .I1(mwi[19]),
        .I2(Q[18]),
        .I3(mwi[18]),
        .O(\npki[31]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_38 
       (.I0(Q[17]),
        .I1(mwi[17]),
        .I2(Q[16]),
        .I3(mwi[16]),
        .O(\npki[31]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_45 
       (.I0(Q[15]),
        .I1(prev2[15]),
        .I2(Q[14]),
        .I3(prev2[14]),
        .O(\npki[31]_i_45_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_46 
       (.I0(Q[13]),
        .I1(prev2[13]),
        .I2(Q[12]),
        .I3(prev2[12]),
        .O(\npki[31]_i_46_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_47 
       (.I0(Q[11]),
        .I1(prev2[11]),
        .I2(Q[10]),
        .I3(prev2[10]),
        .O(\npki[31]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_48 
       (.I0(Q[9]),
        .I1(prev2[9]),
        .I2(Q[8]),
        .I3(prev2[8]),
        .O(\npki[31]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_49 
       (.I0(prev2[15]),
        .I1(Q[15]),
        .I2(prev2[14]),
        .I3(Q[14]),
        .O(\npki[31]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_50 
       (.I0(prev2[13]),
        .I1(Q[13]),
        .I2(prev2[12]),
        .I3(Q[12]),
        .O(\npki[31]_i_50_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_51 
       (.I0(prev2[11]),
        .I1(Q[11]),
        .I2(prev2[10]),
        .I3(Q[10]),
        .O(\npki[31]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_52 
       (.I0(prev2[9]),
        .I1(Q[9]),
        .I2(prev2[8]),
        .I3(Q[8]),
        .O(\npki[31]_i_52_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_54 
       (.I0(Q[15]),
        .I1(mwi[15]),
        .I2(Q[14]),
        .I3(mwi[14]),
        .O(\npki[31]_i_54_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_55 
       (.I0(Q[13]),
        .I1(mwi[13]),
        .I2(Q[12]),
        .I3(mwi[12]),
        .O(\npki[31]_i_55_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_56 
       (.I0(Q[11]),
        .I1(mwi[11]),
        .I2(Q[10]),
        .I3(mwi[10]),
        .O(\npki[31]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_57 
       (.I0(Q[9]),
        .I1(mwi[9]),
        .I2(Q[8]),
        .I3(mwi[8]),
        .O(\npki[31]_i_57_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \npki[31]_i_62 
       (.I0(\npki_reg_n_0_[31] ),
        .O(\npki[31]_i_62_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \npki[31]_i_63 
       (.I0(\npki_reg_n_0_[30] ),
        .O(\npki[31]_i_63_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[31]_i_64 
       (.I0(Q[29]),
        .I1(\npki_reg_n_0_[29] ),
        .O(\npki[31]_i_64_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[31]_i_65 
       (.I0(Q[28]),
        .I1(\npki_reg_n_0_[28] ),
        .O(\npki[31]_i_65_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_66 
       (.I0(Q[7]),
        .I1(prev2[7]),
        .I2(Q[6]),
        .I3(prev2[6]),
        .O(\npki[31]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_67 
       (.I0(Q[5]),
        .I1(prev2[5]),
        .I2(Q[4]),
        .I3(prev2[4]),
        .O(\npki[31]_i_67_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_68 
       (.I0(Q[3]),
        .I1(prev2[3]),
        .I2(Q[2]),
        .I3(prev2[2]),
        .O(\npki[31]_i_68_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_69 
       (.I0(Q[1]),
        .I1(prev2[1]),
        .I2(Q[0]),
        .I3(prev2[0]),
        .O(\npki[31]_i_69_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_7 
       (.I0(Q[29]),
        .I1(prev2[29]),
        .I2(Q[28]),
        .I3(prev2[28]),
        .O(\npki[31]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_70 
       (.I0(prev2[7]),
        .I1(Q[7]),
        .I2(prev2[6]),
        .I3(Q[6]),
        .O(\npki[31]_i_70_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_71 
       (.I0(prev2[5]),
        .I1(Q[5]),
        .I2(prev2[4]),
        .I3(Q[4]),
        .O(\npki[31]_i_71_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_72 
       (.I0(prev2[3]),
        .I1(Q[3]),
        .I2(prev2[2]),
        .I3(Q[2]),
        .O(\npki[31]_i_72_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \npki[31]_i_73 
       (.I0(prev2[1]),
        .I1(Q[1]),
        .I2(prev2[0]),
        .I3(Q[0]),
        .O(\npki[31]_i_73_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_74 
       (.I0(Q[7]),
        .I1(mwi[7]),
        .I2(Q[6]),
        .I3(mwi[6]),
        .O(\npki[31]_i_74_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_75 
       (.I0(Q[5]),
        .I1(mwi[5]),
        .I2(Q[4]),
        .I3(mwi[4]),
        .O(\npki[31]_i_75_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_76 
       (.I0(Q[3]),
        .I1(mwi[3]),
        .I2(Q[2]),
        .I3(mwi[2]),
        .O(\npki[31]_i_76_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_77 
       (.I0(Q[1]),
        .I1(mwi[1]),
        .I2(Q[0]),
        .I3(mwi[0]),
        .O(\npki[31]_i_77_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_8 
       (.I0(Q[27]),
        .I1(prev2[27]),
        .I2(Q[26]),
        .I3(prev2[26]),
        .O(\npki[31]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \npki[31]_i_9 
       (.I0(Q[25]),
        .I1(prev2[25]),
        .I2(Q[24]),
        .I3(prev2[24]),
        .O(\npki[31]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[3]_i_1 
       (.I0(mwi[6]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [6]),
        .I3(learn_max),
        .I4(in12[3]),
        .O(npki[3]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[3]_i_10 
       (.I0(Q[1]),
        .I1(\npki_reg_n_0_[1] ),
        .O(\npki[3]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[3]_i_11 
       (.I0(Q[0]),
        .I1(\npki_reg_n_0_[0] ),
        .O(\npki[3]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[3]_i_3 
       (.I0(\npki_reg_n_0_[3] ),
        .I1(\npki_reg[7]_i_7_n_5 ),
        .O(\npki[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[3]_i_4 
       (.I0(\npki_reg_n_0_[2] ),
        .I1(\npki_reg[7]_i_7_n_6 ),
        .O(\npki[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[3]_i_5 
       (.I0(\npki_reg_n_0_[1] ),
        .I1(\npki_reg[7]_i_7_n_7 ),
        .O(\npki[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[3]_i_6 
       (.I0(\npki_reg_n_0_[0] ),
        .I1(\npki_reg[3]_i_7_n_4 ),
        .O(\npki[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[3]_i_8 
       (.I0(Q[3]),
        .I1(\npki_reg_n_0_[3] ),
        .O(\npki[3]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[3]_i_9 
       (.I0(Q[2]),
        .I1(\npki_reg_n_0_[2] ),
        .O(\npki[3]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[4]_i_1 
       (.I0(mwi[7]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [7]),
        .I3(learn_max),
        .I4(in12[4]),
        .O(npki[4]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[5]_i_1 
       (.I0(mwi[8]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [8]),
        .I3(learn_max),
        .I4(in12[5]),
        .O(npki[5]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[6]_i_1 
       (.I0(mwi[9]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [9]),
        .I3(learn_max),
        .I4(in12[6]),
        .O(npki[6]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[7]_i_1 
       (.I0(mwi[10]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [10]),
        .I3(learn_max),
        .I4(in12[7]),
        .O(npki[7]));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[7]_i_10 
       (.I0(Q[5]),
        .I1(\npki_reg_n_0_[5] ),
        .O(\npki[7]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[7]_i_11 
       (.I0(Q[4]),
        .I1(\npki_reg_n_0_[4] ),
        .O(\npki[7]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[7]_i_3 
       (.I0(\npki_reg_n_0_[7] ),
        .I1(\npki_reg[11]_i_7_n_5 ),
        .O(\npki[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[7]_i_4 
       (.I0(\npki_reg_n_0_[6] ),
        .I1(\npki_reg[11]_i_7_n_6 ),
        .O(\npki[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[7]_i_5 
       (.I0(\npki_reg_n_0_[5] ),
        .I1(\npki_reg[11]_i_7_n_7 ),
        .O(\npki[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \npki[7]_i_6 
       (.I0(\npki_reg_n_0_[4] ),
        .I1(\npki_reg[7]_i_7_n_4 ),
        .O(\npki[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[7]_i_8 
       (.I0(Q[7]),
        .I1(\npki_reg_n_0_[7] ),
        .O(\npki[7]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \npki[7]_i_9 
       (.I0(Q[6]),
        .I1(\npki_reg_n_0_[6] ),
        .O(\npki[7]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[8]_i_1 
       (.I0(mwi[11]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [11]),
        .I3(learn_max),
        .I4(in12[8]),
        .O(npki[8]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \npki[9]_i_1 
       (.I0(mwi[12]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [12]),
        .I3(learn_max),
        .I4(in12[9]),
        .O(npki[9]));
  FDRE \npki_reg[0] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[0]),
        .Q(\npki_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \npki_reg[10] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[10]),
        .Q(\npki_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \npki_reg[11] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[11]),
        .Q(\npki_reg_n_0_[11] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[11]_i_2 
       (.CI(\npki_reg[7]_i_2_n_0 ),
        .CO({\npki_reg[11]_i_2_n_0 ,\npki_reg[11]_i_2_n_1 ,\npki_reg[11]_i_2_n_2 ,\npki_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[11] ,\npki_reg_n_0_[10] ,\npki_reg_n_0_[9] ,\npki_reg_n_0_[8] }),
        .O(in12[11:8]),
        .S({\npki[11]_i_3_n_0 ,\npki[11]_i_4_n_0 ,\npki[11]_i_5_n_0 ,\npki[11]_i_6_n_0 }));
  CARRY4 \npki_reg[11]_i_7 
       (.CI(\npki_reg[7]_i_7_n_0 ),
        .CO({\npki_reg[11]_i_7_n_0 ,\npki_reg[11]_i_7_n_1 ,\npki_reg[11]_i_7_n_2 ,\npki_reg[11]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O({\npki_reg[11]_i_7_n_4 ,\npki_reg[11]_i_7_n_5 ,\npki_reg[11]_i_7_n_6 ,\npki_reg[11]_i_7_n_7 }),
        .S({\npki[11]_i_8_n_0 ,\npki[11]_i_9_n_0 ,\npki[11]_i_10_n_0 ,\npki[11]_i_11_n_0 }));
  FDRE \npki_reg[12] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[12]),
        .Q(\npki_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \npki_reg[13] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[13]),
        .Q(\npki_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \npki_reg[14] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[14]),
        .Q(\npki_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \npki_reg[15] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[15]),
        .Q(\npki_reg_n_0_[15] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[15]_i_2 
       (.CI(\npki_reg[11]_i_2_n_0 ),
        .CO({\npki_reg[15]_i_2_n_0 ,\npki_reg[15]_i_2_n_1 ,\npki_reg[15]_i_2_n_2 ,\npki_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[15] ,\npki_reg_n_0_[14] ,\npki_reg_n_0_[13] ,\npki_reg_n_0_[12] }),
        .O(in12[15:12]),
        .S({\npki[15]_i_3_n_0 ,\npki[15]_i_4_n_0 ,\npki[15]_i_5_n_0 ,\npki[15]_i_6_n_0 }));
  CARRY4 \npki_reg[15]_i_7 
       (.CI(\npki_reg[11]_i_7_n_0 ),
        .CO({\npki_reg[15]_i_7_n_0 ,\npki_reg[15]_i_7_n_1 ,\npki_reg[15]_i_7_n_2 ,\npki_reg[15]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[15:12]),
        .O({\npki_reg[15]_i_7_n_4 ,\npki_reg[15]_i_7_n_5 ,\npki_reg[15]_i_7_n_6 ,\npki_reg[15]_i_7_n_7 }),
        .S({\npki[15]_i_8_n_0 ,\npki[15]_i_9_n_0 ,\npki[15]_i_10_n_0 ,\npki[15]_i_11_n_0 }));
  FDRE \npki_reg[16] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[16]),
        .Q(\npki_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \npki_reg[17] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[17]),
        .Q(\npki_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \npki_reg[18] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[18]),
        .Q(\npki_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \npki_reg[19] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[19]),
        .Q(\npki_reg_n_0_[19] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[19]_i_2 
       (.CI(\npki_reg[15]_i_2_n_0 ),
        .CO({\npki_reg[19]_i_2_n_0 ,\npki_reg[19]_i_2_n_1 ,\npki_reg[19]_i_2_n_2 ,\npki_reg[19]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[19] ,\npki_reg_n_0_[18] ,\npki_reg_n_0_[17] ,\npki_reg_n_0_[16] }),
        .O(in12[19:16]),
        .S({\npki[19]_i_3_n_0 ,\npki[19]_i_4_n_0 ,\npki[19]_i_5_n_0 ,\npki[19]_i_6_n_0 }));
  CARRY4 \npki_reg[19]_i_7 
       (.CI(\npki_reg[15]_i_7_n_0 ),
        .CO({\npki_reg[19]_i_7_n_0 ,\npki_reg[19]_i_7_n_1 ,\npki_reg[19]_i_7_n_2 ,\npki_reg[19]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[19:16]),
        .O({\npki_reg[19]_i_7_n_4 ,\npki_reg[19]_i_7_n_5 ,\npki_reg[19]_i_7_n_6 ,\npki_reg[19]_i_7_n_7 }),
        .S({\npki[19]_i_8_n_0 ,\npki[19]_i_9_n_0 ,\npki[19]_i_10_n_0 ,\npki[19]_i_11_n_0 }));
  FDRE \npki_reg[1] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[1]),
        .Q(\npki_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \npki_reg[20] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[20]),
        .Q(\npki_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \npki_reg[21] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[21]),
        .Q(\npki_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \npki_reg[22] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[22]),
        .Q(\npki_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \npki_reg[23] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[23]),
        .Q(\npki_reg_n_0_[23] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[23]_i_2 
       (.CI(\npki_reg[19]_i_2_n_0 ),
        .CO({\npki_reg[23]_i_2_n_0 ,\npki_reg[23]_i_2_n_1 ,\npki_reg[23]_i_2_n_2 ,\npki_reg[23]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[23] ,\npki_reg_n_0_[22] ,\npki_reg_n_0_[21] ,\npki_reg_n_0_[20] }),
        .O(in12[23:20]),
        .S({\npki[23]_i_3_n_0 ,\npki[23]_i_4_n_0 ,\npki[23]_i_5_n_0 ,\npki[23]_i_6_n_0 }));
  CARRY4 \npki_reg[23]_i_7 
       (.CI(\npki_reg[19]_i_7_n_0 ),
        .CO({\npki_reg[23]_i_7_n_0 ,\npki_reg[23]_i_7_n_1 ,\npki_reg[23]_i_7_n_2 ,\npki_reg[23]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[23:20]),
        .O({\npki_reg[23]_i_7_n_4 ,\npki_reg[23]_i_7_n_5 ,\npki_reg[23]_i_7_n_6 ,\npki_reg[23]_i_7_n_7 }),
        .S({\npki[23]_i_8_n_0 ,\npki[23]_i_9_n_0 ,\npki[23]_i_10_n_0 ,\npki[23]_i_11_n_0 }));
  FDRE \npki_reg[24] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[24]),
        .Q(\npki_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \npki_reg[25] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[25]),
        .Q(\npki_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \npki_reg[26] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[26]),
        .Q(\npki_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \npki_reg[27] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[27]),
        .Q(\npki_reg_n_0_[27] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[27]_i_2 
       (.CI(\npki_reg[23]_i_2_n_0 ),
        .CO({\npki_reg[27]_i_2_n_0 ,\npki_reg[27]_i_2_n_1 ,\npki_reg[27]_i_2_n_2 ,\npki_reg[27]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[27] ,\npki_reg_n_0_[26] ,\npki_reg_n_0_[25] ,\npki_reg_n_0_[24] }),
        .O(in12[27:24]),
        .S({\npki[27]_i_3_n_0 ,\npki[27]_i_4_n_0 ,\npki[27]_i_5_n_0 ,\npki[27]_i_6_n_0 }));
  CARRY4 \npki_reg[27]_i_7 
       (.CI(\npki_reg[23]_i_7_n_0 ),
        .CO({\npki_reg[27]_i_7_n_0 ,\npki_reg[27]_i_7_n_1 ,\npki_reg[27]_i_7_n_2 ,\npki_reg[27]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[27:24]),
        .O({\npki_reg[27]_i_7_n_4 ,\npki_reg[27]_i_7_n_5 ,\npki_reg[27]_i_7_n_6 ,\npki_reg[27]_i_7_n_7 }),
        .S({\npki[27]_i_8_n_0 ,\npki[27]_i_9_n_0 ,\npki[27]_i_10_n_0 ,\npki[27]_i_11_n_0 }));
  FDRE \npki_reg[28] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[28]),
        .Q(\npki_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \npki_reg[29] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[29]),
        .Q(\npki_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \npki_reg[2] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[2]),
        .Q(\npki_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \npki_reg[30] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[30]),
        .Q(\npki_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \npki_reg[31] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[31]),
        .Q(\npki_reg_n_0_[31] ),
        .R(p_0_in));
  CARRY4 \npki_reg[31]_i_13 
       (.CI(\npki_reg[31]_i_34_n_0 ),
        .CO({\npki_reg[31]_i_13_n_0 ,\npki_reg[31]_i_13_n_1 ,\npki_reg[31]_i_13_n_2 ,\npki_reg[31]_i_13_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki[31]_i_35_n_0 ,\npki[31]_i_36_n_0 ,\npki[31]_i_37_n_0 ,\npki[31]_i_38_n_0 }),
        .O(\NLW_npki_reg[31]_i_13_O_UNCONNECTED [3:0]),
        .S(\npki_reg[31]_i_4_0 ));
  CARRY4 \npki_reg[31]_i_20 
       (.CI(\npki_reg[31]_i_43_n_0 ),
        .CO({\NLW_npki_reg[31]_i_20_CO_UNCONNECTED [3:1],\npki_reg[31]_i_20_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_npki_reg[31]_i_20_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 \npki_reg[31]_i_25 
       (.CI(\npki_reg[31]_i_44_n_0 ),
        .CO({\npki_reg[31]_i_25_n_0 ,\npki_reg[31]_i_25_n_1 ,\npki_reg[31]_i_25_n_2 ,\npki_reg[31]_i_25_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki[31]_i_45_n_0 ,\npki[31]_i_46_n_0 ,\npki[31]_i_47_n_0 ,\npki[31]_i_48_n_0 }),
        .O(\NLW_npki_reg[31]_i_25_O_UNCONNECTED [3:0]),
        .S({\npki[31]_i_49_n_0 ,\npki[31]_i_50_n_0 ,\npki[31]_i_51_n_0 ,\npki[31]_i_52_n_0 }));
  CARRY4 \npki_reg[31]_i_3 
       (.CI(\npki_reg[31]_i_6_n_0 ),
        .CO({\NLW_npki_reg[31]_i_3_CO_UNCONNECTED [3],peak08_in,\npki_reg[31]_i_3_n_2 ,\npki_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\npki[31]_i_7_n_0 ,\npki[31]_i_8_n_0 ,\npki[31]_i_9_n_0 }),
        .O(\NLW_npki_reg[31]_i_3_O_UNCONNECTED [3:0]),
        .S({1'b0,\npki[31]_i_10_n_0 ,\npki[31]_i_11_n_0 ,\npki[31]_i_12_n_0 }));
  CARRY4 \npki_reg[31]_i_34 
       (.CI(\npki_reg[31]_i_53_n_0 ),
        .CO({\npki_reg[31]_i_34_n_0 ,\npki_reg[31]_i_34_n_1 ,\npki_reg[31]_i_34_n_2 ,\npki_reg[31]_i_34_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki[31]_i_54_n_0 ,\npki[31]_i_55_n_0 ,\npki[31]_i_56_n_0 ,\npki[31]_i_57_n_0 }),
        .O(\NLW_npki_reg[31]_i_34_O_UNCONNECTED [3:0]),
        .S(\npki_reg[31]_i_13_0 ));
  CARRY4 \npki_reg[31]_i_4 
       (.CI(\npki_reg[31]_i_13_n_0 ),
        .CO({\NLW_npki_reg[31]_i_4_CO_UNCONNECTED [3],peak0,\npki_reg[31]_i_4_n_2 ,\npki_reg[31]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\npki[31]_i_14_n_0 ,\npki[31]_i_15_n_0 ,\npki[31]_i_16_n_0 }),
        .O(\NLW_npki_reg[31]_i_4_O_UNCONNECTED [3:0]),
        .S({1'b0,\npki_reg[0]_0 }));
  CARRY4 \npki_reg[31]_i_43 
       (.CI(\npki_reg[27]_i_7_n_0 ),
        .CO({\npki_reg[31]_i_43_n_0 ,\npki_reg[31]_i_43_n_1 ,\npki_reg[31]_i_43_n_2 ,\npki_reg[31]_i_43_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[29:28]}),
        .O({\npki_reg[31]_i_43_n_4 ,\npki_reg[31]_i_43_n_5 ,\npki_reg[31]_i_43_n_6 ,\npki_reg[31]_i_43_n_7 }),
        .S({\npki[31]_i_62_n_0 ,\npki[31]_i_63_n_0 ,\npki[31]_i_64_n_0 ,\npki[31]_i_65_n_0 }));
  CARRY4 \npki_reg[31]_i_44 
       (.CI(1'b0),
        .CO({\npki_reg[31]_i_44_n_0 ,\npki_reg[31]_i_44_n_1 ,\npki_reg[31]_i_44_n_2 ,\npki_reg[31]_i_44_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki[31]_i_66_n_0 ,\npki[31]_i_67_n_0 ,\npki[31]_i_68_n_0 ,\npki[31]_i_69_n_0 }),
        .O(\NLW_npki_reg[31]_i_44_O_UNCONNECTED [3:0]),
        .S({\npki[31]_i_70_n_0 ,\npki[31]_i_71_n_0 ,\npki[31]_i_72_n_0 ,\npki[31]_i_73_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[31]_i_5 
       (.CI(\npki_reg[27]_i_2_n_0 ),
        .CO({\NLW_npki_reg[31]_i_5_CO_UNCONNECTED [3],\npki_reg[31]_i_5_n_1 ,\npki_reg[31]_i_5_n_2 ,\npki_reg[31]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\npki_reg[31]_i_20_n_3 ,\npki_reg_n_0_[29] ,\npki_reg_n_0_[28] }),
        .O(in12[31:28]),
        .S({\npki[31]_i_21_n_0 ,\npki[31]_i_22_n_0 ,\npki[31]_i_23_n_0 ,\npki[31]_i_24_n_0 }));
  CARRY4 \npki_reg[31]_i_53 
       (.CI(1'b0),
        .CO({\npki_reg[31]_i_53_n_0 ,\npki_reg[31]_i_53_n_1 ,\npki_reg[31]_i_53_n_2 ,\npki_reg[31]_i_53_n_3 }),
        .CYINIT(1'b1),
        .DI({\npki[31]_i_74_n_0 ,\npki[31]_i_75_n_0 ,\npki[31]_i_76_n_0 ,\npki[31]_i_77_n_0 }),
        .O(\NLW_npki_reg[31]_i_53_O_UNCONNECTED [3:0]),
        .S(\npki_reg[31]_i_34_0 ));
  CARRY4 \npki_reg[31]_i_6 
       (.CI(\npki_reg[31]_i_25_n_0 ),
        .CO({\npki_reg[31]_i_6_n_0 ,\npki_reg[31]_i_6_n_1 ,\npki_reg[31]_i_6_n_2 ,\npki_reg[31]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki[31]_i_26_n_0 ,\npki[31]_i_27_n_0 ,\npki[31]_i_28_n_0 ,\npki[31]_i_29_n_0 }),
        .O(\NLW_npki_reg[31]_i_6_O_UNCONNECTED [3:0]),
        .S({\npki[31]_i_30_n_0 ,\npki[31]_i_31_n_0 ,\npki[31]_i_32_n_0 ,\npki[31]_i_33_n_0 }));
  FDRE \npki_reg[3] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[3]),
        .Q(\npki_reg_n_0_[3] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\npki_reg[3]_i_2_n_0 ,\npki_reg[3]_i_2_n_1 ,\npki_reg[3]_i_2_n_2 ,\npki_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[3] ,\npki_reg_n_0_[2] ,\npki_reg_n_0_[1] ,\npki_reg_n_0_[0] }),
        .O(in12[3:0]),
        .S({\npki[3]_i_3_n_0 ,\npki[3]_i_4_n_0 ,\npki[3]_i_5_n_0 ,\npki[3]_i_6_n_0 }));
  CARRY4 \npki_reg[3]_i_7 
       (.CI(1'b0),
        .CO({\npki_reg[3]_i_7_n_0 ,\npki_reg[3]_i_7_n_1 ,\npki_reg[3]_i_7_n_2 ,\npki_reg[3]_i_7_n_3 }),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O({\npki_reg[3]_i_7_n_4 ,\NLW_npki_reg[3]_i_7_O_UNCONNECTED [2:0]}),
        .S({\npki[3]_i_8_n_0 ,\npki[3]_i_9_n_0 ,\npki[3]_i_10_n_0 ,\npki[3]_i_11_n_0 }));
  FDRE \npki_reg[4] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[4]),
        .Q(\npki_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \npki_reg[5] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[5]),
        .Q(\npki_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \npki_reg[6] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[6]),
        .Q(\npki_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \npki_reg[7] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[7]),
        .Q(\npki_reg_n_0_[7] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \npki_reg[7]_i_2 
       (.CI(\npki_reg[3]_i_2_n_0 ),
        .CO({\npki_reg[7]_i_2_n_0 ,\npki_reg[7]_i_2_n_1 ,\npki_reg[7]_i_2_n_2 ,\npki_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\npki_reg_n_0_[7] ,\npki_reg_n_0_[6] ,\npki_reg_n_0_[5] ,\npki_reg_n_0_[4] }),
        .O(in12[7:4]),
        .S({\npki[7]_i_3_n_0 ,\npki[7]_i_4_n_0 ,\npki[7]_i_5_n_0 ,\npki[7]_i_6_n_0 }));
  CARRY4 \npki_reg[7]_i_7 
       (.CI(\npki_reg[3]_i_7_n_0 ),
        .CO({\npki_reg[7]_i_7_n_0 ,\npki_reg[7]_i_7_n_1 ,\npki_reg[7]_i_7_n_2 ,\npki_reg[7]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O({\npki_reg[7]_i_7_n_4 ,\npki_reg[7]_i_7_n_5 ,\npki_reg[7]_i_7_n_6 ,\npki_reg[7]_i_7_n_7 }),
        .S({\npki[7]_i_8_n_0 ,\npki[7]_i_9_n_0 ,\npki[7]_i_10_n_0 ,\npki[7]_i_11_n_0 }));
  FDRE \npki_reg[8] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[8]),
        .Q(\npki_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \npki_reg[9] 
       (.C(aclk),
        .CE(\npki[31]_i_1_n_0 ),
        .D(npki[9]),
        .Q(\npki_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000FFFE00000000)) 
    \pending_class[1]_i_12 
       (.I0(width_qrs[2]),
        .I1(width_qrs[3]),
        .I2(width_qrs[0]),
        .I3(width_qrs[1]),
        .I4(\pending_class_reg[0] ),
        .I5(width_qrs[4]),
        .O(\pending_class[1]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF55555554)) 
    \pending_class[1]_i_3 
       (.I0(\pending_class_reg[0] ),
        .I1(\pending_class[1]_i_5_n_0 ),
        .I2(width_qrs[5]),
        .I3(width_qrs[14]),
        .I4(width_qrs[15]),
        .I5(\pending_class[1]_i_6_n_0 ),
        .O(\m_axis_qrs_width_reg[5]_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pending_class[1]_i_5 
       (.I0(width_qrs[11]),
        .I1(width_qrs[10]),
        .I2(width_qrs[13]),
        .I3(width_qrs[12]),
        .O(\pending_class[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBBA)) 
    \pending_class[1]_i_6 
       (.I0(\pending_class[1]_i_12_n_0 ),
        .I1(\pending_class_reg[0] ),
        .I2(width_qrs[7]),
        .I3(width_qrs[6]),
        .I4(width_qrs[9]),
        .I5(width_qrs[8]),
        .O(\pending_class[1]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[0]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[0]),
        .O(\prev1_reg[19]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[10]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[10]),
        .O(\prev1_reg[19]_0 [10]));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[11]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[11]),
        .O(\prev1_reg[19]_0 [11]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[12]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[12]),
        .O(\prev1_reg[19]_0 [12]));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[13]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[13]),
        .O(\prev1_reg[19]_0 [13]));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[14]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[14]),
        .O(\prev1_reg[19]_0 [14]));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[15]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[15]),
        .O(\prev1_reg[19]_0 [15]));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[16]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[16]),
        .O(\prev1_reg[19]_0 [16]));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[17]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[17]),
        .O(\prev1_reg[19]_0 [17]));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[18]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[18]),
        .O(\prev1_reg[19]_0 [18]));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[19]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[19]),
        .O(\prev1_reg[19]_0 [19]));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[1]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[1]),
        .O(\prev1_reg[19]_0 [1]));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[2]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[2]),
        .O(\prev1_reg[19]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[3]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[3]),
        .O(\prev1_reg[19]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[4]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[4]),
        .O(\prev1_reg[19]_0 [4]));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[5]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[5]),
        .O(\prev1_reg[19]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[6]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[6]),
        .O(\prev1_reg[19]_0 [6]));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[7]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[7]),
        .O(\prev1_reg[19]_0 [7]));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[8]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[8]),
        .O(\prev1_reg[19]_0 [8]));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pending_mwi[9]_i_1 
       (.I0(\m_axis_tdata[19]_i_2_n_0 ),
        .I1(Q[9]),
        .O(\prev1_reg[19]_0 [9]));
  FDRE \prev1_reg[0] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[0]),
        .Q(Q[0]),
        .R(p_0_in));
  FDRE \prev1_reg[10] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[10]),
        .Q(Q[10]),
        .R(p_0_in));
  FDRE \prev1_reg[11] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[11]),
        .Q(Q[11]),
        .R(p_0_in));
  FDRE \prev1_reg[12] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[12]),
        .Q(Q[12]),
        .R(p_0_in));
  FDRE \prev1_reg[13] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[13]),
        .Q(Q[13]),
        .R(p_0_in));
  FDRE \prev1_reg[14] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[14]),
        .Q(Q[14]),
        .R(p_0_in));
  FDRE \prev1_reg[15] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[15]),
        .Q(Q[15]),
        .R(p_0_in));
  FDRE \prev1_reg[16] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[16]),
        .Q(Q[16]),
        .R(p_0_in));
  FDRE \prev1_reg[17] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[17]),
        .Q(Q[17]),
        .R(p_0_in));
  FDRE \prev1_reg[18] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[18]),
        .Q(Q[18]),
        .R(p_0_in));
  FDRE \prev1_reg[19] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[19]),
        .Q(Q[19]),
        .R(p_0_in));
  FDRE \prev1_reg[1] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[1]),
        .Q(Q[1]),
        .R(p_0_in));
  FDRE \prev1_reg[20] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[20]),
        .Q(Q[20]),
        .R(p_0_in));
  FDRE \prev1_reg[21] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[21]),
        .Q(Q[21]),
        .R(p_0_in));
  FDRE \prev1_reg[22] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[22]),
        .Q(Q[22]),
        .R(p_0_in));
  FDRE \prev1_reg[23] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[23]),
        .Q(Q[23]),
        .R(p_0_in));
  FDRE \prev1_reg[24] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[24]),
        .Q(Q[24]),
        .R(p_0_in));
  FDRE \prev1_reg[25] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[25]),
        .Q(Q[25]),
        .R(p_0_in));
  FDRE \prev1_reg[26] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[26]),
        .Q(Q[26]),
        .R(p_0_in));
  FDRE \prev1_reg[27] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[27]),
        .Q(Q[27]),
        .R(p_0_in));
  FDRE \prev1_reg[28] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[28]),
        .Q(Q[28]),
        .R(p_0_in));
  FDRE \prev1_reg[29] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[29]),
        .Q(Q[29]),
        .R(p_0_in));
  FDRE \prev1_reg[2] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[2]),
        .Q(Q[2]),
        .R(p_0_in));
  FDRE \prev1_reg[3] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[3]),
        .Q(Q[3]),
        .R(p_0_in));
  FDRE \prev1_reg[4] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[4]),
        .Q(Q[4]),
        .R(p_0_in));
  FDRE \prev1_reg[5] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[5]),
        .Q(Q[5]),
        .R(p_0_in));
  FDRE \prev1_reg[6] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[6]),
        .Q(Q[6]),
        .R(p_0_in));
  FDRE \prev1_reg[7] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[7]),
        .Q(Q[7]),
        .R(p_0_in));
  FDRE \prev1_reg[8] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[8]),
        .Q(Q[8]),
        .R(p_0_in));
  FDRE \prev1_reg[9] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(mwi[9]),
        .Q(Q[9]),
        .R(p_0_in));
  FDRE \prev2_reg[0] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[0]),
        .Q(prev2[0]),
        .R(p_0_in));
  FDRE \prev2_reg[10] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[10]),
        .Q(prev2[10]),
        .R(p_0_in));
  FDRE \prev2_reg[11] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[11]),
        .Q(prev2[11]),
        .R(p_0_in));
  FDRE \prev2_reg[12] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[12]),
        .Q(prev2[12]),
        .R(p_0_in));
  FDRE \prev2_reg[13] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[13]),
        .Q(prev2[13]),
        .R(p_0_in));
  FDRE \prev2_reg[14] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[14]),
        .Q(prev2[14]),
        .R(p_0_in));
  FDRE \prev2_reg[15] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[15]),
        .Q(prev2[15]),
        .R(p_0_in));
  FDRE \prev2_reg[16] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[16]),
        .Q(prev2[16]),
        .R(p_0_in));
  FDRE \prev2_reg[17] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[17]),
        .Q(prev2[17]),
        .R(p_0_in));
  FDRE \prev2_reg[18] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[18]),
        .Q(prev2[18]),
        .R(p_0_in));
  FDRE \prev2_reg[19] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[19]),
        .Q(prev2[19]),
        .R(p_0_in));
  FDRE \prev2_reg[1] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[1]),
        .Q(prev2[1]),
        .R(p_0_in));
  FDRE \prev2_reg[20] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[20]),
        .Q(prev2[20]),
        .R(p_0_in));
  FDRE \prev2_reg[21] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[21]),
        .Q(prev2[21]),
        .R(p_0_in));
  FDRE \prev2_reg[22] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[22]),
        .Q(prev2[22]),
        .R(p_0_in));
  FDRE \prev2_reg[23] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[23]),
        .Q(prev2[23]),
        .R(p_0_in));
  FDRE \prev2_reg[24] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[24]),
        .Q(prev2[24]),
        .R(p_0_in));
  FDRE \prev2_reg[25] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[25]),
        .Q(prev2[25]),
        .R(p_0_in));
  FDRE \prev2_reg[26] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[26]),
        .Q(prev2[26]),
        .R(p_0_in));
  FDRE \prev2_reg[27] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[27]),
        .Q(prev2[27]),
        .R(p_0_in));
  FDRE \prev2_reg[28] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[28]),
        .Q(prev2[28]),
        .R(p_0_in));
  FDRE \prev2_reg[29] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[29]),
        .Q(prev2[29]),
        .R(p_0_in));
  FDRE \prev2_reg[2] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[2]),
        .Q(prev2[2]),
        .R(p_0_in));
  FDRE \prev2_reg[3] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[3]),
        .Q(prev2[3]),
        .R(p_0_in));
  FDRE \prev2_reg[4] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[4]),
        .Q(prev2[4]),
        .R(p_0_in));
  FDRE \prev2_reg[5] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[5]),
        .Q(prev2[5]),
        .R(p_0_in));
  FDRE \prev2_reg[6] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[6]),
        .Q(prev2[6]),
        .R(p_0_in));
  FDRE \prev2_reg[7] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[7]),
        .Q(prev2[7]),
        .R(p_0_in));
  FDRE \prev2_reg[8] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[8]),
        .Q(prev2[8]),
        .R(p_0_in));
  FDRE \prev2_reg[9] 
       (.C(aclk),
        .CE(\prev1_reg[29]_0 ),
        .D(Q[9]),
        .Q(prev2[9]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[11]_i_2 
       (.I0(\elapsed_reg_n_0_[13] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[13]),
        .I3(rr_avg__0[13]),
        .I4(rr_avg__0[10]),
        .O(\rr_avg[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[11]_i_3 
       (.I0(\elapsed_reg_n_0_[12] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[12]),
        .I3(rr_avg__0[12]),
        .I4(rr_avg__0[9]),
        .O(\rr_avg[11]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[11]_i_4 
       (.I0(\elapsed_reg_n_0_[11] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[11]),
        .I3(rr_avg__0[11]),
        .I4(rr_avg__0[8]),
        .O(\rr_avg[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[11]_i_5 
       (.I0(\elapsed_reg_n_0_[10] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[10]),
        .I3(rr_avg__0[10]),
        .I4(rr_avg__0[7]),
        .O(\rr_avg[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[11]_i_6 
       (.I0(\rr_avg[11]_i_2_n_0 ),
        .I1(rr_avg__0[11]),
        .I2(rr_avg__0[14]),
        .I3(\elapsed_reg_n_0_[14] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[14]),
        .O(\rr_avg[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[11]_i_7 
       (.I0(\rr_avg[11]_i_3_n_0 ),
        .I1(rr_avg__0[10]),
        .I2(rr_avg__0[13]),
        .I3(\elapsed_reg_n_0_[13] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[13]),
        .O(\rr_avg[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[11]_i_8 
       (.I0(\rr_avg[11]_i_4_n_0 ),
        .I1(rr_avg__0[9]),
        .I2(rr_avg__0[12]),
        .I3(\elapsed_reg_n_0_[12] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[12]),
        .O(\rr_avg[11]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[11]_i_9 
       (.I0(\rr_avg[11]_i_5_n_0 ),
        .I1(rr_avg__0[8]),
        .I2(rr_avg__0[11]),
        .I3(\elapsed_reg_n_0_[11] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[11]),
        .O(\rr_avg[11]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[15]_i_2 
       (.I0(\elapsed_reg_n_0_[17] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[17]),
        .I3(rr_avg__0[17]),
        .I4(rr_avg__0[14]),
        .O(\rr_avg[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[15]_i_3 
       (.I0(\elapsed_reg_n_0_[16] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[16]),
        .I3(rr_avg__0[16]),
        .I4(rr_avg__0[13]),
        .O(\rr_avg[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[15]_i_4 
       (.I0(\elapsed_reg_n_0_[15] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[15]),
        .I3(rr_avg__0[15]),
        .I4(rr_avg__0[12]),
        .O(\rr_avg[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[15]_i_5 
       (.I0(\elapsed_reg_n_0_[14] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[14]),
        .I3(rr_avg__0[14]),
        .I4(rr_avg__0[11]),
        .O(\rr_avg[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[15]_i_6 
       (.I0(\rr_avg[15]_i_2_n_0 ),
        .I1(rr_avg__0[15]),
        .I2(rr_avg__0[18]),
        .I3(\elapsed_reg_n_0_[18] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[18]),
        .O(\rr_avg[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[15]_i_7 
       (.I0(\rr_avg[15]_i_3_n_0 ),
        .I1(rr_avg__0[14]),
        .I2(rr_avg__0[17]),
        .I3(\elapsed_reg_n_0_[17] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[17]),
        .O(\rr_avg[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[15]_i_8 
       (.I0(\rr_avg[15]_i_4_n_0 ),
        .I1(rr_avg__0[13]),
        .I2(rr_avg__0[16]),
        .I3(\elapsed_reg_n_0_[16] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[16]),
        .O(\rr_avg[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[15]_i_9 
       (.I0(\rr_avg[15]_i_5_n_0 ),
        .I1(rr_avg__0[12]),
        .I2(rr_avg__0[15]),
        .I3(\elapsed_reg_n_0_[15] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[15]),
        .O(\rr_avg[15]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[19]_i_2 
       (.I0(\elapsed_reg_n_0_[21] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[21]),
        .I3(rr_avg__0[21]),
        .I4(rr_avg__0[18]),
        .O(\rr_avg[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[19]_i_3 
       (.I0(\elapsed_reg_n_0_[20] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[20]),
        .I3(rr_avg__0[20]),
        .I4(rr_avg__0[17]),
        .O(\rr_avg[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[19]_i_4 
       (.I0(\elapsed_reg_n_0_[19] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[19]),
        .I3(rr_avg__0[19]),
        .I4(rr_avg__0[16]),
        .O(\rr_avg[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[19]_i_5 
       (.I0(\elapsed_reg_n_0_[18] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[18]),
        .I3(rr_avg__0[18]),
        .I4(rr_avg__0[15]),
        .O(\rr_avg[19]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[19]_i_6 
       (.I0(\rr_avg[19]_i_2_n_0 ),
        .I1(rr_avg__0[19]),
        .I2(rr_avg__0[22]),
        .I3(\elapsed_reg_n_0_[22] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[22]),
        .O(\rr_avg[19]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[19]_i_7 
       (.I0(\rr_avg[19]_i_3_n_0 ),
        .I1(rr_avg__0[18]),
        .I2(rr_avg__0[21]),
        .I3(\elapsed_reg_n_0_[21] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[21]),
        .O(\rr_avg[19]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[19]_i_8 
       (.I0(\rr_avg[19]_i_4_n_0 ),
        .I1(rr_avg__0[17]),
        .I2(rr_avg__0[20]),
        .I3(\elapsed_reg_n_0_[20] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[20]),
        .O(\rr_avg[19]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[19]_i_9 
       (.I0(\rr_avg[19]_i_5_n_0 ),
        .I1(rr_avg__0[16]),
        .I2(rr_avg__0[19]),
        .I3(\elapsed_reg_n_0_[19] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[19]),
        .O(\rr_avg[19]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[23]_i_2 
       (.I0(\elapsed_reg_n_0_[25] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[25]),
        .I3(rr_avg__0[25]),
        .I4(rr_avg__0[22]),
        .O(\rr_avg[23]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[23]_i_3 
       (.I0(\elapsed_reg_n_0_[24] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[24]),
        .I3(rr_avg__0[24]),
        .I4(rr_avg__0[21]),
        .O(\rr_avg[23]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[23]_i_4 
       (.I0(\elapsed_reg_n_0_[23] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[23]),
        .I3(rr_avg__0[23]),
        .I4(rr_avg__0[20]),
        .O(\rr_avg[23]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[23]_i_5 
       (.I0(\elapsed_reg_n_0_[22] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[22]),
        .I3(rr_avg__0[22]),
        .I4(rr_avg__0[19]),
        .O(\rr_avg[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[23]_i_6 
       (.I0(\rr_avg[23]_i_2_n_0 ),
        .I1(rr_avg__0[23]),
        .I2(rr_avg__0[26]),
        .I3(\elapsed_reg_n_0_[26] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[26]),
        .O(\rr_avg[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[23]_i_7 
       (.I0(\rr_avg[23]_i_3_n_0 ),
        .I1(rr_avg__0[22]),
        .I2(rr_avg__0[25]),
        .I3(\elapsed_reg_n_0_[25] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[25]),
        .O(\rr_avg[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[23]_i_8 
       (.I0(\rr_avg[23]_i_4_n_0 ),
        .I1(rr_avg__0[21]),
        .I2(rr_avg__0[24]),
        .I3(\elapsed_reg_n_0_[24] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[24]),
        .O(\rr_avg[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[23]_i_9 
       (.I0(\rr_avg[23]_i_5_n_0 ),
        .I1(rr_avg__0[20]),
        .I2(rr_avg__0[23]),
        .I3(\elapsed_reg_n_0_[23] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[23]),
        .O(\rr_avg[23]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[27]_i_2 
       (.I0(\elapsed_reg_n_0_[29] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[29]),
        .I3(rr_avg__0[29]),
        .I4(rr_avg__0[26]),
        .O(\rr_avg[27]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[27]_i_3 
       (.I0(\elapsed_reg_n_0_[28] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[28]),
        .I3(rr_avg__0[28]),
        .I4(rr_avg__0[25]),
        .O(\rr_avg[27]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[27]_i_4 
       (.I0(\elapsed_reg_n_0_[27] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[27]),
        .I3(rr_avg__0[27]),
        .I4(rr_avg__0[24]),
        .O(\rr_avg[27]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[27]_i_5 
       (.I0(\elapsed_reg_n_0_[26] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[26]),
        .I3(rr_avg__0[26]),
        .I4(rr_avg__0[23]),
        .O(\rr_avg[27]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[27]_i_6 
       (.I0(\rr_avg[27]_i_2_n_0 ),
        .I1(rr_avg__0[27]),
        .I2(rr_avg__0[30]),
        .I3(\elapsed_reg_n_0_[30] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[30]),
        .O(\rr_avg[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[27]_i_7 
       (.I0(\rr_avg[27]_i_3_n_0 ),
        .I1(rr_avg__0[26]),
        .I2(rr_avg__0[29]),
        .I3(\elapsed_reg_n_0_[29] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[29]),
        .O(\rr_avg[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[27]_i_8 
       (.I0(\rr_avg[27]_i_4_n_0 ),
        .I1(rr_avg__0[25]),
        .I2(rr_avg__0[28]),
        .I3(\elapsed_reg_n_0_[28] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[28]),
        .O(\rr_avg[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[27]_i_9 
       (.I0(\rr_avg[27]_i_5_n_0 ),
        .I1(rr_avg__0[24]),
        .I2(rr_avg__0[27]),
        .I3(\elapsed_reg_n_0_[27] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[27]),
        .O(\rr_avg[27]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h20220000)) 
    \rr_avg[31]_i_1 
       (.I0(have_beat_reg_n_0),
        .I1(learn_max),
        .I2(state1),
        .I3(\FSM_onehot_state[1]_i_3_n_0 ),
        .I4(\prev1_reg[29]_0 ),
        .O(\rr_avg[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[31]_i_3 
       (.I0(\elapsed_reg_n_0_[31] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[31]),
        .I3(rr_avg__0[31]),
        .I4(rr_avg__0[28]),
        .O(\rr_avg[31]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBAFF00BA)) 
    \rr_avg[31]_i_4 
       (.I0(\elapsed_reg_n_0_[30] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[30]),
        .I3(rr_avg__0[30]),
        .I4(rr_avg__0[27]),
        .O(\rr_avg[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \rr_avg[31]_i_5 
       (.I0(rr_avg__0[30]),
        .I1(rr_avg__0[31]),
        .O(\rr_avg[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \rr_avg[31]_i_6 
       (.I0(rr_avg__0[29]),
        .I1(rr_avg__0[30]),
        .O(\rr_avg[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hBBBB22B24444DD4D)) 
    \rr_avg[31]_i_7 
       (.I0(rr_avg__0[28]),
        .I1(rr_avg__0[31]),
        .I2(next_elapsed0[31]),
        .I3(\elapsed[2]_i_2_n_0 ),
        .I4(\elapsed_reg_n_0_[31] ),
        .I5(rr_avg__0[29]),
        .O(\rr_avg[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696699669)) 
    \rr_avg[31]_i_8 
       (.I0(\rr_avg[31]_i_4_n_0 ),
        .I1(rr_avg__0[28]),
        .I2(rr_avg__0[31]),
        .I3(\elapsed_reg_n_0_[31] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[31]),
        .O(\rr_avg[31]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[3]_i_2 
       (.I0(\elapsed_reg_n_0_[5] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[5]),
        .I3(rr_avg__0[5]),
        .I4(rr_avg__0[2]),
        .O(\rr_avg[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[3]_i_3 
       (.I0(\elapsed_reg_n_0_[4] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[4]),
        .I3(rr_avg__0[4]),
        .I4(rr_avg__0[1]),
        .O(\rr_avg[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair82" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rr_avg[3]_i_4 
       (.I0(rr_avg__0[0]),
        .I1(rr_avg__0[3]),
        .O(\rr_avg[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \rr_avg[3]_i_5 
       (.I0(rr_avg__0[0]),
        .I1(rr_avg__0[3]),
        .O(\rr_avg[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[3]_i_6 
       (.I0(\rr_avg[3]_i_2_n_0 ),
        .I1(rr_avg__0[3]),
        .I2(rr_avg__0[6]),
        .I3(\elapsed_reg_n_0_[6] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[6]),
        .O(\rr_avg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[3]_i_7 
       (.I0(\rr_avg[3]_i_3_n_0 ),
        .I1(rr_avg__0[2]),
        .I2(rr_avg__0[5]),
        .I3(\elapsed_reg_n_0_[5] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[5]),
        .O(\rr_avg[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[3]_i_8 
       (.I0(\rr_avg[3]_i_4_n_0 ),
        .I1(rr_avg__0[1]),
        .I2(rr_avg__0[4]),
        .I3(\elapsed_reg_n_0_[4] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[4]),
        .O(\rr_avg[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair82" *) 
  LUT5 #(
    .INIT(32'h96999666)) 
    \rr_avg[3]_i_9 
       (.I0(rr_avg__0[0]),
        .I1(rr_avg__0[3]),
        .I2(\elapsed_reg_n_0_[3] ),
        .I3(\elapsed[2]_i_2_n_0 ),
        .I4(next_elapsed0[3]),
        .O(\rr_avg[3]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[7]_i_2 
       (.I0(\elapsed_reg_n_0_[9] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[9]),
        .I3(rr_avg__0[9]),
        .I4(rr_avg__0[6]),
        .O(\rr_avg[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[7]_i_3 
       (.I0(\elapsed_reg_n_0_[8] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[8]),
        .I3(rr_avg__0[8]),
        .I4(rr_avg__0[5]),
        .O(\rr_avg[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[7]_i_4 
       (.I0(\elapsed_reg_n_0_[7] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[7]),
        .I3(rr_avg__0[7]),
        .I4(rr_avg__0[4]),
        .O(\rr_avg[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF00B8)) 
    \rr_avg[7]_i_5 
       (.I0(\elapsed_reg_n_0_[6] ),
        .I1(\elapsed[2]_i_2_n_0 ),
        .I2(next_elapsed0[6]),
        .I3(rr_avg__0[6]),
        .I4(rr_avg__0[3]),
        .O(\rr_avg[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[7]_i_6 
       (.I0(\rr_avg[7]_i_2_n_0 ),
        .I1(rr_avg__0[7]),
        .I2(rr_avg__0[10]),
        .I3(\elapsed_reg_n_0_[10] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[10]),
        .O(\rr_avg[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[7]_i_7 
       (.I0(\rr_avg[7]_i_3_n_0 ),
        .I1(rr_avg__0[6]),
        .I2(rr_avg__0[9]),
        .I3(\elapsed_reg_n_0_[9] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[9]),
        .O(\rr_avg[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[7]_i_8 
       (.I0(\rr_avg[7]_i_4_n_0 ),
        .I1(rr_avg__0[5]),
        .I2(rr_avg__0[8]),
        .I3(\elapsed_reg_n_0_[8] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[8]),
        .O(\rr_avg[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9669969696696969)) 
    \rr_avg[7]_i_9 
       (.I0(\rr_avg[7]_i_5_n_0 ),
        .I1(rr_avg__0[4]),
        .I2(rr_avg__0[7]),
        .I3(\elapsed_reg_n_0_[7] ),
        .I4(\elapsed[2]_i_2_n_0 ),
        .I5(next_elapsed0[7]),
        .O(\rr_avg[7]_i_9_n_0 ));
  FDRE \rr_avg_reg[0] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[3]_i_1_n_7 ),
        .Q(rr_avg__0[0]),
        .R(p_0_in));
  FDRE \rr_avg_reg[10] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[11]_i_1_n_5 ),
        .Q(rr_avg__0[10]),
        .R(p_0_in));
  FDRE \rr_avg_reg[11] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[11]_i_1_n_4 ),
        .Q(rr_avg__0[11]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[11]_i_1 
       (.CI(\rr_avg_reg[7]_i_1_n_0 ),
        .CO({\rr_avg_reg[11]_i_1_n_0 ,\rr_avg_reg[11]_i_1_n_1 ,\rr_avg_reg[11]_i_1_n_2 ,\rr_avg_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[11]_i_2_n_0 ,\rr_avg[11]_i_3_n_0 ,\rr_avg[11]_i_4_n_0 ,\rr_avg[11]_i_5_n_0 }),
        .O({\rr_avg_reg[11]_i_1_n_4 ,\rr_avg_reg[11]_i_1_n_5 ,\rr_avg_reg[11]_i_1_n_6 ,\rr_avg_reg[11]_i_1_n_7 }),
        .S({\rr_avg[11]_i_6_n_0 ,\rr_avg[11]_i_7_n_0 ,\rr_avg[11]_i_8_n_0 ,\rr_avg[11]_i_9_n_0 }));
  FDRE \rr_avg_reg[12] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[15]_i_1_n_7 ),
        .Q(rr_avg__0[12]),
        .R(p_0_in));
  FDRE \rr_avg_reg[13] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[15]_i_1_n_6 ),
        .Q(rr_avg__0[13]),
        .R(p_0_in));
  FDRE \rr_avg_reg[14] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[15]_i_1_n_5 ),
        .Q(rr_avg__0[14]),
        .R(p_0_in));
  FDRE \rr_avg_reg[15] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[15]_i_1_n_4 ),
        .Q(rr_avg__0[15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[15]_i_1 
       (.CI(\rr_avg_reg[11]_i_1_n_0 ),
        .CO({\rr_avg_reg[15]_i_1_n_0 ,\rr_avg_reg[15]_i_1_n_1 ,\rr_avg_reg[15]_i_1_n_2 ,\rr_avg_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[15]_i_2_n_0 ,\rr_avg[15]_i_3_n_0 ,\rr_avg[15]_i_4_n_0 ,\rr_avg[15]_i_5_n_0 }),
        .O({\rr_avg_reg[15]_i_1_n_4 ,\rr_avg_reg[15]_i_1_n_5 ,\rr_avg_reg[15]_i_1_n_6 ,\rr_avg_reg[15]_i_1_n_7 }),
        .S({\rr_avg[15]_i_6_n_0 ,\rr_avg[15]_i_7_n_0 ,\rr_avg[15]_i_8_n_0 ,\rr_avg[15]_i_9_n_0 }));
  FDRE \rr_avg_reg[16] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[19]_i_1_n_7 ),
        .Q(rr_avg__0[16]),
        .R(p_0_in));
  FDRE \rr_avg_reg[17] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[19]_i_1_n_6 ),
        .Q(rr_avg__0[17]),
        .R(p_0_in));
  FDRE \rr_avg_reg[18] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[19]_i_1_n_5 ),
        .Q(rr_avg__0[18]),
        .R(p_0_in));
  FDRE \rr_avg_reg[19] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[19]_i_1_n_4 ),
        .Q(rr_avg__0[19]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[19]_i_1 
       (.CI(\rr_avg_reg[15]_i_1_n_0 ),
        .CO({\rr_avg_reg[19]_i_1_n_0 ,\rr_avg_reg[19]_i_1_n_1 ,\rr_avg_reg[19]_i_1_n_2 ,\rr_avg_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[19]_i_2_n_0 ,\rr_avg[19]_i_3_n_0 ,\rr_avg[19]_i_4_n_0 ,\rr_avg[19]_i_5_n_0 }),
        .O({\rr_avg_reg[19]_i_1_n_4 ,\rr_avg_reg[19]_i_1_n_5 ,\rr_avg_reg[19]_i_1_n_6 ,\rr_avg_reg[19]_i_1_n_7 }),
        .S({\rr_avg[19]_i_6_n_0 ,\rr_avg[19]_i_7_n_0 ,\rr_avg[19]_i_8_n_0 ,\rr_avg[19]_i_9_n_0 }));
  FDRE \rr_avg_reg[1] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[3]_i_1_n_6 ),
        .Q(rr_avg__0[1]),
        .R(p_0_in));
  FDRE \rr_avg_reg[20] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[23]_i_1_n_7 ),
        .Q(rr_avg__0[20]),
        .R(p_0_in));
  FDRE \rr_avg_reg[21] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[23]_i_1_n_6 ),
        .Q(rr_avg__0[21]),
        .R(p_0_in));
  FDRE \rr_avg_reg[22] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[23]_i_1_n_5 ),
        .Q(rr_avg__0[22]),
        .R(p_0_in));
  FDRE \rr_avg_reg[23] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[23]_i_1_n_4 ),
        .Q(rr_avg__0[23]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[23]_i_1 
       (.CI(\rr_avg_reg[19]_i_1_n_0 ),
        .CO({\rr_avg_reg[23]_i_1_n_0 ,\rr_avg_reg[23]_i_1_n_1 ,\rr_avg_reg[23]_i_1_n_2 ,\rr_avg_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[23]_i_2_n_0 ,\rr_avg[23]_i_3_n_0 ,\rr_avg[23]_i_4_n_0 ,\rr_avg[23]_i_5_n_0 }),
        .O({\rr_avg_reg[23]_i_1_n_4 ,\rr_avg_reg[23]_i_1_n_5 ,\rr_avg_reg[23]_i_1_n_6 ,\rr_avg_reg[23]_i_1_n_7 }),
        .S({\rr_avg[23]_i_6_n_0 ,\rr_avg[23]_i_7_n_0 ,\rr_avg[23]_i_8_n_0 ,\rr_avg[23]_i_9_n_0 }));
  FDRE \rr_avg_reg[24] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[27]_i_1_n_7 ),
        .Q(rr_avg__0[24]),
        .R(p_0_in));
  FDRE \rr_avg_reg[25] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[27]_i_1_n_6 ),
        .Q(rr_avg__0[25]),
        .R(p_0_in));
  FDRE \rr_avg_reg[26] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[27]_i_1_n_5 ),
        .Q(rr_avg__0[26]),
        .R(p_0_in));
  FDRE \rr_avg_reg[27] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[27]_i_1_n_4 ),
        .Q(rr_avg__0[27]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[27]_i_1 
       (.CI(\rr_avg_reg[23]_i_1_n_0 ),
        .CO({\rr_avg_reg[27]_i_1_n_0 ,\rr_avg_reg[27]_i_1_n_1 ,\rr_avg_reg[27]_i_1_n_2 ,\rr_avg_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[27]_i_2_n_0 ,\rr_avg[27]_i_3_n_0 ,\rr_avg[27]_i_4_n_0 ,\rr_avg[27]_i_5_n_0 }),
        .O({\rr_avg_reg[27]_i_1_n_4 ,\rr_avg_reg[27]_i_1_n_5 ,\rr_avg_reg[27]_i_1_n_6 ,\rr_avg_reg[27]_i_1_n_7 }),
        .S({\rr_avg[27]_i_6_n_0 ,\rr_avg[27]_i_7_n_0 ,\rr_avg[27]_i_8_n_0 ,\rr_avg[27]_i_9_n_0 }));
  FDRE \rr_avg_reg[28] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[31]_i_2_n_7 ),
        .Q(rr_avg__0[28]),
        .R(p_0_in));
  FDRE \rr_avg_reg[29] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[31]_i_2_n_6 ),
        .Q(rr_avg__0[29]),
        .R(p_0_in));
  FDRE \rr_avg_reg[2] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[3]_i_1_n_5 ),
        .Q(rr_avg__0[2]),
        .R(p_0_in));
  FDRE \rr_avg_reg[30] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[31]_i_2_n_5 ),
        .Q(rr_avg__0[30]),
        .R(p_0_in));
  FDRE \rr_avg_reg[31] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[31]_i_2_n_4 ),
        .Q(rr_avg__0[31]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[31]_i_2 
       (.CI(\rr_avg_reg[27]_i_1_n_0 ),
        .CO({\NLW_rr_avg_reg[31]_i_2_CO_UNCONNECTED [3],\rr_avg_reg[31]_i_2_n_1 ,\rr_avg_reg[31]_i_2_n_2 ,\rr_avg_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,rr_avg__0[29],\rr_avg[31]_i_3_n_0 ,\rr_avg[31]_i_4_n_0 }),
        .O({\rr_avg_reg[31]_i_2_n_4 ,\rr_avg_reg[31]_i_2_n_5 ,\rr_avg_reg[31]_i_2_n_6 ,\rr_avg_reg[31]_i_2_n_7 }),
        .S({\rr_avg[31]_i_5_n_0 ,\rr_avg[31]_i_6_n_0 ,\rr_avg[31]_i_7_n_0 ,\rr_avg[31]_i_8_n_0 }));
  FDRE \rr_avg_reg[3] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[3]_i_1_n_4 ),
        .Q(rr_avg__0[3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\rr_avg_reg[3]_i_1_n_0 ,\rr_avg_reg[3]_i_1_n_1 ,\rr_avg_reg[3]_i_1_n_2 ,\rr_avg_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[3]_i_2_n_0 ,\rr_avg[3]_i_3_n_0 ,\rr_avg[3]_i_4_n_0 ,\rr_avg[3]_i_5_n_0 }),
        .O({\rr_avg_reg[3]_i_1_n_4 ,\rr_avg_reg[3]_i_1_n_5 ,\rr_avg_reg[3]_i_1_n_6 ,\rr_avg_reg[3]_i_1_n_7 }),
        .S({\rr_avg[3]_i_6_n_0 ,\rr_avg[3]_i_7_n_0 ,\rr_avg[3]_i_8_n_0 ,\rr_avg[3]_i_9_n_0 }));
  FDRE \rr_avg_reg[4] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[7]_i_1_n_7 ),
        .Q(rr_avg__0[4]),
        .R(p_0_in));
  FDSE \rr_avg_reg[5] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[7]_i_1_n_6 ),
        .Q(rr_avg__0[5]),
        .S(p_0_in));
  FDRE \rr_avg_reg[6] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[7]_i_1_n_5 ),
        .Q(rr_avg__0[6]),
        .R(p_0_in));
  FDRE \rr_avg_reg[7] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[7]_i_1_n_4 ),
        .Q(rr_avg__0[7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rr_avg_reg[7]_i_1 
       (.CI(\rr_avg_reg[3]_i_1_n_0 ),
        .CO({\rr_avg_reg[7]_i_1_n_0 ,\rr_avg_reg[7]_i_1_n_1 ,\rr_avg_reg[7]_i_1_n_2 ,\rr_avg_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\rr_avg[7]_i_2_n_0 ,\rr_avg[7]_i_3_n_0 ,\rr_avg[7]_i_4_n_0 ,\rr_avg[7]_i_5_n_0 }),
        .O({\rr_avg_reg[7]_i_1_n_4 ,\rr_avg_reg[7]_i_1_n_5 ,\rr_avg_reg[7]_i_1_n_6 ,\rr_avg_reg[7]_i_1_n_7 }),
        .S({\rr_avg[7]_i_6_n_0 ,\rr_avg[7]_i_7_n_0 ,\rr_avg[7]_i_8_n_0 ,\rr_avg[7]_i_9_n_0 }));
  FDSE \rr_avg_reg[8] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[11]_i_1_n_7 ),
        .Q(rr_avg__0[8]),
        .S(p_0_in));
  FDRE \rr_avg_reg[9] 
       (.C(aclk),
        .CE(\rr_avg[31]_i_1_n_0 ),
        .D(\rr_avg_reg[11]_i_1_n_6 ),
        .Q(rr_avg__0[9]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[0]_i_1 
       (.I0(mwi[1]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [1]),
        .I3(learn_max),
        .I4(in9[0]),
        .O(spki[0]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[10]_i_1 
       (.I0(mwi[11]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [11]),
        .I3(learn_max),
        .I4(in9[10]),
        .O(spki[10]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[11]_i_1 
       (.I0(mwi[12]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [12]),
        .I3(learn_max),
        .I4(in9[11]),
        .O(spki[11]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_10 
       (.I0(Q[10]),
        .I1(\spki_reg_n_0_[10] ),
        .O(\spki[11]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_11 
       (.I0(Q[9]),
        .I1(\spki_reg_n_0_[9] ),
        .O(\spki[11]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_12 
       (.I0(Q[8]),
        .I1(\spki_reg_n_0_[8] ),
        .O(\spki[11]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_13 
       (.I0(\candidate_reg_n_0_[11] ),
        .I1(\spki_reg_n_0_[11] ),
        .O(\spki[11]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_14 
       (.I0(\candidate_reg_n_0_[10] ),
        .I1(\spki_reg_n_0_[10] ),
        .O(\spki[11]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_15 
       (.I0(\candidate_reg_n_0_[9] ),
        .I1(\spki_reg_n_0_[9] ),
        .O(\spki[11]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_16 
       (.I0(\candidate_reg_n_0_[8] ),
        .I1(\spki_reg_n_0_[8] ),
        .O(\spki[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[11]_i_3 
       (.I0(\spki_reg[15]_i_7_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[15]_i_8_n_5 ),
        .I3(\spki_reg_n_0_[11] ),
        .O(\spki[11]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[11]_i_4 
       (.I0(\spki_reg[15]_i_7_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[15]_i_8_n_6 ),
        .I3(\spki_reg_n_0_[10] ),
        .O(\spki[11]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[11]_i_5 
       (.I0(\spki_reg[15]_i_7_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[15]_i_8_n_7 ),
        .I3(\spki_reg_n_0_[9] ),
        .O(\spki[11]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[11]_i_6 
       (.I0(\spki_reg[11]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[11]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[8] ),
        .O(\spki[11]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[11]_i_9 
       (.I0(Q[11]),
        .I1(\spki_reg_n_0_[11] ),
        .O(\spki[11]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[12]_i_1 
       (.I0(mwi[13]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [13]),
        .I3(learn_max),
        .I4(in9[12]),
        .O(spki[12]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[13]_i_1 
       (.I0(mwi[14]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [14]),
        .I3(learn_max),
        .I4(in9[13]),
        .O(spki[13]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[14]_i_1 
       (.I0(mwi[15]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [15]),
        .I3(learn_max),
        .I4(in9[14]),
        .O(spki[14]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[15]_i_1 
       (.I0(mwi[16]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [16]),
        .I3(learn_max),
        .I4(in9[15]),
        .O(spki[15]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_10 
       (.I0(Q[14]),
        .I1(\spki_reg_n_0_[14] ),
        .O(\spki[15]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_11 
       (.I0(Q[13]),
        .I1(\spki_reg_n_0_[13] ),
        .O(\spki[15]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_12 
       (.I0(Q[12]),
        .I1(\spki_reg_n_0_[12] ),
        .O(\spki[15]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_13 
       (.I0(\candidate_reg_n_0_[15] ),
        .I1(\spki_reg_n_0_[15] ),
        .O(\spki[15]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_14 
       (.I0(\candidate_reg_n_0_[14] ),
        .I1(\spki_reg_n_0_[14] ),
        .O(\spki[15]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_15 
       (.I0(\candidate_reg_n_0_[13] ),
        .I1(\spki_reg_n_0_[13] ),
        .O(\spki[15]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_16 
       (.I0(\candidate_reg_n_0_[12] ),
        .I1(\spki_reg_n_0_[12] ),
        .O(\spki[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[15]_i_3 
       (.I0(\spki_reg[19]_i_7_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[19]_i_8_n_5 ),
        .I3(\spki_reg_n_0_[15] ),
        .O(\spki[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[15]_i_4 
       (.I0(\spki_reg[19]_i_7_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[19]_i_8_n_6 ),
        .I3(\spki_reg_n_0_[14] ),
        .O(\spki[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[15]_i_5 
       (.I0(\spki_reg[19]_i_7_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[19]_i_8_n_7 ),
        .I3(\spki_reg_n_0_[13] ),
        .O(\spki[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[15]_i_6 
       (.I0(\spki_reg[15]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[15]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[12] ),
        .O(\spki[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[15]_i_9 
       (.I0(Q[15]),
        .I1(\spki_reg_n_0_[15] ),
        .O(\spki[15]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[16]_i_1 
       (.I0(mwi[17]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [17]),
        .I3(learn_max),
        .I4(in9[16]),
        .O(spki[16]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[17]_i_1 
       (.I0(mwi[18]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [18]),
        .I3(learn_max),
        .I4(in9[17]),
        .O(spki[17]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[18]_i_1 
       (.I0(mwi[19]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [19]),
        .I3(learn_max),
        .I4(in9[18]),
        .O(spki[18]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[19]_i_1 
       (.I0(mwi[20]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [20]),
        .I3(learn_max),
        .I4(in9[19]),
        .O(spki[19]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_10 
       (.I0(Q[18]),
        .I1(\spki_reg_n_0_[18] ),
        .O(\spki[19]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_11 
       (.I0(Q[17]),
        .I1(\spki_reg_n_0_[17] ),
        .O(\spki[19]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_12 
       (.I0(Q[16]),
        .I1(\spki_reg_n_0_[16] ),
        .O(\spki[19]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_13 
       (.I0(\candidate_reg_n_0_[19] ),
        .I1(\spki_reg_n_0_[19] ),
        .O(\spki[19]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_14 
       (.I0(\candidate_reg_n_0_[18] ),
        .I1(\spki_reg_n_0_[18] ),
        .O(\spki[19]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_15 
       (.I0(\candidate_reg_n_0_[17] ),
        .I1(\spki_reg_n_0_[17] ),
        .O(\spki[19]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_16 
       (.I0(\candidate_reg_n_0_[16] ),
        .I1(\spki_reg_n_0_[16] ),
        .O(\spki[19]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[19]_i_3 
       (.I0(\spki_reg[23]_i_7_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[23]_i_8_n_5 ),
        .I3(\spki_reg_n_0_[19] ),
        .O(\spki[19]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[19]_i_4 
       (.I0(\spki_reg[23]_i_7_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[23]_i_8_n_6 ),
        .I3(\spki_reg_n_0_[18] ),
        .O(\spki[19]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[19]_i_5 
       (.I0(\spki_reg[23]_i_7_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[23]_i_8_n_7 ),
        .I3(\spki_reg_n_0_[17] ),
        .O(\spki[19]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[19]_i_6 
       (.I0(\spki_reg[19]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[19]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[16] ),
        .O(\spki[19]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[19]_i_9 
       (.I0(Q[19]),
        .I1(\spki_reg_n_0_[19] ),
        .O(\spki[19]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[1]_i_1 
       (.I0(mwi[2]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [2]),
        .I3(learn_max),
        .I4(in9[1]),
        .O(spki[1]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[20]_i_1 
       (.I0(mwi[21]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [21]),
        .I3(learn_max),
        .I4(in9[20]),
        .O(spki[20]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[21]_i_1 
       (.I0(mwi[22]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [22]),
        .I3(learn_max),
        .I4(in9[21]),
        .O(spki[21]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[22]_i_1 
       (.I0(mwi[23]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [23]),
        .I3(learn_max),
        .I4(in9[22]),
        .O(spki[22]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[23]_i_1 
       (.I0(mwi[24]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [24]),
        .I3(learn_max),
        .I4(in9[23]),
        .O(spki[23]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_10 
       (.I0(Q[22]),
        .I1(\spki_reg_n_0_[22] ),
        .O(\spki[23]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_11 
       (.I0(Q[21]),
        .I1(\spki_reg_n_0_[21] ),
        .O(\spki[23]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_12 
       (.I0(Q[20]),
        .I1(\spki_reg_n_0_[20] ),
        .O(\spki[23]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_13 
       (.I0(\candidate_reg_n_0_[23] ),
        .I1(\spki_reg_n_0_[23] ),
        .O(\spki[23]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_14 
       (.I0(\candidate_reg_n_0_[22] ),
        .I1(\spki_reg_n_0_[22] ),
        .O(\spki[23]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_15 
       (.I0(\candidate_reg_n_0_[21] ),
        .I1(\spki_reg_n_0_[21] ),
        .O(\spki[23]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_16 
       (.I0(\candidate_reg_n_0_[20] ),
        .I1(\spki_reg_n_0_[20] ),
        .O(\spki[23]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[23]_i_3 
       (.I0(\spki_reg[27]_i_7_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[27]_i_8_n_5 ),
        .I3(\spki_reg_n_0_[23] ),
        .O(\spki[23]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[23]_i_4 
       (.I0(\spki_reg[27]_i_7_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[27]_i_8_n_6 ),
        .I3(\spki_reg_n_0_[22] ),
        .O(\spki[23]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[23]_i_5 
       (.I0(\spki_reg[27]_i_7_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[27]_i_8_n_7 ),
        .I3(\spki_reg_n_0_[21] ),
        .O(\spki[23]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[23]_i_6 
       (.I0(\spki_reg[23]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[23]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[20] ),
        .O(\spki[23]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[23]_i_9 
       (.I0(Q[23]),
        .I1(\spki_reg_n_0_[23] ),
        .O(\spki[23]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[24]_i_1 
       (.I0(mwi[25]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [25]),
        .I3(learn_max),
        .I4(in9[24]),
        .O(spki[24]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[25]_i_1 
       (.I0(mwi[26]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [26]),
        .I3(learn_max),
        .I4(in9[25]),
        .O(spki[25]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[26]_i_1 
       (.I0(mwi[27]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [27]),
        .I3(learn_max),
        .I4(in9[26]),
        .O(spki[26]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[27]_i_1 
       (.I0(mwi[28]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [28]),
        .I3(learn_max),
        .I4(in9[27]),
        .O(spki[27]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_10 
       (.I0(Q[26]),
        .I1(\spki_reg_n_0_[26] ),
        .O(\spki[27]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_11 
       (.I0(Q[25]),
        .I1(\spki_reg_n_0_[25] ),
        .O(\spki[27]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_12 
       (.I0(Q[24]),
        .I1(\spki_reg_n_0_[24] ),
        .O(\spki[27]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_13 
       (.I0(\candidate_reg_n_0_[27] ),
        .I1(\spki_reg_n_0_[27] ),
        .O(\spki[27]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_14 
       (.I0(\candidate_reg_n_0_[26] ),
        .I1(\spki_reg_n_0_[26] ),
        .O(\spki[27]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_15 
       (.I0(\candidate_reg_n_0_[25] ),
        .I1(\spki_reg_n_0_[25] ),
        .O(\spki[27]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_16 
       (.I0(\candidate_reg_n_0_[24] ),
        .I1(\spki_reg_n_0_[24] ),
        .O(\spki[27]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[27]_i_3 
       (.I0(\spki_reg[31]_i_10_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[31]_i_11_n_5 ),
        .I3(\spki_reg_n_0_[27] ),
        .O(\spki[27]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[27]_i_4 
       (.I0(\spki_reg[31]_i_10_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[31]_i_11_n_6 ),
        .I3(\spki_reg_n_0_[26] ),
        .O(\spki[27]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[27]_i_5 
       (.I0(\spki_reg[31]_i_10_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[31]_i_11_n_7 ),
        .I3(\spki_reg_n_0_[25] ),
        .O(\spki[27]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[27]_i_6 
       (.I0(\spki_reg[27]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[27]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[24] ),
        .O(\spki[27]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[27]_i_9 
       (.I0(Q[27]),
        .I1(\spki_reg_n_0_[27] ),
        .O(\spki[27]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[28]_i_1 
       (.I0(mwi[29]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [29]),
        .I3(learn_max),
        .I4(in9[28]),
        .O(spki[28]));
  LUT2 #(
    .INIT(4'h2)) 
    \spki[29]_i_1 
       (.I0(in9[29]),
        .I1(learn_max),
        .O(spki[29]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[2]_i_1 
       (.I0(mwi[3]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [3]),
        .I3(learn_max),
        .I4(in9[2]),
        .O(spki[2]));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \spki[30]_i_1 
       (.I0(in9[30]),
        .I1(learn_max),
        .O(spki[30]));
  LUT4 #(
    .INIT(16'hAA8A)) 
    \spki[31]_i_1 
       (.I0(p_1_in__0[0]),
        .I1(learn_max),
        .I2(\FSM_onehot_state[1]_i_3_n_0 ),
        .I3(state1),
        .O(\spki[31]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \spki[31]_i_12 
       (.I0(\spki_reg_n_0_[31] ),
        .O(p_0_in_0[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \spki[31]_i_13 
       (.I0(\spki_reg_n_0_[30] ),
        .O(p_0_in_0[30]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[31]_i_14 
       (.I0(Q[29]),
        .I1(\spki_reg_n_0_[29] ),
        .O(\spki[31]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[31]_i_15 
       (.I0(Q[28]),
        .I1(\spki_reg_n_0_[28] ),
        .O(\spki[31]_i_15_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \spki[31]_i_16 
       (.I0(\spki_reg_n_0_[31] ),
        .O(\spki[31]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \spki[31]_i_17 
       (.I0(\spki_reg_n_0_[30] ),
        .O(\spki[31]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[31]_i_18 
       (.I0(\candidate_reg_n_0_[29] ),
        .I1(\spki_reg_n_0_[29] ),
        .O(\spki[31]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[31]_i_19 
       (.I0(\candidate_reg_n_0_[28] ),
        .I1(\spki_reg_n_0_[28] ),
        .O(\spki[31]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \spki[31]_i_2 
       (.I0(in9[31]),
        .I1(learn_max),
        .O(spki[31]));
  LUT4 #(
    .INIT(16'hA959)) 
    \spki[31]_i_4 
       (.I0(\spki_reg_n_0_[31] ),
        .I1(\spki_reg[31]_i_8_n_3 ),
        .I2(\FSM_onehot_state[1]_i_3_n_0 ),
        .I3(\spki_reg[31]_i_9_n_3 ),
        .O(\spki[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hE21D)) 
    \spki[31]_i_5 
       (.I0(\spki_reg[31]_i_8_n_3 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[31]_i_9_n_3 ),
        .I3(\spki_reg_n_0_[30] ),
        .O(\spki[31]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hE21D)) 
    \spki[31]_i_6 
       (.I0(\spki_reg[31]_i_8_n_3 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[31]_i_9_n_3 ),
        .I3(\spki_reg_n_0_[29] ),
        .O(\spki[31]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[31]_i_7 
       (.I0(\spki_reg[31]_i_10_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[31]_i_11_n_4 ),
        .I3(\spki_reg_n_0_[28] ),
        .O(\spki[31]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[3]_i_1 
       (.I0(mwi[4]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [4]),
        .I3(learn_max),
        .I4(in9[3]),
        .O(spki[3]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_10 
       (.I0(Q[2]),
        .I1(\spki_reg_n_0_[2] ),
        .O(\spki[3]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_11 
       (.I0(Q[1]),
        .I1(\spki_reg_n_0_[1] ),
        .O(\spki[3]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_12 
       (.I0(Q[0]),
        .I1(\spki_reg_n_0_[0] ),
        .O(\spki[3]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_13 
       (.I0(\candidate_reg_n_0_[3] ),
        .I1(\spki_reg_n_0_[3] ),
        .O(\spki[3]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_14 
       (.I0(\candidate_reg_n_0_[2] ),
        .I1(\spki_reg_n_0_[2] ),
        .O(\spki[3]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_15 
       (.I0(\candidate_reg_n_0_[1] ),
        .I1(\spki_reg_n_0_[1] ),
        .O(\spki[3]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_16 
       (.I0(\candidate_reg_n_0_[0] ),
        .I1(\spki_reg_n_0_[0] ),
        .O(\spki[3]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[3]_i_3 
       (.I0(\spki_reg[7]_i_7_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[7]_i_8_n_5 ),
        .I3(\spki_reg_n_0_[3] ),
        .O(\spki[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[3]_i_4 
       (.I0(\spki_reg[7]_i_7_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[7]_i_8_n_6 ),
        .I3(\spki_reg_n_0_[2] ),
        .O(\spki[3]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[3]_i_5 
       (.I0(\spki_reg[7]_i_7_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[7]_i_8_n_7 ),
        .I3(\spki_reg_n_0_[1] ),
        .O(\spki[3]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[3]_i_6 
       (.I0(\spki_reg[3]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[3]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[0] ),
        .O(\spki[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[3]_i_9 
       (.I0(Q[3]),
        .I1(\spki_reg_n_0_[3] ),
        .O(\spki[3]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[4]_i_1 
       (.I0(mwi[5]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [5]),
        .I3(learn_max),
        .I4(in9[4]),
        .O(spki[4]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[5]_i_1 
       (.I0(mwi[6]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [6]),
        .I3(learn_max),
        .I4(in9[5]),
        .O(spki[5]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[6]_i_1 
       (.I0(mwi[7]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [7]),
        .I3(learn_max),
        .I4(in9[6]),
        .O(spki[6]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[7]_i_1 
       (.I0(mwi[8]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [8]),
        .I3(learn_max),
        .I4(in9[7]),
        .O(spki[7]));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_10 
       (.I0(Q[6]),
        .I1(\spki_reg_n_0_[6] ),
        .O(\spki[7]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_11 
       (.I0(Q[5]),
        .I1(\spki_reg_n_0_[5] ),
        .O(\spki[7]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_12 
       (.I0(Q[4]),
        .I1(\spki_reg_n_0_[4] ),
        .O(\spki[7]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_13 
       (.I0(\candidate_reg_n_0_[7] ),
        .I1(\spki_reg_n_0_[7] ),
        .O(\spki[7]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_14 
       (.I0(\candidate_reg_n_0_[6] ),
        .I1(\spki_reg_n_0_[6] ),
        .O(\spki[7]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_15 
       (.I0(\candidate_reg_n_0_[5] ),
        .I1(\spki_reg_n_0_[5] ),
        .O(\spki[7]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_16 
       (.I0(\candidate_reg_n_0_[4] ),
        .I1(\spki_reg_n_0_[4] ),
        .O(\spki[7]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[7]_i_3 
       (.I0(\spki_reg[11]_i_7_n_5 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[11]_i_8_n_5 ),
        .I3(\spki_reg_n_0_[7] ),
        .O(\spki[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[7]_i_4 
       (.I0(\spki_reg[11]_i_7_n_6 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[11]_i_8_n_6 ),
        .I3(\spki_reg_n_0_[6] ),
        .O(\spki[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[7]_i_5 
       (.I0(\spki_reg[11]_i_7_n_7 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[11]_i_8_n_7 ),
        .I3(\spki_reg_n_0_[5] ),
        .O(\spki[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1DE2)) 
    \spki[7]_i_6 
       (.I0(\spki_reg[7]_i_7_n_4 ),
        .I1(\FSM_onehot_state[1]_i_3_n_0 ),
        .I2(\spki_reg[7]_i_8_n_4 ),
        .I3(\spki_reg_n_0_[4] ),
        .O(\spki[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \spki[7]_i_9 
       (.I0(Q[7]),
        .I1(\spki_reg_n_0_[7] ),
        .O(\spki[7]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[8]_i_1 
       (.I0(mwi[9]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [9]),
        .I3(learn_max),
        .I4(in9[8]),
        .O(spki[8]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \spki[9]_i_1 
       (.I0(mwi[10]),
        .I1(CO),
        .I2(\learn_max_reg[29]_0 [10]),
        .I3(learn_max),
        .I4(in9[9]),
        .O(spki[9]));
  FDRE \spki_reg[0] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[0]),
        .Q(\spki_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \spki_reg[10] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[10]),
        .Q(\spki_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \spki_reg[11] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[11]),
        .Q(\spki_reg_n_0_[11] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[11]_i_2 
       (.CI(\spki_reg[7]_i_2_n_0 ),
        .CO({\spki_reg[11]_i_2_n_0 ,\spki_reg[11]_i_2_n_1 ,\spki_reg[11]_i_2_n_2 ,\spki_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[11] ,\spki_reg_n_0_[10] ,\spki_reg_n_0_[9] ,\spki_reg_n_0_[8] }),
        .O(in9[11:8]),
        .S({\spki[11]_i_3_n_0 ,\spki[11]_i_4_n_0 ,\spki[11]_i_5_n_0 ,\spki[11]_i_6_n_0 }));
  CARRY4 \spki_reg[11]_i_7 
       (.CI(\spki_reg[7]_i_7_n_0 ),
        .CO({\spki_reg[11]_i_7_n_0 ,\spki_reg[11]_i_7_n_1 ,\spki_reg[11]_i_7_n_2 ,\spki_reg[11]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O({\spki_reg[11]_i_7_n_4 ,\spki_reg[11]_i_7_n_5 ,\spki_reg[11]_i_7_n_6 ,\spki_reg[11]_i_7_n_7 }),
        .S({\spki[11]_i_9_n_0 ,\spki[11]_i_10_n_0 ,\spki[11]_i_11_n_0 ,\spki[11]_i_12_n_0 }));
  CARRY4 \spki_reg[11]_i_8 
       (.CI(\spki_reg[7]_i_8_n_0 ),
        .CO({\spki_reg[11]_i_8_n_0 ,\spki_reg[11]_i_8_n_1 ,\spki_reg[11]_i_8_n_2 ,\spki_reg[11]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate_reg_n_0_[11] ,\candidate_reg_n_0_[10] ,\candidate_reg_n_0_[9] ,\candidate_reg_n_0_[8] }),
        .O({\spki_reg[11]_i_8_n_4 ,\spki_reg[11]_i_8_n_5 ,\spki_reg[11]_i_8_n_6 ,\spki_reg[11]_i_8_n_7 }),
        .S({\spki[11]_i_13_n_0 ,\spki[11]_i_14_n_0 ,\spki[11]_i_15_n_0 ,\spki[11]_i_16_n_0 }));
  FDRE \spki_reg[12] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[12]),
        .Q(\spki_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \spki_reg[13] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[13]),
        .Q(\spki_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \spki_reg[14] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[14]),
        .Q(\spki_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \spki_reg[15] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[15]),
        .Q(\spki_reg_n_0_[15] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[15]_i_2 
       (.CI(\spki_reg[11]_i_2_n_0 ),
        .CO({\spki_reg[15]_i_2_n_0 ,\spki_reg[15]_i_2_n_1 ,\spki_reg[15]_i_2_n_2 ,\spki_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[15] ,\spki_reg_n_0_[14] ,\spki_reg_n_0_[13] ,\spki_reg_n_0_[12] }),
        .O(in9[15:12]),
        .S({\spki[15]_i_3_n_0 ,\spki[15]_i_4_n_0 ,\spki[15]_i_5_n_0 ,\spki[15]_i_6_n_0 }));
  CARRY4 \spki_reg[15]_i_7 
       (.CI(\spki_reg[11]_i_7_n_0 ),
        .CO({\spki_reg[15]_i_7_n_0 ,\spki_reg[15]_i_7_n_1 ,\spki_reg[15]_i_7_n_2 ,\spki_reg[15]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[15:12]),
        .O({\spki_reg[15]_i_7_n_4 ,\spki_reg[15]_i_7_n_5 ,\spki_reg[15]_i_7_n_6 ,\spki_reg[15]_i_7_n_7 }),
        .S({\spki[15]_i_9_n_0 ,\spki[15]_i_10_n_0 ,\spki[15]_i_11_n_0 ,\spki[15]_i_12_n_0 }));
  CARRY4 \spki_reg[15]_i_8 
       (.CI(\spki_reg[11]_i_8_n_0 ),
        .CO({\spki_reg[15]_i_8_n_0 ,\spki_reg[15]_i_8_n_1 ,\spki_reg[15]_i_8_n_2 ,\spki_reg[15]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate_reg_n_0_[15] ,\candidate_reg_n_0_[14] ,\candidate_reg_n_0_[13] ,\candidate_reg_n_0_[12] }),
        .O({\spki_reg[15]_i_8_n_4 ,\spki_reg[15]_i_8_n_5 ,\spki_reg[15]_i_8_n_6 ,\spki_reg[15]_i_8_n_7 }),
        .S({\spki[15]_i_13_n_0 ,\spki[15]_i_14_n_0 ,\spki[15]_i_15_n_0 ,\spki[15]_i_16_n_0 }));
  FDRE \spki_reg[16] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[16]),
        .Q(\spki_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \spki_reg[17] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[17]),
        .Q(\spki_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \spki_reg[18] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[18]),
        .Q(\spki_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \spki_reg[19] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[19]),
        .Q(\spki_reg_n_0_[19] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[19]_i_2 
       (.CI(\spki_reg[15]_i_2_n_0 ),
        .CO({\spki_reg[19]_i_2_n_0 ,\spki_reg[19]_i_2_n_1 ,\spki_reg[19]_i_2_n_2 ,\spki_reg[19]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[19] ,\spki_reg_n_0_[18] ,\spki_reg_n_0_[17] ,\spki_reg_n_0_[16] }),
        .O(in9[19:16]),
        .S({\spki[19]_i_3_n_0 ,\spki[19]_i_4_n_0 ,\spki[19]_i_5_n_0 ,\spki[19]_i_6_n_0 }));
  CARRY4 \spki_reg[19]_i_7 
       (.CI(\spki_reg[15]_i_7_n_0 ),
        .CO({\spki_reg[19]_i_7_n_0 ,\spki_reg[19]_i_7_n_1 ,\spki_reg[19]_i_7_n_2 ,\spki_reg[19]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[19:16]),
        .O({\spki_reg[19]_i_7_n_4 ,\spki_reg[19]_i_7_n_5 ,\spki_reg[19]_i_7_n_6 ,\spki_reg[19]_i_7_n_7 }),
        .S({\spki[19]_i_9_n_0 ,\spki[19]_i_10_n_0 ,\spki[19]_i_11_n_0 ,\spki[19]_i_12_n_0 }));
  CARRY4 \spki_reg[19]_i_8 
       (.CI(\spki_reg[15]_i_8_n_0 ),
        .CO({\spki_reg[19]_i_8_n_0 ,\spki_reg[19]_i_8_n_1 ,\spki_reg[19]_i_8_n_2 ,\spki_reg[19]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate_reg_n_0_[19] ,\candidate_reg_n_0_[18] ,\candidate_reg_n_0_[17] ,\candidate_reg_n_0_[16] }),
        .O({\spki_reg[19]_i_8_n_4 ,\spki_reg[19]_i_8_n_5 ,\spki_reg[19]_i_8_n_6 ,\spki_reg[19]_i_8_n_7 }),
        .S({\spki[19]_i_13_n_0 ,\spki[19]_i_14_n_0 ,\spki[19]_i_15_n_0 ,\spki[19]_i_16_n_0 }));
  FDRE \spki_reg[1] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[1]),
        .Q(\spki_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \spki_reg[20] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[20]),
        .Q(\spki_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \spki_reg[21] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[21]),
        .Q(\spki_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \spki_reg[22] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[22]),
        .Q(\spki_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \spki_reg[23] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[23]),
        .Q(\spki_reg_n_0_[23] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[23]_i_2 
       (.CI(\spki_reg[19]_i_2_n_0 ),
        .CO({\spki_reg[23]_i_2_n_0 ,\spki_reg[23]_i_2_n_1 ,\spki_reg[23]_i_2_n_2 ,\spki_reg[23]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[23] ,\spki_reg_n_0_[22] ,\spki_reg_n_0_[21] ,\spki_reg_n_0_[20] }),
        .O(in9[23:20]),
        .S({\spki[23]_i_3_n_0 ,\spki[23]_i_4_n_0 ,\spki[23]_i_5_n_0 ,\spki[23]_i_6_n_0 }));
  CARRY4 \spki_reg[23]_i_7 
       (.CI(\spki_reg[19]_i_7_n_0 ),
        .CO({\spki_reg[23]_i_7_n_0 ,\spki_reg[23]_i_7_n_1 ,\spki_reg[23]_i_7_n_2 ,\spki_reg[23]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[23:20]),
        .O({\spki_reg[23]_i_7_n_4 ,\spki_reg[23]_i_7_n_5 ,\spki_reg[23]_i_7_n_6 ,\spki_reg[23]_i_7_n_7 }),
        .S({\spki[23]_i_9_n_0 ,\spki[23]_i_10_n_0 ,\spki[23]_i_11_n_0 ,\spki[23]_i_12_n_0 }));
  CARRY4 \spki_reg[23]_i_8 
       (.CI(\spki_reg[19]_i_8_n_0 ),
        .CO({\spki_reg[23]_i_8_n_0 ,\spki_reg[23]_i_8_n_1 ,\spki_reg[23]_i_8_n_2 ,\spki_reg[23]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate_reg_n_0_[23] ,\candidate_reg_n_0_[22] ,\candidate_reg_n_0_[21] ,\candidate_reg_n_0_[20] }),
        .O({\spki_reg[23]_i_8_n_4 ,\spki_reg[23]_i_8_n_5 ,\spki_reg[23]_i_8_n_6 ,\spki_reg[23]_i_8_n_7 }),
        .S({\spki[23]_i_13_n_0 ,\spki[23]_i_14_n_0 ,\spki[23]_i_15_n_0 ,\spki[23]_i_16_n_0 }));
  FDRE \spki_reg[24] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[24]),
        .Q(\spki_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \spki_reg[25] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[25]),
        .Q(\spki_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \spki_reg[26] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[26]),
        .Q(\spki_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \spki_reg[27] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[27]),
        .Q(\spki_reg_n_0_[27] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[27]_i_2 
       (.CI(\spki_reg[23]_i_2_n_0 ),
        .CO({\spki_reg[27]_i_2_n_0 ,\spki_reg[27]_i_2_n_1 ,\spki_reg[27]_i_2_n_2 ,\spki_reg[27]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[27] ,\spki_reg_n_0_[26] ,\spki_reg_n_0_[25] ,\spki_reg_n_0_[24] }),
        .O(in9[27:24]),
        .S({\spki[27]_i_3_n_0 ,\spki[27]_i_4_n_0 ,\spki[27]_i_5_n_0 ,\spki[27]_i_6_n_0 }));
  CARRY4 \spki_reg[27]_i_7 
       (.CI(\spki_reg[23]_i_7_n_0 ),
        .CO({\spki_reg[27]_i_7_n_0 ,\spki_reg[27]_i_7_n_1 ,\spki_reg[27]_i_7_n_2 ,\spki_reg[27]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[27:24]),
        .O({\spki_reg[27]_i_7_n_4 ,\spki_reg[27]_i_7_n_5 ,\spki_reg[27]_i_7_n_6 ,\spki_reg[27]_i_7_n_7 }),
        .S({\spki[27]_i_9_n_0 ,\spki[27]_i_10_n_0 ,\spki[27]_i_11_n_0 ,\spki[27]_i_12_n_0 }));
  CARRY4 \spki_reg[27]_i_8 
       (.CI(\spki_reg[23]_i_8_n_0 ),
        .CO({\spki_reg[27]_i_8_n_0 ,\spki_reg[27]_i_8_n_1 ,\spki_reg[27]_i_8_n_2 ,\spki_reg[27]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate_reg_n_0_[27] ,\candidate_reg_n_0_[26] ,\candidate_reg_n_0_[25] ,\candidate_reg_n_0_[24] }),
        .O({\spki_reg[27]_i_8_n_4 ,\spki_reg[27]_i_8_n_5 ,\spki_reg[27]_i_8_n_6 ,\spki_reg[27]_i_8_n_7 }),
        .S({\spki[27]_i_13_n_0 ,\spki[27]_i_14_n_0 ,\spki[27]_i_15_n_0 ,\spki[27]_i_16_n_0 }));
  FDRE \spki_reg[28] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[28]),
        .Q(\spki_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \spki_reg[29] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[29]),
        .Q(\spki_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \spki_reg[2] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[2]),
        .Q(\spki_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \spki_reg[30] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[30]),
        .Q(\spki_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \spki_reg[31] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[31]),
        .Q(\spki_reg_n_0_[31] ),
        .R(p_0_in));
  CARRY4 \spki_reg[31]_i_10 
       (.CI(\spki_reg[27]_i_7_n_0 ),
        .CO({\spki_reg[31]_i_10_n_0 ,\spki_reg[31]_i_10_n_1 ,\spki_reg[31]_i_10_n_2 ,\spki_reg[31]_i_10_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[29:28]}),
        .O({\spki_reg[31]_i_10_n_4 ,\spki_reg[31]_i_10_n_5 ,\spki_reg[31]_i_10_n_6 ,\spki_reg[31]_i_10_n_7 }),
        .S({p_0_in_0,\spki[31]_i_14_n_0 ,\spki[31]_i_15_n_0 }));
  CARRY4 \spki_reg[31]_i_11 
       (.CI(\spki_reg[27]_i_8_n_0 ),
        .CO({\spki_reg[31]_i_11_n_0 ,\spki_reg[31]_i_11_n_1 ,\spki_reg[31]_i_11_n_2 ,\spki_reg[31]_i_11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\candidate_reg_n_0_[29] ,\candidate_reg_n_0_[28] }),
        .O({\spki_reg[31]_i_11_n_4 ,\spki_reg[31]_i_11_n_5 ,\spki_reg[31]_i_11_n_6 ,\spki_reg[31]_i_11_n_7 }),
        .S({\spki[31]_i_16_n_0 ,\spki[31]_i_17_n_0 ,\spki[31]_i_18_n_0 ,\spki[31]_i_19_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[31]_i_3 
       (.CI(\spki_reg[27]_i_2_n_0 ),
        .CO({\NLW_spki_reg[31]_i_3_CO_UNCONNECTED [3],\spki_reg[31]_i_3_n_1 ,\spki_reg[31]_i_3_n_2 ,\spki_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\spki_reg_n_0_[30] ,\spki_reg_n_0_[29] ,\spki_reg_n_0_[28] }),
        .O(in9[31:28]),
        .S({\spki[31]_i_4_n_0 ,\spki[31]_i_5_n_0 ,\spki[31]_i_6_n_0 ,\spki[31]_i_7_n_0 }));
  CARRY4 \spki_reg[31]_i_8 
       (.CI(\spki_reg[31]_i_10_n_0 ),
        .CO({\NLW_spki_reg[31]_i_8_CO_UNCONNECTED [3:1],\spki_reg[31]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_spki_reg[31]_i_8_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 \spki_reg[31]_i_9 
       (.CI(\spki_reg[31]_i_11_n_0 ),
        .CO({\NLW_spki_reg[31]_i_9_CO_UNCONNECTED [3:1],\spki_reg[31]_i_9_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_spki_reg[31]_i_9_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE \spki_reg[3] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[3]),
        .Q(\spki_reg_n_0_[3] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\spki_reg[3]_i_2_n_0 ,\spki_reg[3]_i_2_n_1 ,\spki_reg[3]_i_2_n_2 ,\spki_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[3] ,\spki_reg_n_0_[2] ,\spki_reg_n_0_[1] ,\spki_reg_n_0_[0] }),
        .O(in9[3:0]),
        .S({\spki[3]_i_3_n_0 ,\spki[3]_i_4_n_0 ,\spki[3]_i_5_n_0 ,\spki[3]_i_6_n_0 }));
  CARRY4 \spki_reg[3]_i_7 
       (.CI(1'b0),
        .CO({\spki_reg[3]_i_7_n_0 ,\spki_reg[3]_i_7_n_1 ,\spki_reg[3]_i_7_n_2 ,\spki_reg[3]_i_7_n_3 }),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O({\spki_reg[3]_i_7_n_4 ,\NLW_spki_reg[3]_i_7_O_UNCONNECTED [2:0]}),
        .S({\spki[3]_i_9_n_0 ,\spki[3]_i_10_n_0 ,\spki[3]_i_11_n_0 ,\spki[3]_i_12_n_0 }));
  CARRY4 \spki_reg[3]_i_8 
       (.CI(1'b0),
        .CO({\spki_reg[3]_i_8_n_0 ,\spki_reg[3]_i_8_n_1 ,\spki_reg[3]_i_8_n_2 ,\spki_reg[3]_i_8_n_3 }),
        .CYINIT(1'b1),
        .DI({\candidate_reg_n_0_[3] ,\candidate_reg_n_0_[2] ,\candidate_reg_n_0_[1] ,\candidate_reg_n_0_[0] }),
        .O({\spki_reg[3]_i_8_n_4 ,\NLW_spki_reg[3]_i_8_O_UNCONNECTED [2:0]}),
        .S({\spki[3]_i_13_n_0 ,\spki[3]_i_14_n_0 ,\spki[3]_i_15_n_0 ,\spki[3]_i_16_n_0 }));
  FDRE \spki_reg[4] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[4]),
        .Q(\spki_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \spki_reg[5] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[5]),
        .Q(\spki_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \spki_reg[6] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[6]),
        .Q(\spki_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \spki_reg[7] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[7]),
        .Q(\spki_reg_n_0_[7] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \spki_reg[7]_i_2 
       (.CI(\spki_reg[3]_i_2_n_0 ),
        .CO({\spki_reg[7]_i_2_n_0 ,\spki_reg[7]_i_2_n_1 ,\spki_reg[7]_i_2_n_2 ,\spki_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\spki_reg_n_0_[7] ,\spki_reg_n_0_[6] ,\spki_reg_n_0_[5] ,\spki_reg_n_0_[4] }),
        .O(in9[7:4]),
        .S({\spki[7]_i_3_n_0 ,\spki[7]_i_4_n_0 ,\spki[7]_i_5_n_0 ,\spki[7]_i_6_n_0 }));
  CARRY4 \spki_reg[7]_i_7 
       (.CI(\spki_reg[3]_i_7_n_0 ),
        .CO({\spki_reg[7]_i_7_n_0 ,\spki_reg[7]_i_7_n_1 ,\spki_reg[7]_i_7_n_2 ,\spki_reg[7]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O({\spki_reg[7]_i_7_n_4 ,\spki_reg[7]_i_7_n_5 ,\spki_reg[7]_i_7_n_6 ,\spki_reg[7]_i_7_n_7 }),
        .S({\spki[7]_i_9_n_0 ,\spki[7]_i_10_n_0 ,\spki[7]_i_11_n_0 ,\spki[7]_i_12_n_0 }));
  CARRY4 \spki_reg[7]_i_8 
       (.CI(\spki_reg[3]_i_8_n_0 ),
        .CO({\spki_reg[7]_i_8_n_0 ,\spki_reg[7]_i_8_n_1 ,\spki_reg[7]_i_8_n_2 ,\spki_reg[7]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({\candidate_reg_n_0_[7] ,\candidate_reg_n_0_[6] ,\candidate_reg_n_0_[5] ,\candidate_reg_n_0_[4] }),
        .O({\spki_reg[7]_i_8_n_4 ,\spki_reg[7]_i_8_n_5 ,\spki_reg[7]_i_8_n_6 ,\spki_reg[7]_i_8_n_7 }),
        .S({\spki[7]_i_13_n_0 ,\spki[7]_i_14_n_0 ,\spki[7]_i_15_n_0 ,\spki[7]_i_16_n_0 }));
  FDRE \spki_reg[8] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[8]),
        .Q(\spki_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \spki_reg[9] 
       (.C(aclk),
        .CE(\spki[31]_i_1_n_0 ),
        .D(spki[9]),
        .Q(\spki_reg_n_0_[9] ),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h1)) 
    \width_run[0]_i_11 
       (.I0(threshold[30]),
        .I1(threshold[31]),
        .O(\npki_reg[30]_1 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_12 
       (.I0(\npki_reg[30]_0 [29]),
        .I1(mwi[29]),
        .I2(\npki_reg[30]_0 [28]),
        .I3(mwi[28]),
        .O(\npki_reg[30]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_13 
       (.I0(\npki_reg[30]_0 [27]),
        .I1(mwi[27]),
        .I2(\npki_reg[30]_0 [26]),
        .I3(mwi[26]),
        .O(\npki_reg[30]_1 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_14 
       (.I0(\npki_reg[30]_0 [25]),
        .I1(mwi[25]),
        .I2(\npki_reg[30]_0 [24]),
        .I3(mwi[24]),
        .O(\npki_reg[30]_1 [0]));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \width_run[0]_i_15 
       (.I0(width_run_reg[12]),
        .I1(width_run_reg[13]),
        .I2(width_run_reg[5]),
        .I3(width_run_reg[6]),
        .O(\width_run[0]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \width_run[0]_i_16 
       (.I0(width_run_reg[14]),
        .I1(width_run_reg[2]),
        .I2(width_run_reg[9]),
        .I3(width_run_reg[4]),
        .I4(\width_run[0]_i_26_n_0 ),
        .O(\width_run[0]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h0000000075770000)) 
    \width_run[0]_i_2 
       (.I0(det_v),
        .I1(\learn_max_reg[29]_2 ),
        .I2(m_axis_tready),
        .I3(\elapsed_reg[1]_0 ),
        .I4(mwi_v),
        .I5(\width_run[0]_i_5_n_0 ),
        .O(width_run));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_22 
       (.I0(\npki_reg[30]_0 [23]),
        .I1(mwi[23]),
        .I2(\npki_reg[30]_0 [22]),
        .I3(mwi[22]),
        .O(\out_r_reg[23] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_23 
       (.I0(\npki_reg[30]_0 [21]),
        .I1(mwi[21]),
        .I2(\npki_reg[30]_0 [20]),
        .I3(mwi[20]),
        .O(\out_r_reg[23] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_24 
       (.I0(\npki_reg[30]_0 [19]),
        .I1(mwi[19]),
        .I2(\npki_reg[30]_0 [18]),
        .I3(mwi[18]),
        .O(\out_r_reg[23] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_25 
       (.I0(\npki_reg[30]_0 [17]),
        .I1(mwi[17]),
        .I2(\npki_reg[30]_0 [16]),
        .I3(mwi[16]),
        .O(\out_r_reg[23] [0]));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \width_run[0]_i_26 
       (.I0(width_run_reg[3]),
        .I1(width_run_reg[11]),
        .I2(width_run_reg[1]),
        .I3(width_run_reg[0]),
        .O(\width_run[0]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_32 
       (.I0(\npki_reg[30]_0 [15]),
        .I1(mwi[15]),
        .I2(\npki_reg[30]_0 [14]),
        .I3(mwi[14]),
        .O(\out_r_reg[15] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_33 
       (.I0(\npki_reg[30]_0 [13]),
        .I1(mwi[13]),
        .I2(\npki_reg[30]_0 [12]),
        .I3(mwi[12]),
        .O(\out_r_reg[15] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_34 
       (.I0(\npki_reg[30]_0 [11]),
        .I1(mwi[11]),
        .I2(\npki_reg[30]_0 [10]),
        .I3(mwi[10]),
        .O(\out_r_reg[15] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_35 
       (.I0(\npki_reg[30]_0 [9]),
        .I1(mwi[9]),
        .I2(\npki_reg[30]_0 [8]),
        .I3(mwi[8]),
        .O(\out_r_reg[15] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_40 
       (.I0(\npki_reg[30]_0 [7]),
        .I1(mwi[7]),
        .I2(\npki_reg[30]_0 [6]),
        .I3(mwi[6]),
        .O(\out_r_reg[7] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_41 
       (.I0(\npki_reg[30]_0 [5]),
        .I1(mwi[5]),
        .I2(\npki_reg[30]_0 [4]),
        .I3(mwi[4]),
        .O(\out_r_reg[7] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_42 
       (.I0(\npki_reg[30]_0 [3]),
        .I1(mwi[3]),
        .I2(\npki_reg[30]_0 [2]),
        .I3(mwi[2]),
        .O(\out_r_reg[7] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    \width_run[0]_i_43 
       (.I0(\npki_reg[30]_0 [1]),
        .I1(mwi[1]),
        .I2(\npki_reg[30]_0 [0]),
        .I3(mwi[0]),
        .O(\out_r_reg[7] [0]));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \width_run[0]_i_5 
       (.I0(\width_run[0]_i_15_n_0 ),
        .I1(width_run_reg[7]),
        .I2(width_run_reg[15]),
        .I3(width_run_reg[8]),
        .I4(width_run_reg[10]),
        .I5(\width_run[0]_i_16_n_0 ),
        .O(\width_run[0]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \width_run[0]_i_6 
       (.I0(width_run_reg[0]),
        .O(\width_run[0]_i_6_n_0 ));
  FDRE \width_run_reg[0] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[0]_i_3_n_7 ),
        .Q(width_run_reg[0]),
        .R(\width_run_reg[0]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\width_run_reg[0]_i_3_n_0 ,\width_run_reg[0]_i_3_n_1 ,\width_run_reg[0]_i_3_n_2 ,\width_run_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\width_run_reg[0]_i_3_n_4 ,\width_run_reg[0]_i_3_n_5 ,\width_run_reg[0]_i_3_n_6 ,\width_run_reg[0]_i_3_n_7 }),
        .S({width_run_reg[3:1],\width_run[0]_i_6_n_0 }));
  FDRE \width_run_reg[10] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[8]_i_1_n_5 ),
        .Q(width_run_reg[10]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[11] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[8]_i_1_n_4 ),
        .Q(width_run_reg[11]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[12] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[12]_i_1_n_7 ),
        .Q(width_run_reg[12]),
        .R(\width_run_reg[0]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[12]_i_1 
       (.CI(\width_run_reg[8]_i_1_n_0 ),
        .CO({\NLW_width_run_reg[12]_i_1_CO_UNCONNECTED [3],\width_run_reg[12]_i_1_n_1 ,\width_run_reg[12]_i_1_n_2 ,\width_run_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\width_run_reg[12]_i_1_n_4 ,\width_run_reg[12]_i_1_n_5 ,\width_run_reg[12]_i_1_n_6 ,\width_run_reg[12]_i_1_n_7 }),
        .S(width_run_reg[15:12]));
  FDRE \width_run_reg[13] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[12]_i_1_n_6 ),
        .Q(width_run_reg[13]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[14] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[12]_i_1_n_5 ),
        .Q(width_run_reg[14]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[15] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[12]_i_1_n_4 ),
        .Q(width_run_reg[15]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[1] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[0]_i_3_n_6 ),
        .Q(width_run_reg[1]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[2] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[0]_i_3_n_5 ),
        .Q(width_run_reg[2]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[3] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[0]_i_3_n_4 ),
        .Q(width_run_reg[3]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[4] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[4]_i_1_n_7 ),
        .Q(width_run_reg[4]),
        .R(\width_run_reg[0]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[4]_i_1 
       (.CI(\width_run_reg[0]_i_3_n_0 ),
        .CO({\width_run_reg[4]_i_1_n_0 ,\width_run_reg[4]_i_1_n_1 ,\width_run_reg[4]_i_1_n_2 ,\width_run_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\width_run_reg[4]_i_1_n_4 ,\width_run_reg[4]_i_1_n_5 ,\width_run_reg[4]_i_1_n_6 ,\width_run_reg[4]_i_1_n_7 }),
        .S(width_run_reg[7:4]));
  FDRE \width_run_reg[5] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[4]_i_1_n_6 ),
        .Q(width_run_reg[5]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[6] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[4]_i_1_n_5 ),
        .Q(width_run_reg[6]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[7] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[4]_i_1_n_4 ),
        .Q(width_run_reg[7]),
        .R(\width_run_reg[0]_0 ));
  FDRE \width_run_reg[8] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[8]_i_1_n_7 ),
        .Q(width_run_reg[8]),
        .R(\width_run_reg[0]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \width_run_reg[8]_i_1 
       (.CI(\width_run_reg[4]_i_1_n_0 ),
        .CO({\width_run_reg[8]_i_1_n_0 ,\width_run_reg[8]_i_1_n_1 ,\width_run_reg[8]_i_1_n_2 ,\width_run_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\width_run_reg[8]_i_1_n_4 ,\width_run_reg[8]_i_1_n_5 ,\width_run_reg[8]_i_1_n_6 ,\width_run_reg[8]_i_1_n_7 }),
        .S(width_run_reg[11:8]));
  FDRE \width_run_reg[9] 
       (.C(aclk),
        .CE(width_run),
        .D(\width_run_reg[8]_i_1_n_6 ),
        .Q(width_run_reg[9]),
        .R(\width_run_reg[0]_0 ));
endmodule

(* ORIG_REF_NAME = "ecg_soc_top" *) 
module ecg_system_ecg_pt_chain_1_0_ecg_soc_top
   (m_axis_tvalid_reg,
    v3_reg,
    m_axis_tdata,
    m_axis_tlast,
    aclk,
    s_axis_tdata,
    m_axis_tready,
    aresetn,
    s_axis_tvalid,
    s_axis_tlast);
  output m_axis_tvalid_reg;
  output v3_reg;
  output [31:0]m_axis_tdata;
  output m_axis_tlast;
  input aclk;
  input [15:0]s_axis_tdata;
  input m_axis_tready;
  input aresetn;
  input s_axis_tvalid;
  input s_axis_tlast;

  wire aclk;
  wire aresetn;
  wire [15:0]bp;
  wire bp_l;
  wire bp_r;
  wire bp_v;
  wire [19:0]clipped;
  wire [29:0]det_data;
  wire det_l;
  wire det_v;
  wire [29:0]learn_max1_out;
  wire [29:0]learn_max__0;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid_reg;
  wire [29:0]mwi;
  wire mwi_l;
  wire mwi_v;
  wire p_0_in;
  wire [19:0]p_2_in;
  wire peak;
  wire [19:0]pending_mwi;
  wire [15:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [31:0]sq;
  wire [0:0]sq_r;
  wire sq_v;
  wire [0:0]sr;
  wire [0:0]sr1;
  wire [0:0]\sr_reg[53]_4 ;
  wire [29:0]threshold;
  wire u_cls_n_1;
  wire u_cls_n_10;
  wire u_cls_n_11;
  wire u_cls_n_12;
  wire u_cls_n_13;
  wire u_cls_n_3;
  wire u_cls_n_4;
  wire u_cls_n_8;
  wire u_det_n_129;
  wire u_det_n_130;
  wire u_det_n_131;
  wire u_det_n_132;
  wire u_det_n_133;
  wire u_det_n_134;
  wire u_det_n_135;
  wire u_det_n_136;
  wire u_det_n_137;
  wire u_det_n_138;
  wire u_det_n_139;
  wire u_det_n_140;
  wire u_det_n_141;
  wire u_det_n_142;
  wire u_det_n_143;
  wire u_det_n_144;
  wire u_det_n_145;
  wire u_det_n_146;
  wire u_det_n_53;
  wire u_det_n_54;
  wire u_det_n_55;
  wire u_det_n_56;
  wire u_det_n_57;
  wire u_det_n_88;
  wire u_det_n_89;
  wire u_det_n_90;
  wire u_det_n_91;
  wire u_det_n_92;
  wire u_det_n_93;
  wire u_det_n_94;
  wire u_det_n_95;
  wire u_det_n_96;
  wire u_det_n_97;
  wire u_det_n_98;
  wire u_mwi_n_33;
  wire u_mwi_n_34;
  wire u_mwi_n_35;
  wire u_mwi_n_36;
  wire u_mwi_n_37;
  wire u_mwi_n_38;
  wire u_mwi_n_39;
  wire u_mwi_n_40;
  wire u_mwi_n_41;
  wire u_mwi_n_42;
  wire u_mwi_n_43;
  wire u_mwi_n_44;
  wire u_mwi_n_45;
  wire u_mwi_n_46;
  wire u_mwi_n_47;
  wire u_mwi_n_48;
  wire u_mwi_n_79;
  wire u_sq_n_0;
  wire u_sq_n_33;
  wire v1;
  wire v3_reg;
  wire [0:0]x1;

  ecg_system_ecg_pt_chain_1_0_ecg_bandpass u_bp
       (.aclk(aclk),
        .aresetn(aresetn),
        .bp(bp),
        .bp_r(bp_r),
        .bp_v(bp_v),
        .last3_reg_0(bp_l),
        .last3_reg_1(v3_reg),
        .p_0_in(p_0_in),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .sr1(sr1));
  ecg_system_ecg_pt_chain_1_0_ecg_classifier u_cls
       (.CO(u_cls_n_13),
        .D(p_2_in),
        .E(x1),
        .Q(pending_mwi),
        .aclk(aclk),
        .aresetn(aresetn),
        .bp_r(bp_r),
        .bp_v(bp_v),
        .busy_reg_0(u_cls_n_1),
        .det_l(det_l),
        .det_v(det_v),
        .last1_reg(u_cls_n_11),
        .\learn_count_reg[0] (u_det_n_53),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(sq_v),
        .m_axis_tvalid_reg_0(m_axis_tvalid_reg),
        .m_axis_tvalid_reg_1(u_det_n_145),
        .mwi_l(mwi_l),
        .mwi_v(mwi_v),
        .p_0_in(p_0_in),
        .peak(peak),
        .\pending_class_reg[0]_0 (u_det_n_146),
        .\pending_mwi_reg[19]_0 (clipped),
        .s_axis_tvalid(s_axis_tvalid),
        .sel(u_cls_n_4),
        .sq_r(sq_r),
        .sr(sr),
        .sr1(sr1),
        .v1(v1),
        .v1_reg(u_cls_n_3),
        .v1_reg_0(u_cls_n_10),
        .v1_reg_1(u_cls_n_12),
        .v2_reg(u_cls_n_8),
        .v3_reg(v3_reg));
  ecg_system_ecg_pt_chain_1_0_ecg_peak_detector u_det
       (.CO(u_mwi_n_79),
        .D(p_2_in),
        .\FSM_onehot_state_reg[2]_0 (u_det_n_53),
        .Q(det_data),
        .S({u_det_n_54,u_det_n_55,u_det_n_56,u_det_n_57}),
        .aclk(aclk),
        .aresetn(aresetn),
        .det_l(det_l),
        .det_v(det_v),
        .\elapsed_reg[1]_0 (m_axis_tvalid_reg),
        .\learn_max_reg[15]_0 ({u_det_n_88,u_det_n_89,u_det_n_90,u_det_n_91}),
        .\learn_max_reg[23]_0 ({u_det_n_92,u_det_n_93,u_det_n_94,u_det_n_95}),
        .\learn_max_reg[29]_0 (learn_max__0),
        .\learn_max_reg[29]_1 ({u_det_n_96,u_det_n_97,u_det_n_98}),
        .\learn_max_reg[29]_2 (u_cls_n_1),
        .\learn_max_reg[29]_3 (learn_max1_out),
        .\m_axis_qrs_width_reg[5]_0 (u_det_n_146),
        .\m_axis_tdata_reg[19] (pending_mwi),
        .m_axis_tlast_reg_0(u_cls_n_11),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid_reg_0(u_det_n_145),
        .m_axis_tvalid_reg_1(u_cls_n_12),
        .mwi(mwi),
        .mwi_v(mwi_v),
        .\npki_reg[0]_0 ({u_mwi_n_46,u_mwi_n_47,u_mwi_n_48}),
        .\npki_reg[30]_0 (threshold),
        .\npki_reg[30]_1 ({u_det_n_141,u_det_n_142,u_det_n_143,u_det_n_144}),
        .\npki_reg[31]_i_13_0 ({u_mwi_n_38,u_mwi_n_39,u_mwi_n_40,u_mwi_n_41}),
        .\npki_reg[31]_i_34_0 ({u_mwi_n_34,u_mwi_n_35,u_mwi_n_36,u_mwi_n_37}),
        .\npki_reg[31]_i_4_0 ({u_mwi_n_42,u_mwi_n_43,u_mwi_n_44,u_mwi_n_45}),
        .\out_r_reg[15] ({u_det_n_133,u_det_n_134,u_det_n_135,u_det_n_136}),
        .\out_r_reg[23] ({u_det_n_137,u_det_n_138,u_det_n_139,u_det_n_140}),
        .\out_r_reg[7] ({u_det_n_129,u_det_n_130,u_det_n_131,u_det_n_132}),
        .p_0_in(p_0_in),
        .peak(peak),
        .\pending_class_reg[0] (u_cls_n_13),
        .\prev1_reg[19]_0 (clipped),
        .\prev1_reg[29]_0 (u_cls_n_10),
        .sel(u_cls_n_4),
        .\width_run_reg[0]_0 (u_mwi_n_33));
  ecg_system_ecg_pt_chain_1_0_ecg_mwi u_mwi
       (.CO(u_mwi_n_79),
        .DI(u_sq_n_0),
        .Q(det_data),
        .S({u_det_n_54,u_det_n_55,u_det_n_56,u_det_n_57}),
        .aclk(aclk),
        .aresetn(aresetn),
        .aresetn_0(u_mwi_n_33),
        .last1_reg_0(u_sq_n_33),
        .\learn_max_reg[29] (learn_max__0),
        .\learn_max_reg[29]_0 ({u_det_n_96,u_det_n_97,u_det_n_98}),
        .\learn_max_reg[29]_i_3_0 ({u_det_n_92,u_det_n_93,u_det_n_94,u_det_n_95}),
        .\learn_max_reg[29]_i_4_0 ({u_det_n_88,u_det_n_89,u_det_n_90,u_det_n_91}),
        .m_axis_tdata(sq),
        .mwi(mwi),
        .mwi_l(mwi_l),
        .mwi_v(mwi_v),
        .\out_r_reg[15]_0 ({u_mwi_n_38,u_mwi_n_39,u_mwi_n_40,u_mwi_n_41}),
        .\out_r_reg[23]_0 ({u_mwi_n_42,u_mwi_n_43,u_mwi_n_44,u_mwi_n_45}),
        .\out_r_reg[29]_0 ({u_mwi_n_46,u_mwi_n_47,u_mwi_n_48}),
        .\out_r_reg[29]_1 (learn_max1_out),
        .\out_r_reg[7]_0 ({u_mwi_n_34,u_mwi_n_35,u_mwi_n_36,u_mwi_n_37}),
        .p_0_in(p_0_in),
        .sr(sr),
        .\sr_reg[53][0]_0 (\sr_reg[53]_4 ),
        .v1_reg_0(u_cls_n_8),
        .\width_run_reg[0] (u_cls_n_10),
        .\width_run_reg[0]_0 ({u_det_n_141,u_det_n_142,u_det_n_143,u_det_n_144}),
        .\width_run_reg[0]_i_17_0 ({u_det_n_129,u_det_n_130,u_det_n_131,u_det_n_132}),
        .\width_run_reg[0]_i_4_0 (threshold),
        .\width_run_reg[0]_i_4_1 ({u_det_n_137,u_det_n_138,u_det_n_139,u_det_n_140}),
        .\width_run_reg[0]_i_7_0 ({u_det_n_133,u_det_n_134,u_det_n_135,u_det_n_136}));
  ecg_system_ecg_pt_chain_1_0_ecg_deriv_square u_sq
       (.DI(u_sq_n_0),
        .E(x1),
        .I3(bp_r),
        .aclk(aclk),
        .bp(bp),
        .last1_reg_0(u_cls_n_3),
        .last2_reg_0(u_sq_n_33),
        .m_axis_tdata(sq),
        .m_axis_tvalid(sq_v),
        .mwi_l(mwi_l),
        .p_0_in(p_0_in),
        .s_axis_tlast(bp_l),
        .s_axis_tvalid(bp_v),
        .sq_r(sq_r),
        .\sum_reg[3] (\sr_reg[53]_4 ),
        .v1(v1));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
