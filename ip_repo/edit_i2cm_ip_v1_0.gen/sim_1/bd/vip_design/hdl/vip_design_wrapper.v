//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
//Date        : Mon Dec 28 18:09:58 2026
//Host        : LAPTOP-3O671DBN running 64-bit major release  (build 9200)
//Command     : generate_target vip_design_wrapper.bd
//Design      : vip_design_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module vip_design_wrapper
   (aclk_0,
    aresetn_0,
    irq_0,
    scl_0,
    sda_0);
  input aclk_0;
  input aresetn_0;
  output irq_0;
  inout scl_0;
  inout sda_0;

  wire aclk_0;
  wire aresetn_0;
  wire irq_0;
  wire scl_0;
  wire sda_0;

  vip_design vip_design_i
       (.aclk_0(aclk_0),
        .aresetn_0(aresetn_0),
        .irq_0(irq_0),
        .scl_0(scl_0),
        .sda_0(sda_0));
endmodule
