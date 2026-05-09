// Practice: Functional Coverage

class Transaction;
  rand bit [7:0] addr;
  rand bit [1:0] op; // 0=READ, 1=WRITE, 2=IDLE, 3=RESET
endclass

module tb;
  bit clk;
  Transaction tr;

  // Clock generation
  always #5 clk = ~clk;

  // TODO: Define a covergroup named `cg_trans` triggered on `posedge clk`
  // TODO: Inside, create a coverpoint for `tr.addr` with two bins:
  //       - `low_addr` for values 0 to 127
  //       - `high_addr` for values 128 to 255
  // TODO: Create a coverpoint for `tr.op`
  // TODO: Create a cross coverage between the `addr` and `op` coverpoints

  initial begin
    tr = new();
    // TODO: Instantiate the covergroup

    repeat(10) begin
      @(posedge clk);
      assert(tr.randomize());
      // The covergroup automatically samples here due to @(posedge clk)
    end
    $finish;
  end
endmodule
