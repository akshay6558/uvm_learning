// SystemVerilog Assertions & Coverage Practice

module tb_assertions_coverage;

  logic clk = 0;
  logic resetn = 0;

  // AXI-like signals
  logic valid;
  logic ready;
  logic [31:0] addr;

  // Clock generator
  always #5 clk = ~clk;

  // ==========================================
  // Part 1: Assertions
  // ==========================================

  // TODO 1: Immediate Assertion
  // - Write an `always_comb` block that checks: if `valid` is high, `addr` is not 0
  // - If it fails, print "$error: Invalid Address!"

  // TODO 2: Concurrent Assertion
  // - Define a property `p_handshake` checking that:
  //   - If `valid` is high and `ready` is low, `valid` stays high next cycle.
  // - Assert the property on posedge clk, disable if !resetn.

  // ==========================================
  // Part 2: Coverage
  // ==========================================

  // TODO 3: Covergroup
  // - Create a covergroup named `cg_axi_addr` triggered on posedge clk
  // - Add a coverpoint for `addr` with bins:
  //   - `low_addr`: 0 to 0x0FFF
  //   - `mid_addr`: 0x1000 to 0xEFFF
  //   - `high_addr`: 0xF000 to 0xFFFFFFFF

  // TODO 4: Instantiate and sample covergroup
  // - Instantiate `cg_axi_addr`
  // - In an `initial` block, drive stimulus to cover all bins.

endmodule
