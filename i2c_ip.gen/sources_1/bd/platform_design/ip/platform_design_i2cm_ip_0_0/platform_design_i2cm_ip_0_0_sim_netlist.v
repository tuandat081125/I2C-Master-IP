// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Dec 29 23:28:42 2026
// Host        : LAPTOP-3O671DBN running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               f:/KMA/TKHTN/i2c_ip/i2c_ip.gen/sources_1/bd/platform_design/ip/platform_design_i2cm_ip_0_0/platform_design_i2cm_ip_0_0_sim_netlist.v
// Design      : platform_design_i2cm_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35ticsg324-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "platform_design_i2cm_ip_0_0,i2cm_ip,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "i2cm_ip,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module platform_design_i2cm_ip_0_0
   (scl,
    sda,
    irq,
    s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  inout scl;
  inout sda;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME irq, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output irq;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_AXI_CLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_CLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_AXI_RST RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 6, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input [2:0]s_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [4:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input [2:0]s_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input s_axi_rready;

  wire \<const0> ;
  wire irq;
  wire s_axi_aclk;
  wire [4:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [4:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  (* DRIVE = "12" *) (* IBUF_LOW_PWR *) (* SLEW = "SLOW" *) wire scl;
  (* DRIVE = "12" *) (* IBUF_LOW_PWR *) (* SLEW = "SLOW" *) wire sda;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  platform_design_i2cm_ip_0_0_i2cm_ip inst
       (.axi_arready_reg(s_axi_arready),
        .axi_awready_reg(s_axi_awready),
        .axi_rvalid_reg(s_axi_rvalid),
        .irq(irq),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr[4:2]),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[4:2]),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid),
        .scl(scl),
        .sda(sda));
endmodule

(* ORIG_REF_NAME = "clk_div" *) 
module platform_design_i2cm_ip_0_0_clk_div
   (tick,
    E,
    s_axi_aclk,
    \cnt_reg[0]_0 ,
    Q);
  output tick;
  output [0:0]E;
  input s_axi_aclk;
  input \cnt_reg[0]_0 ;
  input [3:0]Q;

  wire [0:0]E;
  wire [3:0]Q;
  wire \cnt[0]_i_1_n_0 ;
  wire \cnt[1]_i_1_n_0 ;
  wire \cnt[2]_i_1_n_0 ;
  wire \cnt[3]_i_1_n_0 ;
  wire \cnt[4]_i_1_n_0 ;
  wire \cnt[5]_i_1_n_0 ;
  wire \cnt[6]_i_1_n_0 ;
  wire \cnt[7]_i_1_n_0 ;
  wire \cnt[7]_i_2_n_0 ;
  wire \cnt[7]_i_4_n_0 ;
  wire \cnt[7]_i_5_n_0 ;
  wire [7:0]cnt_reg;
  wire \cnt_reg[0]_0 ;
  wire s_axi_aclk;
  wire tick;
  wire tick_i_1_n_0;

  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_1 
       (.I0(cnt_reg[0]),
        .O(\cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt[1]_i_1 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .O(\cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \cnt[2]_i_1 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[0]),
        .O(\cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \cnt[3]_i_1 
       (.I0(cnt_reg[3]),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[2]),
        .O(\cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cnt[4]_i_1 
       (.I0(cnt_reg[4]),
        .I1(cnt_reg[2]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[0]),
        .I4(cnt_reg[3]),
        .O(\cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \cnt[5]_i_1 
       (.I0(cnt_reg[5]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[4]),
        .O(\cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \cnt[6]_i_1 
       (.I0(cnt_reg[6]),
        .I1(\cnt[7]_i_5_n_0 ),
        .I2(cnt_reg[5]),
        .O(\cnt[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAABAAA)) 
    \cnt[7]_i_1 
       (.I0(\cnt_reg[0]_0 ),
        .I1(\cnt[7]_i_4_n_0 ),
        .I2(cnt_reg[7]),
        .I3(cnt_reg[3]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[1]),
        .O(\cnt[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \cnt[7]_i_2 
       (.I0(cnt_reg[7]),
        .I1(cnt_reg[5]),
        .I2(cnt_reg[6]),
        .I3(\cnt[7]_i_5_n_0 ),
        .O(\cnt[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \cnt[7]_i_4 
       (.I0(cnt_reg[6]),
        .I1(cnt_reg[5]),
        .I2(cnt_reg[4]),
        .I3(cnt_reg[0]),
        .O(\cnt[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \cnt[7]_i_5 
       (.I0(cnt_reg[4]),
        .I1(cnt_reg[2]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[0]),
        .I4(cnt_reg[3]),
        .O(\cnt[7]_i_5_n_0 ));
  FDRE \cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[0]_i_1_n_0 ),
        .Q(cnt_reg[0]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[1]_i_1_n_0 ),
        .Q(cnt_reg[1]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[2]_i_1_n_0 ),
        .Q(cnt_reg[2]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[3]_i_1_n_0 ),
        .Q(cnt_reg[3]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[4]_i_1_n_0 ),
        .Q(cnt_reg[4]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[5] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[5]_i_1_n_0 ),
        .Q(cnt_reg[5]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[6] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[6]_i_1_n_0 ),
        .Q(cnt_reg[6]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE \cnt_reg[7] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cnt[7]_i_2_n_0 ),
        .Q(cnt_reg[7]),
        .R(\cnt[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2AAAAAAA)) 
    \tick_cnt[3]_i_2 
       (.I0(tick),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[3]),
        .O(E));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    tick_i_1
       (.I0(\cnt[7]_i_4_n_0 ),
        .I1(cnt_reg[7]),
        .I2(cnt_reg[3]),
        .I3(cnt_reg[2]),
        .I4(cnt_reg[1]),
        .I5(\cnt_reg[0]_0 ),
        .O(tick_i_1_n_0));
  FDRE tick_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(tick_i_1_n_0),
        .Q(tick),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "i2c_bit_ctrl" *) 
module platform_design_i2cm_ip_0_0_i2c_bit_ctrl
   (running,
    bit_done,
    bit_rx,
    dbg,
    tx_q,
    T0,
    sda_oe_reg_0,
    running_reg_0,
    SR,
    s_axi_aclk,
    tx_q_reg_0,
    tick,
    s_axi_aresetn,
    rx_bit_reg_0,
    running2_out,
    state);
  output running;
  output bit_done;
  output bit_rx;
  output [1:0]dbg;
  output tx_q;
  output T0;
  output sda_oe_reg_0;
  output running_reg_0;
  input [0:0]SR;
  input s_axi_aclk;
  input tx_q_reg_0;
  input tick;
  input s_axi_aresetn;
  input [1:0]rx_bit_reg_0;
  input running2_out;
  input [2:0]state;

  wire [0:0]SR;
  wire T0;
  wire bit_done;
  wire bit_rx;
  wire \cmd_q[0]_i_1_n_0 ;
  wire \cmd_q[1]_i_1_n_0 ;
  wire \cmd_q_reg_n_0_[0] ;
  wire \cmd_q_reg_n_0_[1] ;
  wire [1:0]dbg;
  wire done_i_1_n_0;
  wire [1:0]phase;
  wire \phase[0]_i_1_n_0 ;
  wire \phase[1]_i_1_n_0 ;
  wire running;
  wire running2_out;
  wire running_i_1_n_0;
  wire running_reg_0;
  wire rx_bit_i_1_n_0;
  wire rx_bit_i_2_n_0;
  wire [1:0]rx_bit_reg_0;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire scl_oe_i_1_n_0;
  wire sda_oe_i_1_n_0;
  wire sda_oe_reg_0;
  wire [2:0]state;
  wire tick;
  wire tx_q;
  wire tx_q_reg_0;

  LUT6 #(
    .INIT(64'hFFFFFFA700000026)) 
    \cmd_q[0]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(bit_done),
        .I4(running),
        .I5(\cmd_q_reg_n_0_[0] ),
        .O(\cmd_q[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEB0000006A)) 
    \cmd_q[1]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(bit_done),
        .I4(running),
        .I5(\cmd_q_reg_n_0_[1] ),
        .O(\cmd_q[1]_i_1_n_0 ));
  FDSE \cmd_q_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cmd_q[0]_i_1_n_0 ),
        .Q(\cmd_q_reg_n_0_[0] ),
        .S(SR));
  FDRE \cmd_q_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\cmd_q[1]_i_1_n_0 ),
        .Q(\cmd_q_reg_n_0_[1] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h777F)) 
    \cnt[7]_i_3 
       (.I0(running),
        .I1(s_axi_aresetn),
        .I2(rx_bit_reg_0[0]),
        .I3(dbg[0]),
        .O(running_reg_0));
  LUT5 #(
    .INIT(32'h80000000)) 
    done_i_1
       (.I0(s_axi_aresetn),
        .I1(tick),
        .I2(running),
        .I3(phase[0]),
        .I4(phase[1]),
        .O(done_i_1_n_0));
  FDRE done_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(done_i_1_n_0),
        .Q(bit_done),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00000000DAAA0000)) 
    \phase[0]_i_1 
       (.I0(phase[0]),
        .I1(phase[1]),
        .I2(running),
        .I3(tick),
        .I4(s_axi_aresetn),
        .I5(running2_out),
        .O(\phase[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FF800000)) 
    \phase[1]_i_1 
       (.I0(tick),
        .I1(running),
        .I2(phase[0]),
        .I3(phase[1]),
        .I4(s_axi_aresetn),
        .I5(running2_out),
        .O(\phase[1]_i_1_n_0 ));
  FDRE \phase_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\phase[0]_i_1_n_0 ),
        .Q(phase[0]),
        .R(1'b0));
  FDRE \phase_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\phase[1]_i_1_n_0 ),
        .Q(phase[1]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hBAFAFAFA)) 
    running_i_1
       (.I0(running2_out),
        .I1(tick),
        .I2(running),
        .I3(phase[0]),
        .I4(phase[1]),
        .O(running_i_1_n_0));
  FDRE running_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(running_i_1_n_0),
        .Q(running),
        .R(SR));
  LUT3 #(
    .INIT(8'hB8)) 
    rx_bit_i_1
       (.I0(rx_bit_reg_0[1]),
        .I1(rx_bit_i_2_n_0),
        .I2(bit_rx),
        .O(rx_bit_i_1_n_0));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    rx_bit_i_2
       (.I0(\cmd_q_reg_n_0_[1] ),
        .I1(\cmd_q_reg_n_0_[0] ),
        .I2(phase[0]),
        .I3(phase[1]),
        .I4(running),
        .I5(tick),
        .O(rx_bit_i_2_n_0));
  FDSE rx_bit_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(rx_bit_i_1_n_0),
        .Q(bit_rx),
        .S(SR));
  LUT6 #(
    .INIT(64'hDF5555FF8A0000A8)) 
    scl_oe_i_1
       (.I0(running),
        .I1(\cmd_q_reg_n_0_[1] ),
        .I2(\cmd_q_reg_n_0_[0] ),
        .I3(phase[0]),
        .I4(phase[1]),
        .I5(dbg[0]),
        .O(scl_oe_i_1_n_0));
  FDRE scl_oe_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(scl_oe_i_1_n_0),
        .Q(dbg[0]),
        .R(SR));
  LUT6 #(
    .INIT(64'h121EFFFF121E0000)) 
    sda_oe_i_1
       (.I0(phase[1]),
        .I1(\cmd_q_reg_n_0_[1] ),
        .I2(\cmd_q_reg_n_0_[0] ),
        .I3(tx_q),
        .I4(running),
        .I5(dbg[1]),
        .O(sda_oe_i_1_n_0));
  FDRE sda_oe_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sda_oe_i_1_n_0),
        .Q(dbg[1]),
        .R(SR));
  FDSE tx_q_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(tx_q_reg_0),
        .Q(tx_q),
        .S(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT1 #(
    .INIT(2'h1)) 
    u_scl_buf_i_1
       (.I0(dbg[0]),
        .O(T0));
  LUT1 #(
    .INIT(2'h1)) 
    u_sda_buf_i_1
       (.I0(dbg[1]),
        .O(sda_oe_reg_0));
endmodule

(* ORIG_REF_NAME = "i2c_byte_ctrl" *) 
module platform_design_i2cm_ip_0_0_i2c_byte_ctrl
   (SR,
    \FSM_sequential_state_reg[2]_0 ,
    state,
    running2_out,
    s_axi_rdata,
    s_axi_wdata_0_sp_1,
    tx_q_reg,
    \slv_reg0_reg[0] ,
    s_axi_aclk,
    \tick_cnt_reg[3] ,
    s_axi_aresetn,
    bit_done,
    running,
    s_axi_rdata_2_sp_1,
    s_axi_rdata_1_sp_1,
    bit_rx,
    Q,
    axi_araddr,
    \s_axi_rdata[7] ,
    \s_axi_rdata[7]_0 ,
    dbg,
    s_axi_rdata_6_sp_1,
    done_s_reg,
    p_0_in3_in,
    ack_in,
    done_s,
    s_axi_wdata,
    s_axi_wstrb,
    \slv_reg0_reg[0]_0 ,
    \slv_reg0_reg[0]_1 ,
    tx_q);
  output [0:0]SR;
  output [0:0]\FSM_sequential_state_reg[2]_0 ;
  output [2:0]state;
  output running2_out;
  output [7:0]s_axi_rdata;
  output s_axi_wdata_0_sp_1;
  output tx_q_reg;
  output \slv_reg0_reg[0] ;
  input s_axi_aclk;
  input \tick_cnt_reg[3] ;
  input s_axi_aresetn;
  input bit_done;
  input running;
  input s_axi_rdata_2_sp_1;
  input s_axi_rdata_1_sp_1;
  input bit_rx;
  input [7:0]Q;
  input [2:0]axi_araddr;
  input [0:0]\s_axi_rdata[7] ;
  input \s_axi_rdata[7]_0 ;
  input [3:0]dbg;
  input s_axi_rdata_6_sp_1;
  input done_s_reg;
  input p_0_in3_in;
  input ack_in;
  input done_s;
  input [0:0]s_axi_wdata;
  input [0:0]s_axi_wstrb;
  input \slv_reg0_reg[0]_0 ;
  input \slv_reg0_reg[0]_1 ;
  input tx_q;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire [0:0]\FSM_sequential_state_reg[2]_0 ;
  wire [7:0]Q;
  wire [0:0]SR;
  wire ack_err;
  wire ack_err_i_1_n_0;
  wire ack_err_i_2_n_0;
  wire ack_in;
  wire ack_q;
  wire ack_q_i_1_n_0;
  wire ack_q_reg_n_0;
  wire [2:0]axi_araddr;
  wire [2:0]bit_cnt;
  wire \bit_cnt[1]_i_1_n_0 ;
  wire \bit_cnt_reg_n_0_[0] ;
  wire \bit_cnt_reg_n_0_[1] ;
  wire \bit_cnt_reg_n_0_[2] ;
  wire bit_done;
  wire bit_rx;
  wire bit_tx;
  wire [3:0]dbg;
  wire done_s;
  wire done_s_reg;
  wire [7:7]dout;
  wire p_0_in3_in;
  wire running;
  wire running2_out;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [7:0]s_axi_rdata;
  wire \s_axi_rdata[0]_INST_0_i_1_n_0 ;
  wire \s_axi_rdata[1]_INST_0_i_1_n_0 ;
  wire \s_axi_rdata[2]_INST_0_i_1_n_0 ;
  wire \s_axi_rdata[3]_INST_0_i_1_n_0 ;
  wire \s_axi_rdata[4]_INST_0_i_1_n_0 ;
  wire \s_axi_rdata[5]_INST_0_i_1_n_0 ;
  wire \s_axi_rdata[6]_INST_0_i_1_n_0 ;
  wire [0:0]\s_axi_rdata[7] ;
  wire \s_axi_rdata[7]_0 ;
  wire \s_axi_rdata[7]_INST_0_i_1_n_0 ;
  wire s_axi_rdata_1_sn_1;
  wire s_axi_rdata_2_sn_1;
  wire s_axi_rdata_6_sn_1;
  wire [0:0]s_axi_wdata;
  wire s_axi_wdata_0_sn_1;
  wire [0:0]s_axi_wstrb;
  wire [7:0]shreg;
  wire \shreg[7]_i_1_n_0 ;
  wire \shreg_reg_n_0_[0] ;
  wire \shreg_reg_n_0_[1] ;
  wire \shreg_reg_n_0_[2] ;
  wire \shreg_reg_n_0_[3] ;
  wire \shreg_reg_n_0_[4] ;
  wire \shreg_reg_n_0_[5] ;
  wire \shreg_reg_n_0_[6] ;
  wire \slv_reg0_reg[0] ;
  wire \slv_reg0_reg[0]_0 ;
  wire \slv_reg0_reg[0]_1 ;
  wire [2:0]state;
  wire [2:0]state__0;
  wire \tick_cnt_reg[3] ;
  wire tx_q;
  wire tx_q_reg;

  assign s_axi_rdata_1_sn_1 = s_axi_rdata_1_sp_1;
  assign s_axi_rdata_2_sn_1 = s_axi_rdata_2_sp_1;
  assign s_axi_rdata_6_sn_1 = s_axi_rdata_6_sp_1;
  assign s_axi_wdata_0_sp_1 = s_axi_wdata_0_sn_1;
  LUT6 #(
    .INIT(64'hAAAABFFFAAAA8000)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state__0[0]),
        .I1(bit_done),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h1F1F1E1F)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(s_axi_rdata_1_sn_1),
        .I4(s_axi_rdata_2_sn_1),
        .O(state__0[0]));
  LUT6 #(
    .INIT(64'hAAAABFFFAAAA8000)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state__0[1]),
        .I1(bit_done),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00FFFFF6)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(s_axi_rdata_2_sn_1),
        .I1(s_axi_rdata_1_sn_1),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .O(state__0[1]));
  LUT6 #(
    .INIT(64'hAAAABFFFAAAA8000)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(state__0[2]),
        .I1(bit_done),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[2]),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h7777FEEE)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(s_axi_rdata_2_sn_1),
        .I3(s_axi_rdata_1_sn_1),
        .I4(state[2]),
        .O(state__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h80FF80FF80FFFFFF)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(\bit_cnt_reg_n_0_[2] ),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(\bit_cnt_reg_n_0_[1] ),
        .I3(state[0]),
        .I4(state[2]),
        .I5(state[1]),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h8180)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(\tick_cnt_reg[3] ),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:000,TX_ACK:110,RX_ACK:100,RD_BIT:101,WR_BIT:011,STOP_ST:010,START_ST:001,DONE:111" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:000,TX_ACK:110,RX_ACK:100,RD_BIT:101,WR_BIT:011,STOP_ST:010,START_ST:001,DONE:111" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:000,TX_ACK:110,RX_ACK:100,RD_BIT:101,WR_BIT:011,STOP_ST:010,START_ST:001,DONE:111" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFA3F30000A000)) 
    ack_err_i_1
       (.I0(bit_rx),
        .I1(\tick_cnt_reg[3] ),
        .I2(state[2]),
        .I3(bit_done),
        .I4(ack_err_i_2_n_0),
        .I5(ack_err),
        .O(ack_err_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'hE)) 
    ack_err_i_2
       (.I0(state[0]),
        .I1(state[1]),
        .O(ack_err_i_2_n_0));
  FDRE ack_err_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(ack_err_i_1_n_0),
        .Q(ack_err),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFFB00000008)) 
    ack_q_i_1
       (.I0(ack_in),
        .I1(\tick_cnt_reg[3] ),
        .I2(state[0]),
        .I3(state[1]),
        .I4(state[2]),
        .I5(ack_q_reg_n_0),
        .O(ack_q_i_1_n_0));
  FDSE ack_q_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(ack_q_i_1_n_0),
        .Q(ack_q_reg_n_0),
        .S(SR));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s_axi_aresetn),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \bit_cnt[0]_i_1 
       (.I0(state[0]),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .O(bit_cnt[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \bit_cnt[1]_i_1 
       (.I0(\bit_cnt_reg_n_0_[1] ),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(state[0]),
        .O(\bit_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \bit_cnt[2]_i_1 
       (.I0(state[0]),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(\bit_cnt_reg_n_0_[1] ),
        .I3(\bit_cnt_reg_n_0_[2] ),
        .O(bit_cnt[2]));
  FDRE \bit_cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(bit_cnt[0]),
        .Q(\bit_cnt_reg_n_0_[0] ),
        .R(SR));
  FDRE \bit_cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(\bit_cnt[1]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[1] ),
        .R(SR));
  FDRE \bit_cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(bit_cnt[2]),
        .Q(\bit_cnt_reg_n_0_[2] ),
        .R(SR));
  LUT6 #(
    .INIT(64'hC000FFFDC000C000)) 
    done_s_i_1
       (.I0(\tick_cnt_reg[3] ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(state[2]),
        .I4(done_s_reg),
        .I5(done_s),
        .O(\slv_reg0_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h0000007E)) 
    \phase[1]_i_2 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(bit_done),
        .I4(running),
        .O(running2_out));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    \s_axi_rdata[0]_INST_0 
       (.I0(\tick_cnt_reg[3] ),
        .I1(axi_araddr[1]),
        .I2(Q[0]),
        .I3(axi_araddr[0]),
        .I4(\s_axi_rdata[0]_INST_0_i_1_n_0 ),
        .I5(axi_araddr[2]),
        .O(s_axi_rdata[0]));
  LUT5 #(
    .INIT(32'hBBBBBBB8)) 
    \s_axi_rdata[0]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[0] ),
        .I1(axi_araddr[1]),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .O(\s_axi_rdata[0]_INST_0_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[1]_INST_0 
       (.I0(\s_axi_rdata[1]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[1]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[1] ),
        .I1(done_s),
        .I2(axi_araddr[0]),
        .I3(Q[1]),
        .I4(axi_araddr[1]),
        .I5(s_axi_rdata_1_sn_1),
        .O(\s_axi_rdata[1]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[2]_INST_0 
       (.I0(\s_axi_rdata[2]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[2]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[2] ),
        .I1(ack_err),
        .I2(axi_araddr[0]),
        .I3(Q[2]),
        .I4(axi_araddr[1]),
        .I5(s_axi_rdata_2_sn_1),
        .O(\s_axi_rdata[2]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[3]_INST_0 
       (.I0(\s_axi_rdata[3]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[3]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[3] ),
        .I1(dbg[0]),
        .I2(axi_araddr[0]),
        .I3(Q[3]),
        .I4(axi_araddr[1]),
        .I5(ack_in),
        .O(\s_axi_rdata[3]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[4]_INST_0 
       (.I0(\s_axi_rdata[4]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[4]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[4] ),
        .I1(dbg[1]),
        .I2(axi_araddr[0]),
        .I3(Q[4]),
        .I4(axi_araddr[1]),
        .I5(p_0_in3_in),
        .O(\s_axi_rdata[4]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[5]_INST_0 
       (.I0(\s_axi_rdata[5]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[5]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[5] ),
        .I1(dbg[2]),
        .I2(axi_araddr[0]),
        .I3(Q[5]),
        .I4(axi_araddr[1]),
        .I5(done_s_reg),
        .O(\s_axi_rdata[5]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[6]_INST_0 
       (.I0(\s_axi_rdata[6]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[6]_INST_0_i_1 
       (.I0(\shreg_reg_n_0_[6] ),
        .I1(dbg[3]),
        .I2(axi_araddr[0]),
        .I3(Q[6]),
        .I4(axi_araddr[1]),
        .I5(s_axi_rdata_6_sn_1),
        .O(\s_axi_rdata[6]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[7]_INST_0 
       (.I0(\s_axi_rdata[7]_INST_0_i_1_n_0 ),
        .I1(axi_araddr[2]),
        .O(s_axi_rdata[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[7]_INST_0_i_1 
       (.I0(dout),
        .I1(\s_axi_rdata[7] ),
        .I2(axi_araddr[0]),
        .I3(Q[7]),
        .I4(axi_araddr[1]),
        .I5(\s_axi_rdata[7]_0 ),
        .O(\s_axi_rdata[7]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8F88)) 
    \shreg[0]_i_1 
       (.I0(state[2]),
        .I1(bit_rx),
        .I2(state[0]),
        .I3(Q[0]),
        .O(shreg[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[1]_i_1 
       (.I0(\shreg_reg_n_0_[0] ),
        .I1(state[0]),
        .I2(Q[1]),
        .O(shreg[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[2]_i_1 
       (.I0(\shreg_reg_n_0_[1] ),
        .I1(state[0]),
        .I2(Q[2]),
        .O(shreg[2]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[3]_i_1 
       (.I0(\shreg_reg_n_0_[2] ),
        .I1(state[0]),
        .I2(Q[3]),
        .O(shreg[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[4]_i_1 
       (.I0(\shreg_reg_n_0_[3] ),
        .I1(state[0]),
        .I2(Q[4]),
        .O(shreg[4]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[5]_i_1 
       (.I0(\shreg_reg_n_0_[4] ),
        .I1(state[0]),
        .I2(Q[5]),
        .O(shreg[5]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[6]_i_1 
       (.I0(\shreg_reg_n_0_[5] ),
        .I1(state[0]),
        .I2(Q[6]),
        .O(shreg[6]));
  LUT5 #(
    .INIT(32'h0CC0000A)) 
    \shreg[7]_i_1 
       (.I0(\tick_cnt_reg[3] ),
        .I1(bit_done),
        .I2(state[1]),
        .I3(state[2]),
        .I4(state[0]),
        .O(\shreg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \shreg[7]_i_2 
       (.I0(\shreg_reg_n_0_[6] ),
        .I1(state[0]),
        .I2(Q[7]),
        .O(shreg[7]));
  FDRE \shreg_reg[0] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[0]),
        .Q(\shreg_reg_n_0_[0] ),
        .R(SR));
  FDRE \shreg_reg[1] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[1]),
        .Q(\shreg_reg_n_0_[1] ),
        .R(SR));
  FDRE \shreg_reg[2] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[2]),
        .Q(\shreg_reg_n_0_[2] ),
        .R(SR));
  FDRE \shreg_reg[3] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[3]),
        .Q(\shreg_reg_n_0_[3] ),
        .R(SR));
  FDRE \shreg_reg[4] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[4]),
        .Q(\shreg_reg_n_0_[4] ),
        .R(SR));
  FDRE \shreg_reg[5] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[5]),
        .Q(\shreg_reg_n_0_[5] ),
        .R(SR));
  FDRE \shreg_reg[6] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[6]),
        .Q(\shreg_reg_n_0_[6] ),
        .R(SR));
  FDRE \shreg_reg[7] 
       (.C(s_axi_aclk),
        .CE(\shreg[7]_i_1_n_0 ),
        .D(shreg[7]),
        .Q(dout),
        .R(SR));
  LUT6 #(
    .INIT(64'h33A3333300A00000)) 
    \slv_reg0[0]_i_1 
       (.I0(s_axi_wdata),
        .I1(ack_q),
        .I2(s_axi_wstrb),
        .I3(\slv_reg0_reg[0]_0 ),
        .I4(\slv_reg0_reg[0]_1 ),
        .I5(\tick_cnt_reg[3] ),
        .O(s_axi_wdata_0_sn_1));
  LUT4 #(
    .INIT(16'h0002)) 
    \slv_reg0[0]_i_2 
       (.I0(\tick_cnt_reg[3] ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(state[2]),
        .O(ack_q));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h0100FFFF)) 
    \tick_cnt[3]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(\tick_cnt_reg[3] ),
        .I4(s_axi_aresetn),
        .O(\FSM_sequential_state_reg[2]_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    tx_q_i_1
       (.I0(bit_tx),
        .I1(running2_out),
        .I2(tx_q),
        .O(tx_q_reg));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFAFFCFFF)) 
    tx_q_i_2
       (.I0(ack_q_reg_n_0),
        .I1(dout),
        .I2(state[0]),
        .I3(state[1]),
        .I4(state[2]),
        .O(bit_tx));
endmodule

(* ORIG_REF_NAME = "i2cm" *) 
module platform_design_i2cm_ip_0_0_i2cm
   (p_0_in0,
    s_axi_rdata,
    s_axi_wdata_0_sp_1,
    \slv_reg0_reg[0] ,
    scl,
    sda,
    s_axi_aclk,
    \tick_cnt_reg[3]_0 ,
    s_axi_aresetn,
    s_axi_rdata_2_sp_1,
    s_axi_rdata_1_sp_1,
    Q,
    axi_araddr,
    s_axi_rdata_10_sp_1,
    s_axi_rdata_9_sp_1,
    s_axi_rdata_8_sp_1,
    s_axi_rdata_7_sp_1,
    s_axi_rdata_6_sp_1,
    done_s_reg,
    p_0_in3_in,
    ack_in,
    done_s,
    s_axi_wdata,
    s_axi_wstrb,
    \slv_reg0_reg[0]_0 ,
    \slv_reg0_reg[0]_1 );
  output p_0_in0;
  output [10:0]s_axi_rdata;
  output s_axi_wdata_0_sp_1;
  output \slv_reg0_reg[0] ;
  inout scl;
  inout sda;
  input s_axi_aclk;
  input \tick_cnt_reg[3]_0 ;
  input s_axi_aresetn;
  input s_axi_rdata_2_sp_1;
  input s_axi_rdata_1_sp_1;
  input [10:0]Q;
  input [2:0]axi_araddr;
  input s_axi_rdata_10_sp_1;
  input s_axi_rdata_9_sp_1;
  input s_axi_rdata_8_sp_1;
  input s_axi_rdata_7_sp_1;
  input s_axi_rdata_6_sp_1;
  input done_s_reg;
  input p_0_in3_in;
  input ack_in;
  input done_s;
  input [0:0]s_axi_wdata;
  input [0:0]s_axi_wstrb;
  input \slv_reg0_reg[0]_0 ;
  input \slv_reg0_reg[0]_1 ;

  wire [10:0]Q;
  wire T0;
  wire ack_in;
  wire [2:0]axi_araddr;
  wire bit_done;
  wire bit_rx;
  wire [3:0]dbg;
  wire [7:4]dbg__0;
  wire done_s;
  wire done_s_reg;
  wire [3:0]p_0_in;
  wire p_0_in0;
  wire p_0_in3_in;
  wire running;
  wire running2_out;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [10:0]s_axi_rdata;
  wire s_axi_rdata_10_sn_1;
  wire s_axi_rdata_1_sn_1;
  wire s_axi_rdata_2_sn_1;
  wire s_axi_rdata_6_sn_1;
  wire s_axi_rdata_7_sn_1;
  wire s_axi_rdata_8_sn_1;
  wire s_axi_rdata_9_sn_1;
  wire [0:0]s_axi_wdata;
  wire s_axi_wdata_0_sn_1;
  wire [0:0]s_axi_wstrb;
  wire scl;
  wire scl_m;
  wire scl_pad;
  wire sda;
  wire sda_m;
  wire sda_pad;
  wire \slv_reg0_reg[0] ;
  wire \slv_reg0_reg[0]_0 ;
  wire \slv_reg0_reg[0]_1 ;
  wire [2:0]state;
  wire tick;
  wire tick_cnt0;
  wire \tick_cnt_reg[3]_0 ;
  wire tx_q;
  wire u_bit_n_7;
  wire u_bit_n_8;
  wire u_byte_n_1;
  wire u_byte_n_15;

  assign s_axi_rdata_10_sn_1 = s_axi_rdata_10_sp_1;
  assign s_axi_rdata_1_sn_1 = s_axi_rdata_1_sp_1;
  assign s_axi_rdata_2_sn_1 = s_axi_rdata_2_sp_1;
  assign s_axi_rdata_6_sn_1 = s_axi_rdata_6_sp_1;
  assign s_axi_rdata_7_sn_1 = s_axi_rdata_7_sp_1;
  assign s_axi_rdata_8_sn_1 = s_axi_rdata_8_sp_1;
  assign s_axi_rdata_9_sn_1 = s_axi_rdata_9_sp_1;
  assign s_axi_wdata_0_sp_1 = s_axi_wdata_0_sn_1;
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \s_axi_rdata[10]_INST_0 
       (.I0(s_axi_rdata_10_sn_1),
        .I1(axi_araddr[1]),
        .I2(Q[10]),
        .I3(axi_araddr[0]),
        .I4(dbg__0[7]),
        .I5(axi_araddr[2]),
        .O(s_axi_rdata[10]));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \s_axi_rdata[8]_INST_0 
       (.I0(s_axi_rdata_8_sn_1),
        .I1(axi_araddr[1]),
        .I2(Q[8]),
        .I3(axi_araddr[0]),
        .I4(dbg__0[5]),
        .I5(axi_araddr[2]),
        .O(s_axi_rdata[8]));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \s_axi_rdata[9]_INST_0 
       (.I0(s_axi_rdata_9_sn_1),
        .I1(axi_araddr[1]),
        .I2(Q[9]),
        .I3(axi_araddr[0]),
        .I4(dbg__0[6]),
        .I5(axi_araddr[2]),
        .O(s_axi_rdata[9]));
  FDSE scl_in_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(scl_m),
        .Q(dbg[0]),
        .S(p_0_in0));
  FDSE scl_m_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(scl_pad),
        .Q(scl_m),
        .S(p_0_in0));
  FDSE sda_in_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sda_m),
        .Q(dbg[1]),
        .S(p_0_in0));
  FDSE sda_m_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sda_pad),
        .Q(sda_m),
        .S(p_0_in0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \tick_cnt[0]_i_1 
       (.I0(dbg__0[4]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \tick_cnt[1]_i_1 
       (.I0(dbg__0[4]),
        .I1(dbg__0[5]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \tick_cnt[2]_i_1 
       (.I0(dbg__0[6]),
        .I1(dbg__0[5]),
        .I2(dbg__0[4]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \tick_cnt[3]_i_3 
       (.I0(dbg__0[7]),
        .I1(dbg__0[4]),
        .I2(dbg__0[5]),
        .I3(dbg__0[6]),
        .O(p_0_in[3]));
  FDRE \tick_cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(tick_cnt0),
        .D(p_0_in[0]),
        .Q(dbg__0[4]),
        .R(u_byte_n_1));
  FDRE \tick_cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(tick_cnt0),
        .D(p_0_in[1]),
        .Q(dbg__0[5]),
        .R(u_byte_n_1));
  FDRE \tick_cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(tick_cnt0),
        .D(p_0_in[2]),
        .Q(dbg__0[6]),
        .R(u_byte_n_1));
  FDRE \tick_cnt_reg[3] 
       (.C(s_axi_aclk),
        .CE(tick_cnt0),
        .D(p_0_in[3]),
        .Q(dbg__0[7]),
        .R(u_byte_n_1));
  platform_design_i2cm_ip_0_0_i2c_bit_ctrl u_bit
       (.SR(p_0_in0),
        .T0(T0),
        .bit_done(bit_done),
        .bit_rx(bit_rx),
        .dbg(dbg[3:2]),
        .running(running),
        .running2_out(running2_out),
        .running_reg_0(u_bit_n_8),
        .rx_bit_reg_0(dbg[1:0]),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .sda_oe_reg_0(u_bit_n_7),
        .state(state),
        .tick(tick),
        .tx_q(tx_q),
        .tx_q_reg_0(u_byte_n_15));
  platform_design_i2cm_ip_0_0_i2c_byte_ctrl u_byte
       (.\FSM_sequential_state_reg[2]_0 (u_byte_n_1),
        .Q(Q[7:0]),
        .SR(p_0_in0),
        .ack_in(ack_in),
        .axi_araddr(axi_araddr),
        .bit_done(bit_done),
        .bit_rx(bit_rx),
        .dbg(dbg),
        .done_s(done_s),
        .done_s_reg(done_s_reg),
        .p_0_in3_in(p_0_in3_in),
        .running(running),
        .running2_out(running2_out),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_rdata(s_axi_rdata[7:0]),
        .\s_axi_rdata[7] (dbg__0[4]),
        .\s_axi_rdata[7]_0 (s_axi_rdata_7_sn_1),
        .s_axi_rdata_1_sp_1(s_axi_rdata_1_sn_1),
        .s_axi_rdata_2_sp_1(s_axi_rdata_2_sn_1),
        .s_axi_rdata_6_sp_1(s_axi_rdata_6_sn_1),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wdata_0_sp_1(s_axi_wdata_0_sn_1),
        .s_axi_wstrb(s_axi_wstrb),
        .\slv_reg0_reg[0] (\slv_reg0_reg[0] ),
        .\slv_reg0_reg[0]_0 (\slv_reg0_reg[0]_0 ),
        .\slv_reg0_reg[0]_1 (\slv_reg0_reg[0]_1 ),
        .state(state),
        .\tick_cnt_reg[3] (\tick_cnt_reg[3]_0 ),
        .tx_q(tx_q),
        .tx_q_reg(u_byte_n_15));
  platform_design_i2cm_ip_0_0_clk_div u_div
       (.E(tick_cnt0),
        .Q(dbg__0),
        .\cnt_reg[0]_0 (u_bit_n_8),
        .s_axi_aclk(s_axi_aclk),
        .tick(tick));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF #(
    .IOSTANDARD("DEFAULT")) 
    u_scl_buf
       (.I(1'b0),
        .IO(scl),
        .O(scl_pad),
        .T(T0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF #(
    .IOSTANDARD("DEFAULT")) 
    u_sda_buf
       (.I(1'b0),
        .IO(sda),
        .O(sda_pad),
        .T(u_bit_n_7));
endmodule

(* ORIG_REF_NAME = "i2cm_ip" *) 
module platform_design_i2cm_ip_0_0_i2cm_ip
   (axi_awready_reg,
    axi_arready_reg,
    axi_rvalid_reg,
    s_axi_rdata,
    irq,
    s_axi_bvalid,
    s_axi_wready,
    scl,
    sda,
    s_axi_aresetn,
    s_axi_awvalid,
    s_axi_awaddr,
    s_axi_wvalid,
    s_axi_aclk,
    s_axi_arvalid,
    s_axi_rready,
    s_axi_wdata,
    s_axi_araddr,
    s_axi_wstrb,
    s_axi_bready);
  output axi_awready_reg;
  output axi_arready_reg;
  output axi_rvalid_reg;
  output [31:0]s_axi_rdata;
  output irq;
  output s_axi_bvalid;
  output s_axi_wready;
  inout scl;
  inout sda;
  input s_axi_aresetn;
  input s_axi_awvalid;
  input [2:0]s_axi_awaddr;
  input s_axi_wvalid;
  input s_axi_aclk;
  input s_axi_arvalid;
  input s_axi_rready;
  input [31:0]s_axi_wdata;
  input [2:0]s_axi_araddr;
  input [3:0]s_axi_wstrb;
  input s_axi_bready;

  wire axi_arready_reg;
  wire axi_awready_reg;
  wire axi_rvalid_reg;
  wire irq;
  wire s_axi_aclk;
  wire [2:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arvalid;
  wire [2:0]s_axi_awaddr;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire scl;
  wire sda;

  platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI i2cm_ip_slave_lite_v1_0_S_AXI_inst
       (.axi_arready_reg_0(axi_arready_reg),
        .axi_awready_reg_0(axi_awready_reg),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .irq(irq),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid),
        .scl(scl),
        .sda(sda));
endmodule

(* ORIG_REF_NAME = "i2cm_ip_slave_lite_v1_0_S_AXI" *) 
module platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI
   (axi_awready_reg_0,
    axi_arready_reg_0,
    axi_rvalid_reg_0,
    s_axi_rdata,
    irq,
    s_axi_bvalid,
    s_axi_wready,
    scl,
    sda,
    s_axi_aresetn,
    s_axi_awvalid,
    s_axi_awaddr,
    s_axi_wvalid,
    s_axi_aclk,
    s_axi_arvalid,
    s_axi_rready,
    s_axi_wdata,
    s_axi_araddr,
    s_axi_wstrb,
    s_axi_bready);
  output axi_awready_reg_0;
  output axi_arready_reg_0;
  output axi_rvalid_reg_0;
  output [31:0]s_axi_rdata;
  output irq;
  output s_axi_bvalid;
  output s_axi_wready;
  inout scl;
  inout sda;
  input s_axi_aresetn;
  input s_axi_awvalid;
  input [2:0]s_axi_awaddr;
  input s_axi_wvalid;
  input s_axi_aclk;
  input s_axi_arvalid;
  input s_axi_rready;
  input [31:0]s_axi_wdata;
  input [2:0]s_axi_araddr;
  input [3:0]s_axi_wstrb;
  input s_axi_bready;

  wire \FSM_sequential_state_read[0]_i_1_n_0 ;
  wire \FSM_sequential_state_read[1]_i_1_n_0 ;
  wire \FSM_sequential_state_write[0]_i_1_n_0 ;
  wire \FSM_sequential_state_write[1]_i_1_n_0 ;
  wire ack_in;
  wire [4:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire \axi_araddr[4]_i_2_n_0 ;
  wire axi_arready_i_1_n_0;
  wire axi_arready_reg_0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire \axi_awaddr_reg_n_0_[2] ;
  wire \axi_awaddr_reg_n_0_[3] ;
  wire \axi_awaddr_reg_n_0_[4] ;
  wire axi_awready_i_2_n_0;
  wire axi_awready_reg_0;
  wire axi_bvalid_i_1_n_0;
  wire axi_bvalid_i_2_n_0;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready_i_1_n_0;
  wire done_s;
  wire irq;
  wire p_0_in0;
  wire p_0_in3_in;
  wire [31:1]p_2_in;
  wire s_axi_aclk;
  wire [2:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arvalid;
  wire [2:0]s_axi_awaddr;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire scl;
  wire sda;
  wire \slv_reg0[0]_i_3_n_0 ;
  wire \slv_reg0[15]_i_1_n_0 ;
  wire \slv_reg0[23]_i_1_n_0 ;
  wire \slv_reg0[31]_i_1_n_0 ;
  wire \slv_reg0[31]_i_3_n_0 ;
  wire \slv_reg0[5]_i_1_n_0 ;
  wire \slv_reg0[5]_i_2_n_0 ;
  wire \slv_reg0[7]_i_1_n_0 ;
  wire \slv_reg0_reg_n_0_[0] ;
  wire \slv_reg0_reg_n_0_[10] ;
  wire \slv_reg0_reg_n_0_[11] ;
  wire \slv_reg0_reg_n_0_[12] ;
  wire \slv_reg0_reg_n_0_[13] ;
  wire \slv_reg0_reg_n_0_[14] ;
  wire \slv_reg0_reg_n_0_[15] ;
  wire \slv_reg0_reg_n_0_[16] ;
  wire \slv_reg0_reg_n_0_[17] ;
  wire \slv_reg0_reg_n_0_[18] ;
  wire \slv_reg0_reg_n_0_[19] ;
  wire \slv_reg0_reg_n_0_[1] ;
  wire \slv_reg0_reg_n_0_[20] ;
  wire \slv_reg0_reg_n_0_[21] ;
  wire \slv_reg0_reg_n_0_[22] ;
  wire \slv_reg0_reg_n_0_[23] ;
  wire \slv_reg0_reg_n_0_[24] ;
  wire \slv_reg0_reg_n_0_[25] ;
  wire \slv_reg0_reg_n_0_[26] ;
  wire \slv_reg0_reg_n_0_[27] ;
  wire \slv_reg0_reg_n_0_[28] ;
  wire \slv_reg0_reg_n_0_[29] ;
  wire \slv_reg0_reg_n_0_[2] ;
  wire \slv_reg0_reg_n_0_[30] ;
  wire \slv_reg0_reg_n_0_[31] ;
  wire \slv_reg0_reg_n_0_[5] ;
  wire \slv_reg0_reg_n_0_[6] ;
  wire \slv_reg0_reg_n_0_[7] ;
  wire \slv_reg0_reg_n_0_[8] ;
  wire \slv_reg0_reg_n_0_[9] ;
  wire [31:0]slv_reg2;
  wire \slv_reg2[15]_i_1_n_0 ;
  wire \slv_reg2[23]_i_1_n_0 ;
  wire \slv_reg2[31]_i_1_n_0 ;
  wire \slv_reg2[31]_i_2_n_0 ;
  wire \slv_reg2[7]_i_1_n_0 ;
  wire [1:0]state_read;
  wire [1:0]state_write;
  wire u_i2cm_n_12;
  wire u_i2cm_n_13;

  LUT6 #(
    .INIT(64'hFFFF0FFF8888FFFF)) 
    \FSM_sequential_state_read[0]_i_1 
       (.I0(axi_rvalid_reg_0),
        .I1(s_axi_rready),
        .I2(axi_arready_reg_0),
        .I3(s_axi_arvalid),
        .I4(state_read[1]),
        .I5(state_read[0]),
        .O(\FSM_sequential_state_read[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF88880FFF0000)) 
    \FSM_sequential_state_read[1]_i_1 
       (.I0(s_axi_arvalid),
        .I1(axi_arready_reg_0),
        .I2(axi_rvalid_reg_0),
        .I3(s_axi_rready),
        .I4(state_read[1]),
        .I5(state_read[0]),
        .O(\FSM_sequential_state_read[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "Idle:00,Rdata:10,Raddr:01" *) 
  FDRE \FSM_sequential_state_read_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state_read[0]_i_1_n_0 ),
        .Q(state_read[0]),
        .R(p_0_in0));
  (* FSM_ENCODED_STATES = "Idle:00,Rdata:10,Raddr:01" *) 
  FDRE \FSM_sequential_state_read_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state_read[1]_i_1_n_0 ),
        .Q(state_read[1]),
        .R(p_0_in0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'hFFBFAAFF)) 
    \FSM_sequential_state_write[0]_i_1 
       (.I0(s_axi_wvalid),
        .I1(s_axi_awvalid),
        .I2(axi_awready_reg_0),
        .I3(state_write[1]),
        .I4(state_write[0]),
        .O(\FSM_sequential_state_write[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'hFF080F00)) 
    \FSM_sequential_state_write[1]_i_1 
       (.I0(s_axi_awvalid),
        .I1(axi_awready_reg_0),
        .I2(s_axi_wvalid),
        .I3(state_write[1]),
        .I4(state_write[0]),
        .O(\FSM_sequential_state_write[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "Idle:00,Wdata:10,Waddr:01" *) 
  FDRE \FSM_sequential_state_write_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state_write[0]_i_1_n_0 ),
        .Q(state_write[0]),
        .R(p_0_in0));
  (* FSM_ENCODED_STATES = "Idle:00,Wdata:10,Waddr:01" *) 
  FDRE \FSM_sequential_state_write_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state_write[1]_i_1_n_0 ),
        .Q(state_write[1]),
        .R(p_0_in0));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \axi_araddr[2]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(\axi_araddr[4]_i_2_n_0 ),
        .I2(state_read[0]),
        .I3(s_axi_aresetn),
        .I4(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \axi_araddr[3]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(\axi_araddr[4]_i_2_n_0 ),
        .I2(state_read[0]),
        .I3(s_axi_aresetn),
        .I4(axi_araddr[3]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \axi_araddr[4]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\axi_araddr[4]_i_2_n_0 ),
        .I2(state_read[0]),
        .I3(s_axi_aresetn),
        .I4(axi_araddr[4]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_araddr[4]_i_2 
       (.I0(s_axi_arvalid),
        .I1(axi_arready_reg_0),
        .I2(state_read[1]),
        .O(\axi_araddr[4]_i_2_n_0 ));
  FDRE \axi_araddr_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(axi_araddr[2]),
        .R(1'b0));
  FDRE \axi_araddr_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(1'b0));
  FDRE \axi_araddr_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(axi_araddr[4]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAAAA2222FAAAFFFF)) 
    axi_arready_i_1
       (.I0(axi_arready_reg_0),
        .I1(s_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .I3(s_axi_rready),
        .I4(state_read[1]),
        .I5(state_read[0]),
        .O(axi_arready_i_1_n_0));
  FDRE axi_arready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_arready_i_1_n_0),
        .Q(axi_arready_reg_0),
        .R(p_0_in0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(axi_awready_reg_0),
        .I2(s_axi_awvalid),
        .I3(state_write[1]),
        .I4(state_write[0]),
        .I5(\axi_awaddr_reg_n_0_[2] ),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(axi_awready_reg_0),
        .I2(s_axi_awvalid),
        .I3(state_write[1]),
        .I4(state_write[0]),
        .I5(\axi_awaddr_reg_n_0_[3] ),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(axi_awready_reg_0),
        .I2(s_axi_awvalid),
        .I3(state_write[1]),
        .I4(state_write[0]),
        .I5(\axi_awaddr_reg_n_0_[4] ),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(\axi_awaddr_reg_n_0_[2] ),
        .R(p_0_in0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(\axi_awaddr_reg_n_0_[3] ),
        .R(p_0_in0));
  FDRE \axi_awaddr_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(\axi_awaddr_reg_n_0_[4] ),
        .R(p_0_in0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'hAAA2FFAF)) 
    axi_awready_i_2
       (.I0(axi_awready_reg_0),
        .I1(s_axi_awvalid),
        .I2(state_write[1]),
        .I3(s_axi_wvalid),
        .I4(state_write[0]),
        .O(axi_awready_i_2_n_0));
  FDRE axi_awready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_awready_i_2_n_0),
        .Q(axi_awready_reg_0),
        .R(p_0_in0));
  LUT6 #(
    .INIT(64'hF0F0AAFA22F2F0F0)) 
    axi_bvalid_i_1
       (.I0(s_axi_wvalid),
        .I1(axi_bvalid_i_2_n_0),
        .I2(s_axi_bvalid),
        .I3(s_axi_bready),
        .I4(state_write[0]),
        .I5(state_write[1]),
        .O(axi_bvalid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h7)) 
    axi_bvalid_i_2
       (.I0(axi_awready_reg_0),
        .I1(s_axi_awvalid),
        .O(axi_bvalid_i_2_n_0));
  FDRE axi_bvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(p_0_in0));
  LUT6 #(
    .INIT(64'hF0FF0080FFFF0080)) 
    axi_rvalid_i_1
       (.I0(s_axi_arvalid),
        .I1(axi_arready_reg_0),
        .I2(state_read[0]),
        .I3(state_read[1]),
        .I4(axi_rvalid_reg_0),
        .I5(s_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(p_0_in0));
  LUT3 #(
    .INIT(8'hF1)) 
    axi_wready_i_1
       (.I0(state_write[0]),
        .I1(state_write[1]),
        .I2(s_axi_wready),
        .O(axi_wready_i_1_n_0));
  FDRE axi_wready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_wready_i_1_n_0),
        .Q(s_axi_wready),
        .R(p_0_in0));
  FDRE done_s_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(u_i2cm_n_13),
        .Q(done_s),
        .R(p_0_in0));
  LUT2 #(
    .INIT(4'h8)) 
    irq_INST_0
       (.I0(p_0_in3_in),
        .I1(done_s),
        .O(irq));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[11]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[11] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[11]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[11]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[12]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[12] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[12]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[12]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[13]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[13] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[13]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[13]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[14]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[14] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[14]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[14]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[15]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[15] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[15]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[15]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[16]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[16] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[16]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[16]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[17]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[17] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[17]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[17]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[18]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[18] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[18]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[18]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[19]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[19] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[19]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[19]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[20]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[20] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[20]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[20]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[21]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[21] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[21]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[21]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[22]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[22] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[22]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[22]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[23]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[23] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[23]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[23]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[24]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[24] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[24]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[24]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[25]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[25] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[25]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[25]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[26]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[26] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[26]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[26]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[27]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[27] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[27]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[27]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[28]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[28] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[28]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[28]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[29]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[29] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[29]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[29]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[30]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[30] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[30]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[30]));
  LUT5 #(
    .INIT(32'h000000E2)) 
    \s_axi_rdata[31]_INST_0 
       (.I0(\slv_reg0_reg_n_0_[31] ),
        .I1(axi_araddr[3]),
        .I2(slv_reg2[31]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[4]),
        .O(s_axi_rdata[31]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hE2FF)) 
    \slv_reg0[0]_i_3 
       (.I0(\axi_awaddr_reg_n_0_[4] ),
        .I1(s_axi_awvalid),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_wvalid),
        .O(\slv_reg0[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[10]_i_1 
       (.I0(s_axi_wdata[10]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[11]_i_1 
       (.I0(s_axi_wdata[11]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[12]_i_1 
       (.I0(s_axi_wdata[12]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[13]_i_1 
       (.I0(s_axi_wdata[13]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[14]_i_1 
       (.I0(s_axi_wdata[14]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[14]));
  LUT6 #(
    .INIT(64'h0008880800000000)) 
    \slv_reg0[15]_i_1 
       (.I0(\slv_reg0[31]_i_3_n_0 ),
        .I1(s_axi_wstrb[1]),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_wvalid),
        .O(\slv_reg0[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[15]_i_2 
       (.I0(s_axi_wdata[15]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[16]_i_1 
       (.I0(s_axi_wdata[16]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[17]_i_1 
       (.I0(s_axi_wdata[17]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[18]_i_1 
       (.I0(s_axi_wdata[18]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[19]_i_1 
       (.I0(s_axi_wdata[19]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[1]_i_1 
       (.I0(s_axi_wdata[1]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[20]_i_1 
       (.I0(s_axi_wdata[20]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[21]_i_1 
       (.I0(s_axi_wdata[21]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[22]_i_1 
       (.I0(s_axi_wdata[22]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[22]));
  LUT6 #(
    .INIT(64'h0008880800000000)) 
    \slv_reg0[23]_i_1 
       (.I0(\slv_reg0[31]_i_3_n_0 ),
        .I1(s_axi_wstrb[2]),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_wvalid),
        .O(\slv_reg0[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[23]_i_2 
       (.I0(s_axi_wdata[23]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[24]_i_1 
       (.I0(s_axi_wdata[24]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[25]_i_1 
       (.I0(s_axi_wdata[25]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[26]_i_1 
       (.I0(s_axi_wdata[26]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[27]_i_1 
       (.I0(s_axi_wdata[27]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[28]_i_1 
       (.I0(s_axi_wdata[28]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[29]_i_1 
       (.I0(s_axi_wdata[29]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[2]_i_1 
       (.I0(s_axi_wdata[2]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[30]_i_1 
       (.I0(s_axi_wdata[30]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[30]));
  LUT6 #(
    .INIT(64'h0008880800000000)) 
    \slv_reg0[31]_i_1 
       (.I0(\slv_reg0[31]_i_3_n_0 ),
        .I1(s_axi_wstrb[3]),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_wvalid),
        .O(\slv_reg0[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[31]_i_2 
       (.I0(s_axi_wdata[31]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h00053305)) 
    \slv_reg0[31]_i_3 
       (.I0(\axi_awaddr_reg_n_0_[2] ),
        .I1(s_axi_awaddr[0]),
        .I2(\axi_awaddr_reg_n_0_[3] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[1]),
        .O(\slv_reg0[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[3]_i_1 
       (.I0(s_axi_wdata[3]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[4]_i_1 
       (.I0(s_axi_wdata[4]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[4]));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \slv_reg0[5]_i_1 
       (.I0(s_axi_wstrb[0]),
        .I1(s_axi_wvalid),
        .I2(\slv_reg0[5]_i_2_n_0 ),
        .I3(\slv_reg0[31]_i_3_n_0 ),
        .I4(s_axi_wdata[5]),
        .I5(s_axi_aresetn),
        .O(\slv_reg0[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[5]_i_2 
       (.I0(s_axi_awaddr[2]),
        .I1(s_axi_awvalid),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .O(\slv_reg0[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[6]_i_1 
       (.I0(s_axi_wdata[6]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[6]));
  LUT6 #(
    .INIT(64'h02A2000000000000)) 
    \slv_reg0[7]_i_1 
       (.I0(\slv_reg0[31]_i_3_n_0 ),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_wvalid),
        .I5(s_axi_wstrb[0]),
        .O(\slv_reg0[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[7]_i_2 
       (.I0(s_axi_wdata[7]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[8]_i_1 
       (.I0(s_axi_wdata[8]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h02A2)) 
    \slv_reg0[9]_i_1 
       (.I0(s_axi_wdata[9]),
        .I1(\axi_awaddr_reg_n_0_[4] ),
        .I2(s_axi_awvalid),
        .I3(s_axi_awaddr[2]),
        .O(p_2_in[9]));
  FDRE \slv_reg0_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(u_i2cm_n_12),
        .Q(\slv_reg0_reg_n_0_[0] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[10] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[10]),
        .Q(\slv_reg0_reg_n_0_[10] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[11] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[11]),
        .Q(\slv_reg0_reg_n_0_[11] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[12] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[12]),
        .Q(\slv_reg0_reg_n_0_[12] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[13] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[13]),
        .Q(\slv_reg0_reg_n_0_[13] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[14] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[14]),
        .Q(\slv_reg0_reg_n_0_[14] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[15] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[15]),
        .Q(\slv_reg0_reg_n_0_[15] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[16] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[16]),
        .Q(\slv_reg0_reg_n_0_[16] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[17] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[17]),
        .Q(\slv_reg0_reg_n_0_[17] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[18] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[18]),
        .Q(\slv_reg0_reg_n_0_[18] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[19] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[19]),
        .Q(\slv_reg0_reg_n_0_[19] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[1] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_2_in[1]),
        .Q(\slv_reg0_reg_n_0_[1] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[20] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[20]),
        .Q(\slv_reg0_reg_n_0_[20] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[21] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[21]),
        .Q(\slv_reg0_reg_n_0_[21] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[22] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[22]),
        .Q(\slv_reg0_reg_n_0_[22] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[23] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_2_in[23]),
        .Q(\slv_reg0_reg_n_0_[23] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[24] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[24]),
        .Q(\slv_reg0_reg_n_0_[24] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[25] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[25]),
        .Q(\slv_reg0_reg_n_0_[25] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[26] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[26]),
        .Q(\slv_reg0_reg_n_0_[26] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[27] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[27]),
        .Q(\slv_reg0_reg_n_0_[27] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[28] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[28]),
        .Q(\slv_reg0_reg_n_0_[28] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[29] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[29]),
        .Q(\slv_reg0_reg_n_0_[29] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[2] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_2_in[2]),
        .Q(\slv_reg0_reg_n_0_[2] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[30] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[30]),
        .Q(\slv_reg0_reg_n_0_[30] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[31] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_2_in[31]),
        .Q(\slv_reg0_reg_n_0_[31] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[3] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_2_in[3]),
        .Q(ack_in),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[4] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_2_in[4]),
        .Q(p_0_in3_in),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[5] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg0[5]_i_1_n_0 ),
        .Q(\slv_reg0_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \slv_reg0_reg[6] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_2_in[6]),
        .Q(\slv_reg0_reg_n_0_[6] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[7] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_2_in[7]),
        .Q(\slv_reg0_reg_n_0_[7] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[8] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[8]),
        .Q(\slv_reg0_reg_n_0_[8] ),
        .R(p_0_in0));
  FDRE \slv_reg0_reg[9] 
       (.C(s_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_2_in[9]),
        .Q(\slv_reg0_reg_n_0_[9] ),
        .R(p_0_in0));
  LUT6 #(
    .INIT(64'h0008880800000000)) 
    \slv_reg2[15]_i_1 
       (.I0(\slv_reg2[31]_i_2_n_0 ),
        .I1(s_axi_wstrb[1]),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_wvalid),
        .O(\slv_reg2[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0008880800000000)) 
    \slv_reg2[23]_i_1 
       (.I0(\slv_reg2[31]_i_2_n_0 ),
        .I1(s_axi_wstrb[2]),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_wvalid),
        .O(\slv_reg2[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0008880800000000)) 
    \slv_reg2[31]_i_1 
       (.I0(\slv_reg2[31]_i_2_n_0 ),
        .I1(s_axi_wstrb[3]),
        .I2(\axi_awaddr_reg_n_0_[4] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_wvalid),
        .O(\slv_reg2[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h000ACC0A)) 
    \slv_reg2[31]_i_2 
       (.I0(\axi_awaddr_reg_n_0_[3] ),
        .I1(s_axi_awaddr[1]),
        .I2(\axi_awaddr_reg_n_0_[2] ),
        .I3(s_axi_awvalid),
        .I4(s_axi_awaddr[0]),
        .O(\slv_reg2[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1D00000000000000)) 
    \slv_reg2[7]_i_1 
       (.I0(\axi_awaddr_reg_n_0_[4] ),
        .I1(s_axi_awvalid),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[0]),
        .I5(\slv_reg2[31]_i_2_n_0 ),
        .O(\slv_reg2[7]_i_1_n_0 ));
  FDRE \slv_reg2_reg[0] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(slv_reg2[0]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[10] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(slv_reg2[10]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[11] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(slv_reg2[11]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[12] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(slv_reg2[12]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[13] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(slv_reg2[13]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[14] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(slv_reg2[14]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[15] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(slv_reg2[15]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[16] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(slv_reg2[16]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[17] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(slv_reg2[17]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[18] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(slv_reg2[18]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[19] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(slv_reg2[19]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[1] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(slv_reg2[1]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[20] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(slv_reg2[20]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[21] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(slv_reg2[21]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[22] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(slv_reg2[22]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[23] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(slv_reg2[23]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[24] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(slv_reg2[24]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[25] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(slv_reg2[25]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[26] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(slv_reg2[26]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[27] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(slv_reg2[27]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[28] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(slv_reg2[28]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[29] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(slv_reg2[29]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[2] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(slv_reg2[2]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[30] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(slv_reg2[30]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[31] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(slv_reg2[31]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[3] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(slv_reg2[3]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[4] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(slv_reg2[4]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[5] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(slv_reg2[5]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[6] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(slv_reg2[6]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[7] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(slv_reg2[7]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[8] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(slv_reg2[8]),
        .R(p_0_in0));
  FDRE \slv_reg2_reg[9] 
       (.C(s_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(slv_reg2[9]),
        .R(p_0_in0));
  platform_design_i2cm_ip_0_0_i2cm u_i2cm
       (.Q(slv_reg2[10:0]),
        .ack_in(ack_in),
        .axi_araddr(axi_araddr),
        .done_s(done_s),
        .done_s_reg(\slv_reg0_reg_n_0_[5] ),
        .p_0_in0(p_0_in0),
        .p_0_in3_in(p_0_in3_in),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_rdata(s_axi_rdata[10:0]),
        .s_axi_rdata_10_sp_1(\slv_reg0_reg_n_0_[10] ),
        .s_axi_rdata_1_sp_1(\slv_reg0_reg_n_0_[1] ),
        .s_axi_rdata_2_sp_1(\slv_reg0_reg_n_0_[2] ),
        .s_axi_rdata_6_sp_1(\slv_reg0_reg_n_0_[6] ),
        .s_axi_rdata_7_sp_1(\slv_reg0_reg_n_0_[7] ),
        .s_axi_rdata_8_sp_1(\slv_reg0_reg_n_0_[8] ),
        .s_axi_rdata_9_sp_1(\slv_reg0_reg_n_0_[9] ),
        .s_axi_wdata(s_axi_wdata[0]),
        .s_axi_wdata_0_sp_1(u_i2cm_n_12),
        .s_axi_wstrb(s_axi_wstrb[0]),
        .scl(scl),
        .sda(sda),
        .\slv_reg0_reg[0] (u_i2cm_n_13),
        .\slv_reg0_reg[0]_0 (\slv_reg0[0]_i_3_n_0 ),
        .\slv_reg0_reg[0]_1 (\slv_reg0[31]_i_3_n_0 ),
        .\tick_cnt_reg[3]_0 (\slv_reg0_reg_n_0_[0] ));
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
