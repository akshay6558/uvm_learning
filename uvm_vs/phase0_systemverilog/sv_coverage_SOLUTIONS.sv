// SOLUTIONS: Functional Coverage

class Transaction;
  rand bit [7:0] addr;
  rand bit [1:0] op; // 0=READ, 1=WRITE, 2=IDLE, 3=RESET
endclass

module tb;
  bit clk;
  Transaction tr;

  // Clock generation
  always #5 clk = ~clk;

  covergroup cg_trans @(posedge clk);
    cp_addr: coverpoint tr.addr {
      bins low_addr  = {[0:127]};
      bins high_addr = {[128:255]};
    }
    cp_op: coverpoint tr.op;

    cross_addr_op: cross cp_addr, cp_op;
  endgroup

  initial begin
    cg_trans cg;
    tr = new();
    cg = new();

    repeat(10) begin
      @(posedge clk);
      assert(tr.randomize());
    end
    $finish;
  end
endmodule
