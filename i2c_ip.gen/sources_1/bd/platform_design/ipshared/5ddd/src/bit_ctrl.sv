`timescale 1ns / 1ps
// Tạo dạng sóng 4 pha cho START, STOP, ghi 1 bit, đọc 1 bit
module i2c_bit_ctrl (
  input  logic              clk,
  input  logic              rst_n,
  input  logic              cmd_valid,
  input  logic [1:0]        cmd,
  input  logic              tx_bit,
  output logic              cmd_ready,
  output logic              done,
  output logic              rx_bit,
  input  logic              tick,
  output logic              div_en,
  input  logic              scl_in,
  input  logic              sda_in,
  output logic              scl_oe,    // 1 = kéo xuống
  output logic              sda_oe
);
  localparam logic [1:0] BIT_START = 2'd0, BIT_STOP = 2'd1, BIT_WRITE = 2'd2, BIT_READ = 2'd3;

  logic       running;
  logic [1:0]   cmd_q;
  logic       tx_q;
  logic [1:0] phase;

  assign cmd_ready = !running;
  // Đã thả SCL mà dây vẫn thấp: slave đang stretch, dừng đếm
  assign div_en    = running && !(!scl_oe && !scl_in);

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      running <= 1'b0;
      cmd_q   <= BIT_STOP;
      tx_q    <= 1'b1;
      phase   <= '0;
      done    <= 1'b0;
      rx_bit  <= 1'b1;
      scl_oe  <= 1'b0;
      sda_oe  <= 1'b0;
    end else begin
      done <= 1'b0;

      if (!running) begin
        // scl_oe, sda_oe giữ nguyên
        if (cmd_valid) begin
          running <= 1'b1;
          cmd_q   <= cmd;
          tx_q    <= tx_bit;
          phase   <= '0;
        end
      end else begin
        case (cmd_q)
          BIT_START: begin
            if (phase != 2'd0) scl_oe <= (phase == 2'd3);  // pha 0 giữ SCL
            sda_oe <= phase[1];                            // 1 1 0 0
          end
          BIT_STOP: begin
            scl_oe <= (phase == 2'd0);
            sda_oe <= !phase[1];                           // 0 0 1 1
          end
          BIT_WRITE: begin
            scl_oe <= (phase == 2'd0) || (phase == 2'd3);
            sda_oe <= !tx_q;
          end
          BIT_READ: begin
            scl_oe <= (phase == 2'd0) || (phase == 2'd3);
            sda_oe <= 1'b0;
          end
        endcase

        if (tick) begin
          if (cmd_q == BIT_READ && phase == 2'd2) rx_bit <= sda_in;
          if (phase == 2'd3) begin
            running <= 1'b0;
            done    <= 1'b1;
          end else begin
            phase <= phase + 1'b1;
          end
        end
      end
    end
  end
  
endmodule