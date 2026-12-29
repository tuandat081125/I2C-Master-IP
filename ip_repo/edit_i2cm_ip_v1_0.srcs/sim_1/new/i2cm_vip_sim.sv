`timescale 1ns / 1ps
import axi_vip_pkg::*;
import vip_design_axi_vip_0_0_pkg::*;

module i2cm_vip_sim();

  bit aclk    = 0;
  bit aresetn = 0;
  
  localparam logic [1:0] CMD_START = 2'd0, CMD_STOP = 2'd1, CMD_WRITE = 2'd2, CMD_READ = 2'd3;
  localparam [6:0] SLV_ADDR  = 7'h50;
  localparam       DIV       = 8;
  
  wire       scl, sda;
  integer    errors = 0;
  
  xil_axi_ulong ctrl_addr   = 32'hC0000000;
  xil_axi_ulong status_addr = 32'hC0000004;
  xil_axi_ulong din_addr    = 32'hC0000008;
  xil_axi_ulong dout_addr   = 32'hC000000C;
  xil_axi_prot_t prot = 0;
  xil_axi_resp_t resp = 0;
  
  // Register map: STATUS = {ACK_ERR[2], DONE[1], BUSY[0]}
  localparam ST_ACK_ERR = 2;   // STATUS = {ACK_ERR, DONE, BUSY}

  vip_design_axi_vip_0_0_mst_t master_agent;
  wire      irq;
  bit [31:0] status, rdata;
  logic [7:0] rd0, rd1;        // dữ liệu đọc về
  logic [2:0] st;

  always #5 aclk = ~aclk;
  pullup (scl);
  pullup (sda);

    vip_design_wrapper DUT (
    .aclk_0   (aclk),
    .aresetn_0(aresetn),
    .irq_0    (irq),
    .scl_0    (scl),
    .sda_0    (sda));
  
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
  task write(input [1:0] c, input [7:0] d, input a,
             input exp_err, input [8*16-1:0] name);
  logic [31:0] wdata;
    begin
      wdata = '0 | 1 | (c[1:0] << 1) | a << 3 | 1 << 4;

      #20ns;
      master_agent.AXI4LITE_WRITE_BURST(din_addr, prot, d, resp);

      #20ns;
      master_agent.AXI4LITE_WRITE_BURST(ctrl_addr, prot, wdata, resp);

      @(negedge aclk);   
      wait (irq);        

      if (c == CMD_WRITE) begin
        master_agent.AXI4LITE_READ_BURST(status_addr, prot, status, resp);
        check(status[ST_ACK_ERR], exp_err, name);
      end
    end
  endtask

  task read(output [7:0] d, output [2:0] s);
    begin
      #20ns;
      master_agent.AXI4LITE_READ_BURST(status_addr, prot, status, resp);

      #20ns;
      master_agent.AXI4LITE_READ_BURST(dout_addr, prot, rdata, resp);

      d = rdata[7:0];
      s = status[2:0];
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
    //Create an agent
    master_agent = new("master vip agent", DUT.vip_design_i.axi_vip_0.inst.IF);

    // set tag for agents for easy debug
    master_agent.set_agent_tag("Master VIP");

    // set print out verbosity level.
    master_agent.set_verbosity(400);

    //Start the agent
    master_agent.start_master();
    
    #50ns;
    aresetn = 1;                                            
    
    // Ghi 2 byte
    write(CMD_START, 8'h00, 0, 0, "");
    write(CMD_WRITE, {SLV_ADDR, 1'b0}, 0, 0, "addr W");
    write(CMD_WRITE, 8'hA5, 0, 0, "data0");
    write(CMD_WRITE, 8'h3C, 0, 0, "data1");
    write(CMD_STOP,  8'h00, 0, 0, "");

    // Đọc lại: ACK byte đầu, NACK byte cuối
    write(CMD_START, 8'h00, 0, 0, "");
    write(CMD_WRITE, {SLV_ADDR, 1'b1}, 0, 0, "addr R");
    write(CMD_READ,  8'h00, 0, 0, "");  read(rd0, st);
    write(CMD_READ,  8'h00, 1, 0, "");  read(rd1, st);
    write(CMD_STOP,  8'h00, 0, 0, "");

    // Sai địa chỉ
    write(CMD_START, 8'h00, 0, 0, "");
    write(CMD_WRITE, {7'h22, 1'b0}, 0, 1, "bad addr");
    write(CMD_STOP,  8'h00, 0, 0, "");

    // So sánh giá trị ghi và đọc
    check(mem[0], 8'hA5, "mem0");
    check(mem[1], 8'h3C, "mem1");
    check(rd0,    8'hA5, "read0");
    check(rd1,    8'h3C, "read1");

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