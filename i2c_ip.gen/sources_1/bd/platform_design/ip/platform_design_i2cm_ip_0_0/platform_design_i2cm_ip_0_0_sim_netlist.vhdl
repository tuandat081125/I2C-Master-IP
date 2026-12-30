-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue Dec 29 23:28:42 2026
-- Host        : LAPTOP-3O671DBN running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               f:/KMA/TKHTN/i2c_ip/i2c_ip.gen/sources_1/bd/platform_design/ip/platform_design_i2cm_ip_0_0/platform_design_i2cm_ip_0_0_sim_netlist.vhdl
-- Design      : platform_design_i2cm_ip_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0_clk_div is
  port (
    tick : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_aclk : in STD_LOGIC;
    \cnt_reg[0]_0\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of platform_design_i2cm_ip_0_0_clk_div : entity is "clk_div";
end platform_design_i2cm_ip_0_0_clk_div;

architecture STRUCTURE of platform_design_i2cm_ip_0_0_clk_div is
  signal \cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \cnt[7]_i_4_n_0\ : STD_LOGIC;
  signal \cnt[7]_i_5_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \^tick\ : STD_LOGIC;
  signal tick_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[0]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \cnt[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \cnt[2]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \cnt[3]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \cnt[4]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \cnt[6]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \cnt[7]_i_4\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \cnt[7]_i_5\ : label is "soft_lutpair13";
begin
  tick <= \^tick\;
\cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => \cnt[0]_i_1_n_0\
    );
\cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      O => \cnt[1]_i_1_n_0\
    );
\cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => cnt_reg(1),
      I2 => cnt_reg(0),
      O => \cnt[2]_i_1_n_0\
    );
\cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => cnt_reg(3),
      I1 => cnt_reg(0),
      I2 => cnt_reg(1),
      I3 => cnt_reg(2),
      O => \cnt[3]_i_1_n_0\
    );
\cnt[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => cnt_reg(4),
      I1 => cnt_reg(2),
      I2 => cnt_reg(1),
      I3 => cnt_reg(0),
      I4 => cnt_reg(3),
      O => \cnt[4]_i_1_n_0\
    );
\cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => cnt_reg(5),
      I1 => cnt_reg(3),
      I2 => cnt_reg(0),
      I3 => cnt_reg(1),
      I4 => cnt_reg(2),
      I5 => cnt_reg(4),
      O => \cnt[5]_i_1_n_0\
    );
\cnt[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => cnt_reg(6),
      I1 => \cnt[7]_i_5_n_0\,
      I2 => cnt_reg(5),
      O => \cnt[6]_i_1_n_0\
    );
\cnt[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAABAAA"
    )
        port map (
      I0 => \cnt_reg[0]_0\,
      I1 => \cnt[7]_i_4_n_0\,
      I2 => cnt_reg(7),
      I3 => cnt_reg(3),
      I4 => cnt_reg(2),
      I5 => cnt_reg(1),
      O => \cnt[7]_i_1_n_0\
    );
\cnt[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => cnt_reg(7),
      I1 => cnt_reg(5),
      I2 => cnt_reg(6),
      I3 => \cnt[7]_i_5_n_0\,
      O => \cnt[7]_i_2_n_0\
    );
\cnt[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => cnt_reg(6),
      I1 => cnt_reg(5),
      I2 => cnt_reg(4),
      I3 => cnt_reg(0),
      O => \cnt[7]_i_4_n_0\
    );
\cnt[7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => cnt_reg(4),
      I1 => cnt_reg(2),
      I2 => cnt_reg(1),
      I3 => cnt_reg(0),
      I4 => cnt_reg(3),
      O => \cnt[7]_i_5_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[0]_i_1_n_0\,
      Q => cnt_reg(0),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[1]_i_1_n_0\,
      Q => cnt_reg(1),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[2]_i_1_n_0\,
      Q => cnt_reg(2),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[3]_i_1_n_0\,
      Q => cnt_reg(3),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[4]_i_1_n_0\,
      Q => cnt_reg(4),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[5]_i_1_n_0\,
      Q => cnt_reg(5),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[6]_i_1_n_0\,
      Q => cnt_reg(6),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cnt[7]_i_2_n_0\,
      Q => cnt_reg(7),
      R => \cnt[7]_i_1_n_0\
    );
\tick_cnt[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAAAAAA"
    )
        port map (
      I0 => \^tick\,
      I1 => Q(2),
      I2 => Q(1),
      I3 => Q(0),
      I4 => Q(3),
      O => E(0)
    );
tick_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000040"
    )
        port map (
      I0 => \cnt[7]_i_4_n_0\,
      I1 => cnt_reg(7),
      I2 => cnt_reg(3),
      I3 => cnt_reg(2),
      I4 => cnt_reg(1),
      I5 => \cnt_reg[0]_0\,
      O => tick_i_1_n_0
    );
tick_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => tick_i_1_n_0,
      Q => \^tick\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0_i2c_bit_ctrl is
  port (
    running : out STD_LOGIC;
    bit_done : out STD_LOGIC;
    bit_rx : out STD_LOGIC;
    dbg : out STD_LOGIC_VECTOR ( 1 downto 0 );
    tx_q : out STD_LOGIC;
    T0 : out STD_LOGIC;
    sda_oe_reg_0 : out STD_LOGIC;
    running_reg_0 : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_aclk : in STD_LOGIC;
    tx_q_reg_0 : in STD_LOGIC;
    tick : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    rx_bit_reg_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    running2_out : in STD_LOGIC;
    state : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of platform_design_i2cm_ip_0_0_i2c_bit_ctrl : entity is "i2c_bit_ctrl";
end platform_design_i2cm_ip_0_0_i2c_bit_ctrl;

architecture STRUCTURE of platform_design_i2cm_ip_0_0_i2c_bit_ctrl is
  signal \^bit_done\ : STD_LOGIC;
  signal \^bit_rx\ : STD_LOGIC;
  signal \cmd_q[0]_i_1_n_0\ : STD_LOGIC;
  signal \cmd_q[1]_i_1_n_0\ : STD_LOGIC;
  signal \cmd_q_reg_n_0_[0]\ : STD_LOGIC;
  signal \cmd_q_reg_n_0_[1]\ : STD_LOGIC;
  signal \^dbg\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal done_i_1_n_0 : STD_LOGIC;
  signal phase : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \phase[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase[1]_i_1_n_0\ : STD_LOGIC;
  signal \^running\ : STD_LOGIC;
  signal running_i_1_n_0 : STD_LOGIC;
  signal rx_bit_i_1_n_0 : STD_LOGIC;
  signal rx_bit_i_2_n_0 : STD_LOGIC;
  signal scl_oe_i_1_n_0 : STD_LOGIC;
  signal sda_oe_i_1_n_0 : STD_LOGIC;
  signal \^tx_q\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[7]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of u_scl_buf_i_1 : label is "soft_lutpair0";
begin
  bit_done <= \^bit_done\;
  bit_rx <= \^bit_rx\;
  dbg(1 downto 0) <= \^dbg\(1 downto 0);
  running <= \^running\;
  tx_q <= \^tx_q\;
\cmd_q[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFA700000026"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => state(0),
      I3 => \^bit_done\,
      I4 => \^running\,
      I5 => \cmd_q_reg_n_0_[0]\,
      O => \cmd_q[0]_i_1_n_0\
    );
\cmd_q[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEB0000006A"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => state(0),
      I3 => \^bit_done\,
      I4 => \^running\,
      I5 => \cmd_q_reg_n_0_[1]\,
      O => \cmd_q[1]_i_1_n_0\
    );
\cmd_q_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cmd_q[0]_i_1_n_0\,
      Q => \cmd_q_reg_n_0_[0]\,
      S => SR(0)
    );
\cmd_q_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \cmd_q[1]_i_1_n_0\,
      Q => \cmd_q_reg_n_0_[1]\,
      R => SR(0)
    );
\cnt[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"777F"
    )
        port map (
      I0 => \^running\,
      I1 => s_axi_aresetn,
      I2 => rx_bit_reg_0(0),
      I3 => \^dbg\(0),
      O => running_reg_0
    );
done_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => tick,
      I2 => \^running\,
      I3 => phase(0),
      I4 => phase(1),
      O => done_i_1_n_0
    );
done_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => done_i_1_n_0,
      Q => \^bit_done\,
      R => '0'
    );
\phase[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000DAAA0000"
    )
        port map (
      I0 => phase(0),
      I1 => phase(1),
      I2 => \^running\,
      I3 => tick,
      I4 => s_axi_aresetn,
      I5 => running2_out,
      O => \phase[0]_i_1_n_0\
    );
\phase[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF800000"
    )
        port map (
      I0 => tick,
      I1 => \^running\,
      I2 => phase(0),
      I3 => phase(1),
      I4 => s_axi_aresetn,
      I5 => running2_out,
      O => \phase[1]_i_1_n_0\
    );
\phase_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \phase[0]_i_1_n_0\,
      Q => phase(0),
      R => '0'
    );
\phase_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \phase[1]_i_1_n_0\,
      Q => phase(1),
      R => '0'
    );
running_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAFAFAFA"
    )
        port map (
      I0 => running2_out,
      I1 => tick,
      I2 => \^running\,
      I3 => phase(0),
      I4 => phase(1),
      O => running_i_1_n_0
    );
running_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => running_i_1_n_0,
      Q => \^running\,
      R => SR(0)
    );
rx_bit_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_bit_reg_0(1),
      I1 => rx_bit_i_2_n_0,
      I2 => \^bit_rx\,
      O => rx_bit_i_1_n_0
    );
rx_bit_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => \cmd_q_reg_n_0_[1]\,
      I1 => \cmd_q_reg_n_0_[0]\,
      I2 => phase(0),
      I3 => phase(1),
      I4 => \^running\,
      I5 => tick,
      O => rx_bit_i_2_n_0
    );
rx_bit_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => rx_bit_i_1_n_0,
      Q => \^bit_rx\,
      S => SR(0)
    );
scl_oe_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DF5555FF8A0000A8"
    )
        port map (
      I0 => \^running\,
      I1 => \cmd_q_reg_n_0_[1]\,
      I2 => \cmd_q_reg_n_0_[0]\,
      I3 => phase(0),
      I4 => phase(1),
      I5 => \^dbg\(0),
      O => scl_oe_i_1_n_0
    );
scl_oe_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => scl_oe_i_1_n_0,
      Q => \^dbg\(0),
      R => SR(0)
    );
sda_oe_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"121EFFFF121E0000"
    )
        port map (
      I0 => phase(1),
      I1 => \cmd_q_reg_n_0_[1]\,
      I2 => \cmd_q_reg_n_0_[0]\,
      I3 => \^tx_q\,
      I4 => \^running\,
      I5 => \^dbg\(1),
      O => sda_oe_i_1_n_0
    );
sda_oe_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => sda_oe_i_1_n_0,
      Q => \^dbg\(1),
      R => SR(0)
    );
tx_q_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => tx_q_reg_0,
      Q => \^tx_q\,
      S => SR(0)
    );
u_scl_buf_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^dbg\(0),
      O => T0
    );
u_sda_buf_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^dbg\(1),
      O => sda_oe_reg_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0_i2c_byte_ctrl is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_sequential_state_reg[2]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    state : out STD_LOGIC_VECTOR ( 2 downto 0 );
    running2_out : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_wdata_0_sp_1 : out STD_LOGIC;
    tx_q_reg : out STD_LOGIC;
    \slv_reg0_reg[0]\ : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    \tick_cnt_reg[3]\ : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    bit_done : in STD_LOGIC;
    running : in STD_LOGIC;
    s_axi_rdata_2_sp_1 : in STD_LOGIC;
    s_axi_rdata_1_sp_1 : in STD_LOGIC;
    bit_rx : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \s_axi_rdata[7]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \s_axi_rdata[7]_0\ : in STD_LOGIC;
    dbg : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_rdata_6_sp_1 : in STD_LOGIC;
    done_s_reg : in STD_LOGIC;
    p_0_in3_in : in STD_LOGIC;
    ack_in : in STD_LOGIC;
    done_s : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    \slv_reg0_reg[0]_0\ : in STD_LOGIC;
    \slv_reg0_reg[0]_1\ : in STD_LOGIC;
    tx_q : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of platform_design_i2cm_ip_0_0_i2c_byte_ctrl : entity is "i2c_byte_ctrl";
end platform_design_i2cm_ip_0_0_i2c_byte_ctrl;

architecture STRUCTURE of platform_design_i2cm_ip_0_0_i2c_byte_ctrl is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_5_n_0\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ack_err : STD_LOGIC;
  signal ack_err_i_1_n_0 : STD_LOGIC;
  signal ack_err_i_2_n_0 : STD_LOGIC;
  signal ack_q : STD_LOGIC;
  signal ack_q_i_1_n_0 : STD_LOGIC;
  signal ack_q_reg_n_0 : STD_LOGIC;
  signal bit_cnt : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bit_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal bit_tx : STD_LOGIC;
  signal dout : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \^running2_out\ : STD_LOGIC;
  signal \s_axi_rdata[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal s_axi_rdata_1_sn_1 : STD_LOGIC;
  signal s_axi_rdata_2_sn_1 : STD_LOGIC;
  signal s_axi_rdata_6_sn_1 : STD_LOGIC;
  signal s_axi_wdata_0_sn_1 : STD_LOGIC;
  signal shreg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \shreg[7]_i_1_n_0\ : STD_LOGIC;
  signal \shreg_reg_n_0_[0]\ : STD_LOGIC;
  signal \shreg_reg_n_0_[1]\ : STD_LOGIC;
  signal \shreg_reg_n_0_[2]\ : STD_LOGIC;
  signal \shreg_reg_n_0_[3]\ : STD_LOGIC;
  signal \shreg_reg_n_0_[4]\ : STD_LOGIC;
  signal \shreg_reg_n_0_[5]\ : STD_LOGIC;
  signal \shreg_reg_n_0_[6]\ : STD_LOGIC;
  signal \^state\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_5\ : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "IDLE:000,TX_ACK:110,RX_ACK:100,RD_BIT:101,WR_BIT:011,STOP_ST:010,START_ST:001,DONE:111";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "IDLE:000,TX_ACK:110,RX_ACK:100,RD_BIT:101,WR_BIT:011,STOP_ST:010,START_ST:001,DONE:111";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[2]\ : label is "IDLE:000,TX_ACK:110,RX_ACK:100,RD_BIT:101,WR_BIT:011,STOP_ST:010,START_ST:001,DONE:111";
  attribute SOFT_HLUTNM of ack_err_i_2 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \bit_cnt[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \bit_cnt[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \phase[1]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \s_axi_rdata[2]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \s_axi_rdata[3]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \s_axi_rdata[4]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \s_axi_rdata[5]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \s_axi_rdata[6]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \s_axi_rdata[7]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \shreg[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \shreg[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \shreg[3]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \shreg[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \shreg[5]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \shreg[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \shreg[7]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tick_cnt[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of tx_q_i_2 : label is "soft_lutpair4";
begin
  SR(0) <= \^sr\(0);
  running2_out <= \^running2_out\;
  s_axi_rdata_1_sn_1 <= s_axi_rdata_1_sp_1;
  s_axi_rdata_2_sn_1 <= s_axi_rdata_2_sp_1;
  s_axi_rdata_6_sn_1 <= s_axi_rdata_6_sp_1;
  s_axi_wdata_0_sp_1 <= s_axi_wdata_0_sn_1;
  state(2 downto 0) <= \^state\(2 downto 0);
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAABFFFAAAA8000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => bit_done,
      I2 => \FSM_sequential_state[2]_i_3_n_0\,
      I3 => \FSM_sequential_state[2]_i_4_n_0\,
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => \^state\(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1F1F1E1F"
    )
        port map (
      I0 => \^state\(2),
      I1 => \^state\(1),
      I2 => \^state\(0),
      I3 => s_axi_rdata_1_sn_1,
      I4 => s_axi_rdata_2_sn_1,
      O => \state__0\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAABFFFAAAA8000"
    )
        port map (
      I0 => \state__0\(1),
      I1 => bit_done,
      I2 => \FSM_sequential_state[2]_i_3_n_0\,
      I3 => \FSM_sequential_state[2]_i_4_n_0\,
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => \^state\(1),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFFFF6"
    )
        port map (
      I0 => s_axi_rdata_2_sn_1,
      I1 => s_axi_rdata_1_sn_1,
      I2 => \^state\(2),
      I3 => \^state\(1),
      I4 => \^state\(0),
      O => \state__0\(1)
    );
\FSM_sequential_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAABFFFAAAA8000"
    )
        port map (
      I0 => \state__0\(2),
      I1 => bit_done,
      I2 => \FSM_sequential_state[2]_i_3_n_0\,
      I3 => \FSM_sequential_state[2]_i_4_n_0\,
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => \^state\(2),
      O => \FSM_sequential_state[2]_i_1_n_0\
    );
\FSM_sequential_state[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7777FEEE"
    )
        port map (
      I0 => \^state\(1),
      I1 => \^state\(0),
      I2 => s_axi_rdata_2_sn_1,
      I3 => s_axi_rdata_1_sn_1,
      I4 => \^state\(2),
      O => \state__0\(2)
    );
\FSM_sequential_state[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \^state\(2),
      I1 => \^state\(1),
      I2 => \^state\(0),
      O => \FSM_sequential_state[2]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80FF80FF80FFFFFF"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[2]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      I3 => \^state\(0),
      I4 => \^state\(2),
      I5 => \^state\(1),
      O => \FSM_sequential_state[2]_i_4_n_0\
    );
\FSM_sequential_state[2]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8180"
    )
        port map (
      I0 => \^state\(2),
      I1 => \^state\(1),
      I2 => \^state\(0),
      I3 => \tick_cnt_reg[3]\,
      O => \FSM_sequential_state[2]_i_5_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \^state\(0),
      R => \^sr\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => \^state\(1),
      R => \^sr\(0)
    );
\FSM_sequential_state_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state[2]_i_1_n_0\,
      Q => \^state\(2),
      R => \^sr\(0)
    );
ack_err_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFA3F30000A000"
    )
        port map (
      I0 => bit_rx,
      I1 => \tick_cnt_reg[3]\,
      I2 => \^state\(2),
      I3 => bit_done,
      I4 => ack_err_i_2_n_0,
      I5 => ack_err,
      O => ack_err_i_1_n_0
    );
ack_err_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^state\(0),
      I1 => \^state\(1),
      O => ack_err_i_2_n_0
    );
ack_err_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => ack_err_i_1_n_0,
      Q => ack_err,
      R => \^sr\(0)
    );
ack_q_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFB00000008"
    )
        port map (
      I0 => ack_in,
      I1 => \tick_cnt_reg[3]\,
      I2 => \^state\(0),
      I3 => \^state\(1),
      I4 => \^state\(2),
      I5 => ack_q_reg_n_0,
      O => ack_q_i_1_n_0
    );
ack_q_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => ack_q_i_1_n_0,
      Q => ack_q_reg_n_0,
      S => \^sr\(0)
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_aresetn,
      O => \^sr\(0)
    );
\bit_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^state\(0),
      I1 => \bit_cnt_reg_n_0_[0]\,
      O => bit_cnt(0)
    );
\bit_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[1]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \^state\(0),
      O => \bit_cnt[1]_i_1_n_0\
    );
\bit_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => \^state\(0),
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      I3 => \bit_cnt_reg_n_0_[2]\,
      O => bit_cnt(2)
    );
\bit_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => bit_cnt(0),
      Q => \bit_cnt_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\bit_cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => \bit_cnt[1]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\bit_cnt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => bit_cnt(2),
      Q => \bit_cnt_reg_n_0_[2]\,
      R => \^sr\(0)
    );
done_s_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C000FFFDC000C000"
    )
        port map (
      I0 => \tick_cnt_reg[3]\,
      I1 => \^state\(0),
      I2 => \^state\(1),
      I3 => \^state\(2),
      I4 => done_s_reg,
      I5 => done_s,
      O => \slv_reg0_reg[0]\
    );
\phase[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000007E"
    )
        port map (
      I0 => \^state\(2),
      I1 => \^state\(1),
      I2 => \^state\(0),
      I3 => bit_done,
      I4 => running,
      O => \^running2_out\
    );
\s_axi_rdata[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFE200E2"
    )
        port map (
      I0 => \tick_cnt_reg[3]\,
      I1 => axi_araddr(1),
      I2 => Q(0),
      I3 => axi_araddr(0),
      I4 => \s_axi_rdata[0]_INST_0_i_1_n_0\,
      I5 => axi_araddr(2),
      O => s_axi_rdata(0)
    );
\s_axi_rdata[0]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BBBBBBB8"
    )
        port map (
      I0 => \shreg_reg_n_0_[0]\,
      I1 => axi_araddr(1),
      I2 => \^state\(2),
      I3 => \^state\(1),
      I4 => \^state\(0),
      O => \s_axi_rdata[0]_INST_0_i_1_n_0\
    );
\s_axi_rdata[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[1]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(1)
    );
\s_axi_rdata[1]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shreg_reg_n_0_[1]\,
      I1 => done_s,
      I2 => axi_araddr(0),
      I3 => Q(1),
      I4 => axi_araddr(1),
      I5 => s_axi_rdata_1_sn_1,
      O => \s_axi_rdata[1]_INST_0_i_1_n_0\
    );
\s_axi_rdata[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[2]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(2)
    );
\s_axi_rdata[2]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shreg_reg_n_0_[2]\,
      I1 => ack_err,
      I2 => axi_araddr(0),
      I3 => Q(2),
      I4 => axi_araddr(1),
      I5 => s_axi_rdata_2_sn_1,
      O => \s_axi_rdata[2]_INST_0_i_1_n_0\
    );
\s_axi_rdata[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[3]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(3)
    );
\s_axi_rdata[3]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shreg_reg_n_0_[3]\,
      I1 => dbg(0),
      I2 => axi_araddr(0),
      I3 => Q(3),
      I4 => axi_araddr(1),
      I5 => ack_in,
      O => \s_axi_rdata[3]_INST_0_i_1_n_0\
    );
\s_axi_rdata[4]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[4]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(4)
    );
\s_axi_rdata[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shreg_reg_n_0_[4]\,
      I1 => dbg(1),
      I2 => axi_araddr(0),
      I3 => Q(4),
      I4 => axi_araddr(1),
      I5 => p_0_in3_in,
      O => \s_axi_rdata[4]_INST_0_i_1_n_0\
    );
\s_axi_rdata[5]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[5]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(5)
    );
\s_axi_rdata[5]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shreg_reg_n_0_[5]\,
      I1 => dbg(2),
      I2 => axi_araddr(0),
      I3 => Q(5),
      I4 => axi_araddr(1),
      I5 => done_s_reg,
      O => \s_axi_rdata[5]_INST_0_i_1_n_0\
    );
\s_axi_rdata[6]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[6]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(6)
    );
\s_axi_rdata[6]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shreg_reg_n_0_[6]\,
      I1 => dbg(3),
      I2 => axi_araddr(0),
      I3 => Q(6),
      I4 => axi_araddr(1),
      I5 => s_axi_rdata_6_sn_1,
      O => \s_axi_rdata[6]_INST_0_i_1_n_0\
    );
\s_axi_rdata[7]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \s_axi_rdata[7]_INST_0_i_1_n_0\,
      I1 => axi_araddr(2),
      O => s_axi_rdata(7)
    );
\s_axi_rdata[7]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => dout(7),
      I1 => \s_axi_rdata[7]\(0),
      I2 => axi_araddr(0),
      I3 => Q(7),
      I4 => axi_araddr(1),
      I5 => \s_axi_rdata[7]_0\,
      O => \s_axi_rdata[7]_INST_0_i_1_n_0\
    );
\shreg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => \^state\(2),
      I1 => bit_rx,
      I2 => \^state\(0),
      I3 => Q(0),
      O => shreg(0)
    );
\shreg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[0]\,
      I1 => \^state\(0),
      I2 => Q(1),
      O => shreg(1)
    );
\shreg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[1]\,
      I1 => \^state\(0),
      I2 => Q(2),
      O => shreg(2)
    );
\shreg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[2]\,
      I1 => \^state\(0),
      I2 => Q(3),
      O => shreg(3)
    );
\shreg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[3]\,
      I1 => \^state\(0),
      I2 => Q(4),
      O => shreg(4)
    );
\shreg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[4]\,
      I1 => \^state\(0),
      I2 => Q(5),
      O => shreg(5)
    );
\shreg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[5]\,
      I1 => \^state\(0),
      I2 => Q(6),
      O => shreg(6)
    );
\shreg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0CC0000A"
    )
        port map (
      I0 => \tick_cnt_reg[3]\,
      I1 => bit_done,
      I2 => \^state\(1),
      I3 => \^state\(2),
      I4 => \^state\(0),
      O => \shreg[7]_i_1_n_0\
    );
\shreg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \shreg_reg_n_0_[6]\,
      I1 => \^state\(0),
      I2 => Q(7),
      O => shreg(7)
    );
\shreg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(0),
      Q => \shreg_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\shreg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(1),
      Q => \shreg_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\shreg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(2),
      Q => \shreg_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\shreg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(3),
      Q => \shreg_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\shreg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(4),
      Q => \shreg_reg_n_0_[4]\,
      R => \^sr\(0)
    );
\shreg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(5),
      Q => \shreg_reg_n_0_[5]\,
      R => \^sr\(0)
    );
\shreg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(6),
      Q => \shreg_reg_n_0_[6]\,
      R => \^sr\(0)
    );
\shreg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \shreg[7]_i_1_n_0\,
      D => shreg(7),
      Q => dout(7),
      R => \^sr\(0)
    );
\slv_reg0[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33A3333300A00000"
    )
        port map (
      I0 => s_axi_wdata(0),
      I1 => ack_q,
      I2 => s_axi_wstrb(0),
      I3 => \slv_reg0_reg[0]_0\,
      I4 => \slv_reg0_reg[0]_1\,
      I5 => \tick_cnt_reg[3]\,
      O => s_axi_wdata_0_sn_1
    );
\slv_reg0[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => \tick_cnt_reg[3]\,
      I1 => \^state\(0),
      I2 => \^state\(1),
      I3 => \^state\(2),
      O => ack_q
    );
\tick_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0100FFFF"
    )
        port map (
      I0 => \^state\(2),
      I1 => \^state\(1),
      I2 => \^state\(0),
      I3 => \tick_cnt_reg[3]\,
      I4 => s_axi_aresetn,
      O => \FSM_sequential_state_reg[2]_0\(0)
    );
tx_q_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => bit_tx,
      I1 => \^running2_out\,
      I2 => tx_q,
      O => tx_q_reg
    );
tx_q_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FAFFCFFF"
    )
        port map (
      I0 => ack_q_reg_n_0,
      I1 => dout(7),
      I2 => \^state\(0),
      I3 => \^state\(1),
      I4 => \^state\(2),
      O => bit_tx
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0_i2cm is
  port (
    p_0_in0 : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 10 downto 0 );
    s_axi_wdata_0_sp_1 : out STD_LOGIC;
    \slv_reg0_reg[0]\ : out STD_LOGIC;
    scl : inout STD_LOGIC;
    sda : inout STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    \tick_cnt_reg[3]_0\ : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_rdata_2_sp_1 : in STD_LOGIC;
    s_axi_rdata_1_sp_1 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 10 downto 0 );
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_rdata_10_sp_1 : in STD_LOGIC;
    s_axi_rdata_9_sp_1 : in STD_LOGIC;
    s_axi_rdata_8_sp_1 : in STD_LOGIC;
    s_axi_rdata_7_sp_1 : in STD_LOGIC;
    s_axi_rdata_6_sp_1 : in STD_LOGIC;
    done_s_reg : in STD_LOGIC;
    p_0_in3_in : in STD_LOGIC;
    ack_in : in STD_LOGIC;
    done_s : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    \slv_reg0_reg[0]_0\ : in STD_LOGIC;
    \slv_reg0_reg[0]_1\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of platform_design_i2cm_ip_0_0_i2cm : entity is "i2cm";
end platform_design_i2cm_ip_0_0_i2cm;

architecture STRUCTURE of platform_design_i2cm_ip_0_0_i2cm is
  signal T0 : STD_LOGIC;
  signal bit_done : STD_LOGIC;
  signal bit_rx : STD_LOGIC;
  signal dbg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \dbg__0\ : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^p_0_in0\ : STD_LOGIC;
  signal running : STD_LOGIC;
  signal running2_out : STD_LOGIC;
  signal s_axi_rdata_10_sn_1 : STD_LOGIC;
  signal s_axi_rdata_1_sn_1 : STD_LOGIC;
  signal s_axi_rdata_2_sn_1 : STD_LOGIC;
  signal s_axi_rdata_6_sn_1 : STD_LOGIC;
  signal s_axi_rdata_7_sn_1 : STD_LOGIC;
  signal s_axi_rdata_8_sn_1 : STD_LOGIC;
  signal s_axi_rdata_9_sn_1 : STD_LOGIC;
  signal s_axi_wdata_0_sn_1 : STD_LOGIC;
  signal scl_m : STD_LOGIC;
  signal scl_pad : STD_LOGIC;
  signal sda_m : STD_LOGIC;
  signal sda_pad : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tick : STD_LOGIC;
  signal tick_cnt0 : STD_LOGIC;
  signal tx_q : STD_LOGIC;
  signal u_bit_n_7 : STD_LOGIC;
  signal u_bit_n_8 : STD_LOGIC;
  signal u_byte_n_1 : STD_LOGIC;
  signal u_byte_n_15 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \tick_cnt[0]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \tick_cnt[1]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \tick_cnt[2]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \tick_cnt[3]_i_3\ : label is "soft_lutpair17";
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of u_scl_buf : label is "PRIMITIVE";
  attribute BOX_TYPE of u_sda_buf : label is "PRIMITIVE";
begin
  p_0_in0 <= \^p_0_in0\;
  s_axi_rdata_10_sn_1 <= s_axi_rdata_10_sp_1;
  s_axi_rdata_1_sn_1 <= s_axi_rdata_1_sp_1;
  s_axi_rdata_2_sn_1 <= s_axi_rdata_2_sp_1;
  s_axi_rdata_6_sn_1 <= s_axi_rdata_6_sp_1;
  s_axi_rdata_7_sn_1 <= s_axi_rdata_7_sp_1;
  s_axi_rdata_8_sn_1 <= s_axi_rdata_8_sp_1;
  s_axi_rdata_9_sn_1 <= s_axi_rdata_9_sp_1;
  s_axi_wdata_0_sp_1 <= s_axi_wdata_0_sn_1;
\s_axi_rdata[10]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => s_axi_rdata_10_sn_1,
      I1 => axi_araddr(1),
      I2 => Q(10),
      I3 => axi_araddr(0),
      I4 => \dbg__0\(7),
      I5 => axi_araddr(2),
      O => s_axi_rdata(10)
    );
\s_axi_rdata[8]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => s_axi_rdata_8_sn_1,
      I1 => axi_araddr(1),
      I2 => Q(8),
      I3 => axi_araddr(0),
      I4 => \dbg__0\(5),
      I5 => axi_araddr(2),
      O => s_axi_rdata(8)
    );
\s_axi_rdata[9]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => s_axi_rdata_9_sn_1,
      I1 => axi_araddr(1),
      I2 => Q(9),
      I3 => axi_araddr(0),
      I4 => \dbg__0\(6),
      I5 => axi_araddr(2),
      O => s_axi_rdata(9)
    );
scl_in_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => scl_m,
      Q => dbg(0),
      S => \^p_0_in0\
    );
scl_m_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => scl_pad,
      Q => scl_m,
      S => \^p_0_in0\
    );
sda_in_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => sda_m,
      Q => dbg(1),
      S => \^p_0_in0\
    );
sda_m_reg: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => sda_pad,
      Q => sda_m,
      S => \^p_0_in0\
    );
\tick_cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \dbg__0\(4),
      O => p_0_in(0)
    );
\tick_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \dbg__0\(4),
      I1 => \dbg__0\(5),
      O => p_0_in(1)
    );
\tick_cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \dbg__0\(6),
      I1 => \dbg__0\(5),
      I2 => \dbg__0\(4),
      O => p_0_in(2)
    );
\tick_cnt[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \dbg__0\(7),
      I1 => \dbg__0\(4),
      I2 => \dbg__0\(5),
      I3 => \dbg__0\(6),
      O => p_0_in(3)
    );
\tick_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => tick_cnt0,
      D => p_0_in(0),
      Q => \dbg__0\(4),
      R => u_byte_n_1
    );
\tick_cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => tick_cnt0,
      D => p_0_in(1),
      Q => \dbg__0\(5),
      R => u_byte_n_1
    );
\tick_cnt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => tick_cnt0,
      D => p_0_in(2),
      Q => \dbg__0\(6),
      R => u_byte_n_1
    );
\tick_cnt_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => tick_cnt0,
      D => p_0_in(3),
      Q => \dbg__0\(7),
      R => u_byte_n_1
    );
u_bit: entity work.platform_design_i2cm_ip_0_0_i2c_bit_ctrl
     port map (
      SR(0) => \^p_0_in0\,
      T0 => T0,
      bit_done => bit_done,
      bit_rx => bit_rx,
      dbg(1 downto 0) => dbg(3 downto 2),
      running => running,
      running2_out => running2_out,
      running_reg_0 => u_bit_n_8,
      rx_bit_reg_0(1 downto 0) => dbg(1 downto 0),
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      sda_oe_reg_0 => u_bit_n_7,
      state(2 downto 0) => state(2 downto 0),
      tick => tick,
      tx_q => tx_q,
      tx_q_reg_0 => u_byte_n_15
    );
u_byte: entity work.platform_design_i2cm_ip_0_0_i2c_byte_ctrl
     port map (
      \FSM_sequential_state_reg[2]_0\(0) => u_byte_n_1,
      Q(7 downto 0) => Q(7 downto 0),
      SR(0) => \^p_0_in0\,
      ack_in => ack_in,
      axi_araddr(2 downto 0) => axi_araddr(2 downto 0),
      bit_done => bit_done,
      bit_rx => bit_rx,
      dbg(3 downto 0) => dbg(3 downto 0),
      done_s => done_s,
      done_s_reg => done_s_reg,
      p_0_in3_in => p_0_in3_in,
      running => running,
      running2_out => running2_out,
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_rdata(7 downto 0) => s_axi_rdata(7 downto 0),
      \s_axi_rdata[7]\(0) => \dbg__0\(4),
      \s_axi_rdata[7]_0\ => s_axi_rdata_7_sn_1,
      s_axi_rdata_1_sp_1 => s_axi_rdata_1_sn_1,
      s_axi_rdata_2_sp_1 => s_axi_rdata_2_sn_1,
      s_axi_rdata_6_sp_1 => s_axi_rdata_6_sn_1,
      s_axi_wdata(0) => s_axi_wdata(0),
      s_axi_wdata_0_sp_1 => s_axi_wdata_0_sn_1,
      s_axi_wstrb(0) => s_axi_wstrb(0),
      \slv_reg0_reg[0]\ => \slv_reg0_reg[0]\,
      \slv_reg0_reg[0]_0\ => \slv_reg0_reg[0]_0\,
      \slv_reg0_reg[0]_1\ => \slv_reg0_reg[0]_1\,
      state(2 downto 0) => state(2 downto 0),
      \tick_cnt_reg[3]\ => \tick_cnt_reg[3]_0\,
      tx_q => tx_q,
      tx_q_reg => u_byte_n_15
    );
u_div: entity work.platform_design_i2cm_ip_0_0_clk_div
     port map (
      E(0) => tick_cnt0,
      Q(3 downto 0) => \dbg__0\(7 downto 4),
      \cnt_reg[0]_0\ => u_bit_n_8,
      s_axi_aclk => s_axi_aclk,
      tick => tick
    );
u_scl_buf: unisim.vcomponents.IOBUF
    generic map(
      IOSTANDARD => "DEFAULT"
    )
        port map (
      I => '0',
      IO => scl,
      O => scl_pad,
      T => T0
    );
u_sda_buf: unisim.vcomponents.IOBUF
    generic map(
      IOSTANDARD => "DEFAULT"
    )
        port map (
      I => '0',
      IO => sda,
      O => sda_pad,
      T => u_bit_n_7
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI is
  port (
    axi_awready_reg_0 : out STD_LOGIC;
    axi_arready_reg_0 : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    irq : out STD_LOGIC;
    s_axi_bvalid : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    scl : inout STD_LOGIC;
    sda : inout STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI : entity is "i2cm_ip_slave_lite_v1_0_S_AXI";
end platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI;

architecture STRUCTURE of platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI is
  signal \FSM_sequential_state_read[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state_read[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state_write[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state_write[1]_i_1_n_0\ : STD_LOGIC;
  signal ack_in : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 4 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_2_n_0\ : STD_LOGIC;
  signal axi_arready_i_1_n_0 : STD_LOGIC;
  signal \^axi_arready_reg_0\ : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr_reg_n_0_[2]\ : STD_LOGIC;
  signal \axi_awaddr_reg_n_0_[3]\ : STD_LOGIC;
  signal \axi_awaddr_reg_n_0_[4]\ : STD_LOGIC;
  signal axi_awready_i_2_n_0 : STD_LOGIC;
  signal \^axi_awready_reg_0\ : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_bvalid_i_2_n_0 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready_i_1_n_0 : STD_LOGIC;
  signal done_s : STD_LOGIC;
  signal p_0_in0 : STD_LOGIC;
  signal p_0_in3_in : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal \slv_reg0[0]_i_3_n_0\ : STD_LOGIC;
  signal \slv_reg0[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[31]_i_3_n_0\ : STD_LOGIC;
  signal \slv_reg0[5]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[5]_i_2_n_0\ : STD_LOGIC;
  signal \slv_reg0[7]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[0]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[10]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[11]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[12]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[13]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[14]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[15]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[16]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[17]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[18]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[19]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[1]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[20]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[21]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[22]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[23]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[24]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[25]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[26]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[27]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[28]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[29]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[2]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[30]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[31]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[5]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[6]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[7]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[8]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[9]\ : STD_LOGIC;
  signal slv_reg2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg2[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_2_n_0\ : STD_LOGIC;
  signal \slv_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal state_read : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state_write : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal u_i2cm_n_12 : STD_LOGIC;
  signal u_i2cm_n_13 : STD_LOGIC;
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_read_reg[0]\ : label is "Idle:00,Rdata:10,Raddr:01";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_read_reg[1]\ : label is "Idle:00,Rdata:10,Raddr:01";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state_write[0]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \FSM_sequential_state_write[1]_i_1\ : label is "soft_lutpair19";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_write_reg[0]\ : label is "Idle:00,Wdata:10,Waddr:01";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_write_reg[1]\ : label is "Idle:00,Wdata:10,Waddr:01";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of axi_bvalid_i_2 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \slv_reg0[0]_i_3\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \slv_reg0[10]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \slv_reg0[11]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \slv_reg0[12]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \slv_reg0[13]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \slv_reg0[14]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \slv_reg0[15]_i_2\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \slv_reg0[16]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \slv_reg0[17]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \slv_reg0[18]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \slv_reg0[19]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \slv_reg0[1]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \slv_reg0[20]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \slv_reg0[21]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \slv_reg0[22]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \slv_reg0[23]_i_2\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \slv_reg0[24]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \slv_reg0[25]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \slv_reg0[26]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \slv_reg0[27]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \slv_reg0[28]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \slv_reg0[29]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \slv_reg0[2]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \slv_reg0[30]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \slv_reg0[31]_i_2\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \slv_reg0[31]_i_3\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \slv_reg0[3]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \slv_reg0[4]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \slv_reg0[5]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \slv_reg0[6]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \slv_reg0[7]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \slv_reg0[8]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \slv_reg0[9]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \slv_reg2[31]_i_2\ : label is "soft_lutpair20";
begin
  axi_arready_reg_0 <= \^axi_arready_reg_0\;
  axi_awready_reg_0 <= \^axi_awready_reg_0\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_wready <= \^s_axi_wready\;
\FSM_sequential_state_read[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF0FFF8888FFFF"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s_axi_rready,
      I2 => \^axi_arready_reg_0\,
      I3 => s_axi_arvalid,
      I4 => state_read(1),
      I5 => state_read(0),
      O => \FSM_sequential_state_read[0]_i_1_n_0\
    );
\FSM_sequential_state_read[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF88880FFF0000"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^axi_arready_reg_0\,
      I2 => \^axi_rvalid_reg_0\,
      I3 => s_axi_rready,
      I4 => state_read(1),
      I5 => state_read(0),
      O => \FSM_sequential_state_read[1]_i_1_n_0\
    );
\FSM_sequential_state_read_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state_read[0]_i_1_n_0\,
      Q => state_read(0),
      R => p_0_in0
    );
\FSM_sequential_state_read_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state_read[1]_i_1_n_0\,
      Q => state_read(1),
      R => p_0_in0
    );
\FSM_sequential_state_write[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFBFAAFF"
    )
        port map (
      I0 => s_axi_wvalid,
      I1 => s_axi_awvalid,
      I2 => \^axi_awready_reg_0\,
      I3 => state_write(1),
      I4 => state_write(0),
      O => \FSM_sequential_state_write[0]_i_1_n_0\
    );
\FSM_sequential_state_write[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF080F00"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => \^axi_awready_reg_0\,
      I2 => s_axi_wvalid,
      I3 => state_write(1),
      I4 => state_write(0),
      O => \FSM_sequential_state_write[1]_i_1_n_0\
    );
\FSM_sequential_state_write_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state_write[0]_i_1_n_0\,
      Q => state_write(0),
      R => p_0_in0
    );
\FSM_sequential_state_write_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \FSM_sequential_state_write[1]_i_1_n_0\,
      Q => state_write(1),
      R => p_0_in0
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => s_axi_araddr(0),
      I1 => \axi_araddr[4]_i_2_n_0\,
      I2 => state_read(0),
      I3 => s_axi_aresetn,
      I4 => axi_araddr(2),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => \axi_araddr[4]_i_2_n_0\,
      I2 => state_read(0),
      I3 => s_axi_aresetn,
      I4 => axi_araddr(3),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => \axi_araddr[4]_i_2_n_0\,
      I2 => state_read(0),
      I3 => s_axi_aresetn,
      I4 => axi_araddr(4),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^axi_arready_reg_0\,
      I2 => state_read(1),
      O => \axi_araddr[4]_i_2_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => axi_araddr(2),
      R => '0'
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      R => '0'
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => axi_araddr(4),
      R => '0'
    );
axi_arready_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAA2222FAAAFFFF"
    )
        port map (
      I0 => \^axi_arready_reg_0\,
      I1 => s_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      I3 => s_axi_rready,
      I4 => state_read(1),
      I5 => state_read(0),
      O => axi_arready_i_1_n_0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_arready_i_1_n_0,
      Q => \^axi_arready_reg_0\,
      R => p_0_in0
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => \^axi_awready_reg_0\,
      I2 => s_axi_awvalid,
      I3 => state_write(1),
      I4 => state_write(0),
      I5 => \axi_awaddr_reg_n_0_[2]\,
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => \^axi_awready_reg_0\,
      I2 => s_axi_awvalid,
      I3 => state_write(1),
      I4 => state_write(0),
      I5 => \axi_awaddr_reg_n_0_[3]\,
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s_axi_awaddr(2),
      I1 => \^axi_awready_reg_0\,
      I2 => s_axi_awvalid,
      I3 => state_write(1),
      I4 => state_write(0),
      I5 => \axi_awaddr_reg_n_0_[4]\,
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => \axi_awaddr_reg_n_0_[2]\,
      R => p_0_in0
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => \axi_awaddr_reg_n_0_[3]\,
      R => p_0_in0
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => \axi_awaddr_reg_n_0_[4]\,
      R => p_0_in0
    );
axi_awready_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA2FFAF"
    )
        port map (
      I0 => \^axi_awready_reg_0\,
      I1 => s_axi_awvalid,
      I2 => state_write(1),
      I3 => s_axi_wvalid,
      I4 => state_write(0),
      O => axi_awready_i_2_n_0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_awready_i_2_n_0,
      Q => \^axi_awready_reg_0\,
      R => p_0_in0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0AAFA22F2F0F0"
    )
        port map (
      I0 => s_axi_wvalid,
      I1 => axi_bvalid_i_2_n_0,
      I2 => \^s_axi_bvalid\,
      I3 => s_axi_bready,
      I4 => state_write(0),
      I5 => state_write(1),
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^axi_awready_reg_0\,
      I1 => s_axi_awvalid,
      O => axi_bvalid_i_2_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => p_0_in0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FF0080FFFF0080"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^axi_arready_reg_0\,
      I2 => state_read(0),
      I3 => state_read(1),
      I4 => \^axi_rvalid_reg_0\,
      I5 => s_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => p_0_in0
    );
axi_wready_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F1"
    )
        port map (
      I0 => state_write(0),
      I1 => state_write(1),
      I2 => \^s_axi_wready\,
      O => axi_wready_i_1_n_0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_wready_i_1_n_0,
      Q => \^s_axi_wready\,
      R => p_0_in0
    );
done_s_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => u_i2cm_n_13,
      Q => done_s,
      R => p_0_in0
    );
irq_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_0_in3_in,
      I1 => done_s,
      O => irq
    );
\s_axi_rdata[11]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[11]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(11),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(11)
    );
\s_axi_rdata[12]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[12]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(12),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(12)
    );
\s_axi_rdata[13]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[13]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(13),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(13)
    );
\s_axi_rdata[14]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[14]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(14),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(14)
    );
\s_axi_rdata[15]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[15]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(15),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(15)
    );
\s_axi_rdata[16]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[16]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(16),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(16)
    );
\s_axi_rdata[17]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[17]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(17),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(17)
    );
\s_axi_rdata[18]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[18]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(18),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(18)
    );
\s_axi_rdata[19]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[19]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(19),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(19)
    );
\s_axi_rdata[20]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[20]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(20),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(20)
    );
\s_axi_rdata[21]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[21]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(21),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(21)
    );
\s_axi_rdata[22]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[22]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(22),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(22)
    );
\s_axi_rdata[23]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[23]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(23),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(23)
    );
\s_axi_rdata[24]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[24]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(24),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(24)
    );
\s_axi_rdata[25]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[25]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(25),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(25)
    );
\s_axi_rdata[26]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[26]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(26),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(26)
    );
\s_axi_rdata[27]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[27]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(27),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(27)
    );
\s_axi_rdata[28]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[28]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(28),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(28)
    );
\s_axi_rdata[29]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[29]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(29),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(29)
    );
\s_axi_rdata[30]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[30]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(30),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(30)
    );
\s_axi_rdata[31]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[31]\,
      I1 => axi_araddr(3),
      I2 => slv_reg2(31),
      I3 => axi_araddr(2),
      I4 => axi_araddr(4),
      O => s_axi_rdata(31)
    );
\slv_reg0[0]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E2FF"
    )
        port map (
      I0 => \axi_awaddr_reg_n_0_[4]\,
      I1 => s_axi_awvalid,
      I2 => s_axi_awaddr(2),
      I3 => s_axi_wvalid,
      O => \slv_reg0[0]_i_3_n_0\
    );
\slv_reg0[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(10),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(10)
    );
\slv_reg0[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(11),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(11)
    );
\slv_reg0[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(12),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(12)
    );
\slv_reg0[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(13),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(13)
    );
\slv_reg0[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(14),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(14)
    );
\slv_reg0[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008880800000000"
    )
        port map (
      I0 => \slv_reg0[31]_i_3_n_0\,
      I1 => s_axi_wstrb(1),
      I2 => \axi_awaddr_reg_n_0_[4]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(2),
      I5 => s_axi_wvalid,
      O => \slv_reg0[15]_i_1_n_0\
    );
\slv_reg0[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(15),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(15)
    );
\slv_reg0[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(16),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(16)
    );
\slv_reg0[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(17),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(17)
    );
\slv_reg0[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(18),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(18)
    );
\slv_reg0[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(19),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(19)
    );
\slv_reg0[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(1),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(1)
    );
\slv_reg0[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(20),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(20)
    );
\slv_reg0[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(21),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(21)
    );
\slv_reg0[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(22),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(22)
    );
\slv_reg0[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008880800000000"
    )
        port map (
      I0 => \slv_reg0[31]_i_3_n_0\,
      I1 => s_axi_wstrb(2),
      I2 => \axi_awaddr_reg_n_0_[4]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(2),
      I5 => s_axi_wvalid,
      O => \slv_reg0[23]_i_1_n_0\
    );
\slv_reg0[23]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(23),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(23)
    );
\slv_reg0[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(24),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(24)
    );
\slv_reg0[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(25),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(25)
    );
\slv_reg0[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(26),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(26)
    );
\slv_reg0[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(27),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(27)
    );
\slv_reg0[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(28),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(28)
    );
\slv_reg0[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(29),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(29)
    );
\slv_reg0[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(2),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(2)
    );
\slv_reg0[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(30),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(30)
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008880800000000"
    )
        port map (
      I0 => \slv_reg0[31]_i_3_n_0\,
      I1 => s_axi_wstrb(3),
      I2 => \axi_awaddr_reg_n_0_[4]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(2),
      I5 => s_axi_wvalid,
      O => \slv_reg0[31]_i_1_n_0\
    );
\slv_reg0[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(31),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(31)
    );
\slv_reg0[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00053305"
    )
        port map (
      I0 => \axi_awaddr_reg_n_0_[2]\,
      I1 => s_axi_awaddr(0),
      I2 => \axi_awaddr_reg_n_0_[3]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(1),
      O => \slv_reg0[31]_i_3_n_0\
    );
\slv_reg0[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(3),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(3)
    );
\slv_reg0[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(4),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(4)
    );
\slv_reg0[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => s_axi_wstrb(0),
      I1 => s_axi_wvalid,
      I2 => \slv_reg0[5]_i_2_n_0\,
      I3 => \slv_reg0[31]_i_3_n_0\,
      I4 => s_axi_wdata(5),
      I5 => s_axi_aresetn,
      O => \slv_reg0[5]_i_1_n_0\
    );
\slv_reg0[5]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_awaddr(2),
      I1 => s_axi_awvalid,
      I2 => \axi_awaddr_reg_n_0_[4]\,
      O => \slv_reg0[5]_i_2_n_0\
    );
\slv_reg0[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(6),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(6)
    );
\slv_reg0[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"02A2000000000000"
    )
        port map (
      I0 => \slv_reg0[31]_i_3_n_0\,
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      I4 => s_axi_wvalid,
      I5 => s_axi_wstrb(0),
      O => \slv_reg0[7]_i_1_n_0\
    );
\slv_reg0[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(7),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(7)
    );
\slv_reg0[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(8),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(8)
    );
\slv_reg0[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => s_axi_wdata(9),
      I1 => \axi_awaddr_reg_n_0_[4]\,
      I2 => s_axi_awvalid,
      I3 => s_axi_awaddr(2),
      O => p_2_in(9)
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => u_i2cm_n_12,
      Q => \slv_reg0_reg_n_0_[0]\,
      R => p_0_in0
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(10),
      Q => \slv_reg0_reg_n_0_[10]\,
      R => p_0_in0
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(11),
      Q => \slv_reg0_reg_n_0_[11]\,
      R => p_0_in0
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(12),
      Q => \slv_reg0_reg_n_0_[12]\,
      R => p_0_in0
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(13),
      Q => \slv_reg0_reg_n_0_[13]\,
      R => p_0_in0
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(14),
      Q => \slv_reg0_reg_n_0_[14]\,
      R => p_0_in0
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(15),
      Q => \slv_reg0_reg_n_0_[15]\,
      R => p_0_in0
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(16),
      Q => \slv_reg0_reg_n_0_[16]\,
      R => p_0_in0
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(17),
      Q => \slv_reg0_reg_n_0_[17]\,
      R => p_0_in0
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(18),
      Q => \slv_reg0_reg_n_0_[18]\,
      R => p_0_in0
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(19),
      Q => \slv_reg0_reg_n_0_[19]\,
      R => p_0_in0
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_2_in(1),
      Q => \slv_reg0_reg_n_0_[1]\,
      R => p_0_in0
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(20),
      Q => \slv_reg0_reg_n_0_[20]\,
      R => p_0_in0
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(21),
      Q => \slv_reg0_reg_n_0_[21]\,
      R => p_0_in0
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(22),
      Q => \slv_reg0_reg_n_0_[22]\,
      R => p_0_in0
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_2_in(23),
      Q => \slv_reg0_reg_n_0_[23]\,
      R => p_0_in0
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(24),
      Q => \slv_reg0_reg_n_0_[24]\,
      R => p_0_in0
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(25),
      Q => \slv_reg0_reg_n_0_[25]\,
      R => p_0_in0
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(26),
      Q => \slv_reg0_reg_n_0_[26]\,
      R => p_0_in0
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(27),
      Q => \slv_reg0_reg_n_0_[27]\,
      R => p_0_in0
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(28),
      Q => \slv_reg0_reg_n_0_[28]\,
      R => p_0_in0
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(29),
      Q => \slv_reg0_reg_n_0_[29]\,
      R => p_0_in0
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_2_in(2),
      Q => \slv_reg0_reg_n_0_[2]\,
      R => p_0_in0
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(30),
      Q => \slv_reg0_reg_n_0_[30]\,
      R => p_0_in0
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_2_in(31),
      Q => \slv_reg0_reg_n_0_[31]\,
      R => p_0_in0
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_2_in(3),
      Q => ack_in,
      R => p_0_in0
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_2_in(4),
      Q => p_0_in3_in,
      R => p_0_in0
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \slv_reg0[5]_i_1_n_0\,
      Q => \slv_reg0_reg_n_0_[5]\,
      R => '0'
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_2_in(6),
      Q => \slv_reg0_reg_n_0_[6]\,
      R => p_0_in0
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_2_in(7),
      Q => \slv_reg0_reg_n_0_[7]\,
      R => p_0_in0
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(8),
      Q => \slv_reg0_reg_n_0_[8]\,
      R => p_0_in0
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_2_in(9),
      Q => \slv_reg0_reg_n_0_[9]\,
      R => p_0_in0
    );
\slv_reg2[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008880800000000"
    )
        port map (
      I0 => \slv_reg2[31]_i_2_n_0\,
      I1 => s_axi_wstrb(1),
      I2 => \axi_awaddr_reg_n_0_[4]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(2),
      I5 => s_axi_wvalid,
      O => \slv_reg2[15]_i_1_n_0\
    );
\slv_reg2[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008880800000000"
    )
        port map (
      I0 => \slv_reg2[31]_i_2_n_0\,
      I1 => s_axi_wstrb(2),
      I2 => \axi_awaddr_reg_n_0_[4]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(2),
      I5 => s_axi_wvalid,
      O => \slv_reg2[23]_i_1_n_0\
    );
\slv_reg2[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008880800000000"
    )
        port map (
      I0 => \slv_reg2[31]_i_2_n_0\,
      I1 => s_axi_wstrb(3),
      I2 => \axi_awaddr_reg_n_0_[4]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(2),
      I5 => s_axi_wvalid,
      O => \slv_reg2[31]_i_1_n_0\
    );
\slv_reg2[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000ACC0A"
    )
        port map (
      I0 => \axi_awaddr_reg_n_0_[3]\,
      I1 => s_axi_awaddr(1),
      I2 => \axi_awaddr_reg_n_0_[2]\,
      I3 => s_axi_awvalid,
      I4 => s_axi_awaddr(0),
      O => \slv_reg2[31]_i_2_n_0\
    );
\slv_reg2[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1D00000000000000"
    )
        port map (
      I0 => \axi_awaddr_reg_n_0_[4]\,
      I1 => s_axi_awvalid,
      I2 => s_axi_awaddr(2),
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(0),
      I5 => \slv_reg2[31]_i_2_n_0\,
      O => \slv_reg2[7]_i_1_n_0\
    );
\slv_reg2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => slv_reg2(0),
      R => p_0_in0
    );
\slv_reg2_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => slv_reg2(10),
      R => p_0_in0
    );
\slv_reg2_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => slv_reg2(11),
      R => p_0_in0
    );
\slv_reg2_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => slv_reg2(12),
      R => p_0_in0
    );
\slv_reg2_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => slv_reg2(13),
      R => p_0_in0
    );
\slv_reg2_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => slv_reg2(14),
      R => p_0_in0
    );
\slv_reg2_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => slv_reg2(15),
      R => p_0_in0
    );
\slv_reg2_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => slv_reg2(16),
      R => p_0_in0
    );
\slv_reg2_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => slv_reg2(17),
      R => p_0_in0
    );
\slv_reg2_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => slv_reg2(18),
      R => p_0_in0
    );
\slv_reg2_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => slv_reg2(19),
      R => p_0_in0
    );
\slv_reg2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => slv_reg2(1),
      R => p_0_in0
    );
\slv_reg2_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => slv_reg2(20),
      R => p_0_in0
    );
\slv_reg2_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => slv_reg2(21),
      R => p_0_in0
    );
\slv_reg2_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => slv_reg2(22),
      R => p_0_in0
    );
\slv_reg2_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => slv_reg2(23),
      R => p_0_in0
    );
\slv_reg2_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => slv_reg2(24),
      R => p_0_in0
    );
\slv_reg2_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => slv_reg2(25),
      R => p_0_in0
    );
\slv_reg2_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => slv_reg2(26),
      R => p_0_in0
    );
\slv_reg2_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => slv_reg2(27),
      R => p_0_in0
    );
\slv_reg2_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => slv_reg2(28),
      R => p_0_in0
    );
\slv_reg2_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => slv_reg2(29),
      R => p_0_in0
    );
\slv_reg2_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => slv_reg2(2),
      R => p_0_in0
    );
\slv_reg2_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => slv_reg2(30),
      R => p_0_in0
    );
\slv_reg2_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => slv_reg2(31),
      R => p_0_in0
    );
\slv_reg2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => slv_reg2(3),
      R => p_0_in0
    );
\slv_reg2_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => slv_reg2(4),
      R => p_0_in0
    );
\slv_reg2_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => slv_reg2(5),
      R => p_0_in0
    );
\slv_reg2_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => slv_reg2(6),
      R => p_0_in0
    );
\slv_reg2_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => slv_reg2(7),
      R => p_0_in0
    );
\slv_reg2_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => slv_reg2(8),
      R => p_0_in0
    );
\slv_reg2_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => slv_reg2(9),
      R => p_0_in0
    );
u_i2cm: entity work.platform_design_i2cm_ip_0_0_i2cm
     port map (
      Q(10 downto 0) => slv_reg2(10 downto 0),
      ack_in => ack_in,
      axi_araddr(2 downto 0) => axi_araddr(4 downto 2),
      done_s => done_s,
      done_s_reg => \slv_reg0_reg_n_0_[5]\,
      p_0_in0 => p_0_in0,
      p_0_in3_in => p_0_in3_in,
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_rdata(10 downto 0) => s_axi_rdata(10 downto 0),
      s_axi_rdata_10_sp_1 => \slv_reg0_reg_n_0_[10]\,
      s_axi_rdata_1_sp_1 => \slv_reg0_reg_n_0_[1]\,
      s_axi_rdata_2_sp_1 => \slv_reg0_reg_n_0_[2]\,
      s_axi_rdata_6_sp_1 => \slv_reg0_reg_n_0_[6]\,
      s_axi_rdata_7_sp_1 => \slv_reg0_reg_n_0_[7]\,
      s_axi_rdata_8_sp_1 => \slv_reg0_reg_n_0_[8]\,
      s_axi_rdata_9_sp_1 => \slv_reg0_reg_n_0_[9]\,
      s_axi_wdata(0) => s_axi_wdata(0),
      s_axi_wdata_0_sp_1 => u_i2cm_n_12,
      s_axi_wstrb(0) => s_axi_wstrb(0),
      scl => scl,
      sda => sda,
      \slv_reg0_reg[0]\ => u_i2cm_n_13,
      \slv_reg0_reg[0]_0\ => \slv_reg0[0]_i_3_n_0\,
      \slv_reg0_reg[0]_1\ => \slv_reg0[31]_i_3_n_0\,
      \tick_cnt_reg[3]_0\ => \slv_reg0_reg_n_0_[0]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0_i2cm_ip is
  port (
    axi_awready_reg : out STD_LOGIC;
    axi_arready_reg : out STD_LOGIC;
    axi_rvalid_reg : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    irq : out STD_LOGIC;
    s_axi_bvalid : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    scl : inout STD_LOGIC;
    sda : inout STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of platform_design_i2cm_ip_0_0_i2cm_ip : entity is "i2cm_ip";
end platform_design_i2cm_ip_0_0_i2cm_ip;

architecture STRUCTURE of platform_design_i2cm_ip_0_0_i2cm_ip is
begin
i2cm_ip_slave_lite_v1_0_S_AXI_inst: entity work.platform_design_i2cm_ip_0_0_i2cm_ip_slave_lite_v1_0_S_AXI
     port map (
      axi_arready_reg_0 => axi_arready_reg,
      axi_awready_reg_0 => axi_awready_reg,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      irq => irq,
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(2 downto 0) => s_axi_araddr(2 downto 0),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(2 downto 0) => s_axi_awaddr(2 downto 0),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      scl => scl,
      sda => sda
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity platform_design_i2cm_ip_0_0 is
  port (
    scl : inout STD_LOGIC;
    sda : inout STD_LOGIC;
    irq : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of platform_design_i2cm_ip_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of platform_design_i2cm_ip_0_0 : entity is "platform_design_i2cm_ip_0_0,i2cm_ip,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of platform_design_i2cm_ip_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of platform_design_i2cm_ip_0_0 : entity is "i2cm_ip,Vivado 2025.2";
end platform_design_i2cm_ip_0_0;

architecture STRUCTURE of platform_design_i2cm_ip_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of irq : signal is "xilinx.com:signal:interrupt:1.0 irq INTERRUPT";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of irq : signal is "master";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of irq : signal is "XIL_INTERFACENAME irq, SENSITIVITY LEVEL_HIGH, PortWidth 1";
  attribute X_INTERFACE_INFO of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S_AXI_CLK CLK";
  attribute X_INTERFACE_MODE of s_axi_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_aclk : signal is "XIL_INTERFACENAME S_AXI_CLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S_AXI_RST RST";
  attribute X_INTERFACE_MODE of s_axi_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "XIL_INTERFACENAME S_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute X_INTERFACE_INFO of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARPROT";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute X_INTERFACE_MODE of s_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME S_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 6, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWPROT";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
begin
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.platform_design_i2cm_ip_0_0_i2cm_ip
     port map (
      axi_arready_reg => s_axi_arready,
      axi_awready_reg => s_axi_awready,
      axi_rvalid_reg => s_axi_rvalid,
      irq => irq,
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(2 downto 0) => s_axi_araddr(4 downto 2),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(2 downto 0) => s_axi_awaddr(4 downto 2),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      scl => scl,
      sda => sda
    );
end STRUCTURE;
