`timescale 1ns / 1ps

module i2cm_tb();

  localparam logic [1:0] CMD_START = 2'd0, CMD_STOP = 2'd1, CMD_WRITE = 2'd2, CMD_READ = 2'd3;
  localparam [6:0] SLV_ADDR  = 7'h50;
  localparam       DIV       = 8;
  
  reg        clk = 0, rst_n = 0, cmd_valid = 0, ack_in = 0;
  reg  [1:0] cmd = 0;
  reg  [7:0] din = 0;
  wire       cmd_ready, done, ack_err;
  wire [7:0] dout;
  wire       scl, sda;
  integer    errors = 0;

  always #5 clk = ~clk;
  pullup (scl);
  pullup (sda);
  
  i2cm #(.DIV(DIV)) dut (
    .clk(clk), .rst_n(rst_n), .cmd_valid(cmd_valid), .cmd(cmd),
    .din(din), .ack_in(ack_in), .cmd_ready(cmd_ready), .done(done),
    .dout(dout), .ack_err(ack_err), .scl(scl), .sda(sda));
  
  //Slave 
  localparam S_IDLE = 0, S_ADDR = 1, S_WR = 2, S_RD = 3;
  integer   state = S_IDLE, bitcnt = 0;
  reg [7:0] shift, tx, ptr = 0;
  reg [7:0] mem [0:255];
  reg       sda_low = 0, m_ack;
  assign sda = sda_low ? 1'b0 : 1'bz;

  always @(negedge sda) if (scl === 1'b1) begin   // START
    state = S_ADDR; bitcnt = 0; sda_low = 0;
  end
  
  always @(posedge sda) if (scl === 1'b1) begin   // STOP
    state = S_IDLE; sda_low = 0;
  end

  always @(posedge scl) if (state != S_IDLE) begin
    if (bitcnt < 8) shift = {shift[6:0], sda};
    else            m_ack = sda;
    bitcnt = bitcnt + 1;
  end

  always @(negedge scl) if (state != S_IDLE) begin
    if (bitcnt == 8) begin                        // hết 8 bit
      case (state)
        S_ADDR: if (shift[7:1] == SLV_ADDR) sda_low = 1;
                else state = S_IDLE;
        S_WR:   begin mem[ptr] = shift; ptr = ptr + 1; sda_low = 1; end
        S_RD:   sda_low = 0;                      // nhả cho master ACK
      endcase
    end else if (bitcnt == 9) begin               // hết bit ACK
      bitcnt = 0; sda_low = 0;
      if (state == S_ADDR) begin
        state = shift[0] ? S_RD : S_WR;
        ptr = 0;                                  // model đơn giản
      end
      if (state == S_RD) begin
        if (m_ack === 1'b0) begin
          tx = mem[ptr]; ptr = ptr + 1; sda_low = ~tx[7];
        end else state = S_IDLE;
      end
    end else if (state == S_RD && bitcnt > 0)
      sda_low = ~tx[7 - bitcnt];
  end
  
  // ---------------- Task ----------------
  task do_cmd(input [1:0] c, input [7:0] d, input a);
    begin
      @(negedge clk);
      while (!cmd_ready) @(negedge clk);
      cmd = c; din = d; ack_in = a; cmd_valid = 1;
      @(negedge clk);
      cmd_valid = 0;
      while (!done) @(negedge clk);
    end
  endtask
  
  task check(input [7:0] got, input [7:0] exp, input [8*16-1:0] name);
    if (got !== exp) begin
      errors = errors + 1;
      $display("FAIL %0s: got %h, exp %h (t=%0t)", name, got, exp, $time);
    end else
      $display("PASS %0s: %h", name, got);
  endtask
  
  // ---------------- Test ----------------
  initial begin
    repeat (5) @(negedge clk);
    rst_n = 1;

    // Ghi 2 byte
    do_cmd(CMD_START, 8'h00, 0);
    do_cmd(CMD_WRITE, {SLV_ADDR, 1'b0}, 0); check(ack_err, 0, "addr W");
    do_cmd(CMD_WRITE, 8'hA5, 0);            check(ack_err, 0, "data0");
    do_cmd(CMD_WRITE, 8'h3C, 0);            check(ack_err, 0, "data1");
    do_cmd(CMD_STOP,  8'h00, 0);
    check(mem[0], 8'hA5, "mem0");
    check(mem[1], 8'h3C, "mem1");

    // Đọc lại: ACK byte đầu, NACK byte cuối
    do_cmd(CMD_START, 8'h00, 0);
    do_cmd(CMD_WRITE, {SLV_ADDR, 1'b1}, 0); check(ack_err, 0, "addr R");
    do_cmd(CMD_READ,  8'h00, 0);            check(dout, 8'hA5, "read0");
    do_cmd(CMD_READ,  8'h00, 1);            check(dout, 8'h3C, "read1");
    do_cmd(CMD_STOP,  8'h00, 0);

    // Sai địa chỉ
    do_cmd(CMD_START, 8'h00, 0);
    do_cmd(CMD_WRITE, {7'h22, 1'b0}, 0);    check(ack_err, 1, "bad addr");
    do_cmd(CMD_STOP,  8'h00, 0);

    if (errors == 0) $display("=== ALL PASS ===");
    else             $display("=== %0d FAIL ===", errors);
    $finish;
  end

  // Watchdog chống treo
  initial begin
    #1_000_000;
    $display("TIMEOUT");
    $finish;
  end
  
  
endmodule
