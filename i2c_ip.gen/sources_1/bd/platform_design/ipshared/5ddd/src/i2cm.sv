`timescale 1ns / 1ps
module i2cm #(parameter int DIV = 125) (
  input  logic               clk,
  input  logic               rst_n,
  input  logic               cmd_valid,
  input  logic [1:0]         cmd,
  input  logic [7:0]         din,
  input  logic               ack_in,
  output logic               cmd_ready,
  output logic               done,
  output logic [7:0]         dout,
  output logic               ack_err,
  inout  wire                scl,
  inout  wire                sda,
  output wire [7:0]          dbg
);
  logic     tick, div_en;
  logic     bit_valid, bit_tx, bit_ready, bit_done, bit_rx;
  logic [1:0] bit_cmd;
  logic     scl_oe, sda_oe;
  logic     scl_m, scl_in, sda_m, sda_in;

  logic     scl_pad, sda_pad;

  // Synchronizer 2 FF
  always_ff @(posedge clk) begin
    if (!rst_n) {scl_in, scl_m, sda_in, sda_m} <= 4'b1111;
    else begin
      scl_m <= scl_pad;  scl_in <= scl_m;
      sda_m <= sda_pad;  sda_in <= sda_m;
    end
  end

  IOBUF u_scl_buf (.IO(scl), .I(1'b0), .O(scl_pad), .T(~scl_oe));
  IOBUF u_sda_buf (.IO(sda), .I(1'b0), .O(sda_pad), .T(~sda_oe));

  // DEBUG: dem so tick cua lenh hien tai
  logic [3:0] tick_cnt;
  always_ff @(posedge clk) begin
    if (!rst_n || (cmd_valid && cmd_ready)) tick_cnt <= '0;
    else if (tick && tick_cnt != 4'hF)      tick_cnt <= tick_cnt + 1'b1;
  end
  assign dbg = {tick_cnt, sda_oe, scl_oe, sda_in, scl_in};

  clk_div #(.DIV(DIV)) u_div (.clk, .rst_n, .en(div_en), .tick);

  i2c_bit_ctrl u_bit (
    .clk, .rst_n,
    .cmd_valid(bit_valid), .cmd(bit_cmd), .tx_bit(bit_tx),
    .cmd_ready(bit_ready), .done(bit_done), .rx_bit(bit_rx),
    .tick, .div_en, .scl_in, .sda_in, .scl_oe, .sda_oe
  );

  i2c_byte_ctrl u_byte (
    .clk, .rst_n,
    .cmd_valid, .cmd, .din, .ack_in, .cmd_ready, .done, .dout, .ack_err,
    .bit_valid, .bit_cmd, .bit_tx, .bit_ready, .bit_done, .bit_rx
  );

endmodule