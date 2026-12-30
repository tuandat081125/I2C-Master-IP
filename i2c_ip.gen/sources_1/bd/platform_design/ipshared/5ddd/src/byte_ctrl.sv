`timescale 1ns / 1ps
// Xử lý lệnh START / STOP / WRITE / READ, gồm cả ACK/NACK
module i2c_byte_ctrl (
  input  logic               clk,
  input  logic               rst_n,
  input  logic               cmd_valid,
  input  logic [1:0]         cmd,
  input  logic [7:0]         din,
  input  logic               ack_in,    // khi READ: 0 = ACK, 1 = NACK
  output logic               cmd_ready,
  output logic               done,
  output logic [7:0]         dout,
  output logic               ack_err,
  output logic               bit_valid,
  output logic [1:0]         bit_cmd,
  output logic               bit_tx,
  input  logic               bit_ready,
  input  logic               bit_done,
  input  logic               bit_rx
);
  localparam logic [1:0] BIT_START = 2'd0, BIT_STOP = 2'd1, BIT_WRITE = 2'd2, BIT_READ = 2'd3;
  localparam logic [1:0] CMD_START = 2'd0, CMD_STOP = 2'd1, CMD_WRITE = 2'd2, CMD_READ = 2'd3;

  typedef enum logic [2:0] {
    IDLE, START_ST, STOP_ST, WR_BIT, RX_ACK, RD_BIT, TX_ACK, DONE
  } state_t;

  state_t     state;
  logic [7:0] shreg;
  logic [2:0] bit_cnt;
  logic       ack_q;

  assign cmd_ready = (state == IDLE);
  assign done      = (state == DONE);
  assign dout      = shreg;
  assign bit_valid = (state != IDLE) && (state != DONE) && bit_ready && !bit_done;

  always_comb begin
    bit_cmd = BIT_READ;
    bit_tx  = 1'b1;
    case (state)
      START_ST: bit_cmd = BIT_START;
      STOP_ST:  bit_cmd = BIT_STOP;
      WR_BIT:   begin bit_cmd = BIT_WRITE; bit_tx = shreg[7]; end
      TX_ACK:   begin bit_cmd = BIT_WRITE; bit_tx = ack_q;    end
      default:  ;
    endcase
  end

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      state   <= IDLE;
      shreg   <= '0;
      bit_cnt <= '0;
      ack_q   <= 1'b1;
      ack_err <= 1'b0;
    end else begin
      case (state)
        IDLE: if (cmd_valid) begin
          shreg   <= din;
          ack_q   <= ack_in;
          bit_cnt <= '0;
          ack_err <= 1'b0;
          case (cmd)
            CMD_START: state <= START_ST;
            CMD_STOP:  state <= STOP_ST;
            CMD_WRITE: state <= WR_BIT;
            CMD_READ:  state <= RD_BIT;
          endcase
        end
        START_ST, STOP_ST, TX_ACK: if (bit_done) state <= DONE;
        WR_BIT: if (bit_done) begin
          shreg   <= {shreg[6:0], 1'b0};
          bit_cnt <= bit_cnt + 1'b1;
          if (bit_cnt == 3'd7) state <= RX_ACK;
        end
        RX_ACK: if (bit_done) begin
          ack_err <= bit_rx;
          state   <= DONE;
        end
        RD_BIT: if (bit_done) begin
          shreg   <= {shreg[6:0], bit_rx};
          bit_cnt <= bit_cnt + 1'b1;
          if (bit_cnt == 3'd7) state <= TX_ACK;
        end
        DONE: state <= IDLE;
      endcase
    end
  end
  
endmodule
