// SystemVerilog Assertions & Coverage Practice - SOLUTION

module tb_assertions_coverage_solution;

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
  always_comb begin
    if (valid) begin
      assert(addr != 32'h0) else $error("Invalid Address!");
    end
  end

  // TODO 2: Concurrent Assertion
  property p_handshake;
    @(posedge clk) disable iff(!resetn)
    (valid && !ready) |=> valid;
  endproperty

  assert_handshake: assert property(p_handshake)
    else $error("Handshake violation: Valid dropped before Ready!");

  // ==========================================
  // Part 2: Coverage
  // ==========================================

  // TODO 3: Covergroup
  covergroup cg_axi_addr @(posedge clk);
    cp_addr: coverpoint addr {
      bins low_addr  = {[32'h0:32'h0FFF]};
      bins mid_addr  = {[32'h1000:32'hEFFF]};
      bins high_addr = {[32'hF000:32'hFFFFFFFF]};
    }
  endgroup

  // Instantiate covergroup
  cg_axi_addr cg_inst;

  // TODO 4: Stimulus
  initial begin
    cg_inst = new(); // Construct covergroup

    resetn = 0; valid = 0; ready = 0; addr = 0;
    #20 resetn = 1;

    // Test Assertions & Coverage

    // 1. Valid goes high with valid addr (Low Bin)
    @(posedge clk);
    valid = 1; addr = 32'h0500; ready = 0;

    // 2. Handshake Wait (Mid Bin)
    @(posedge clk);
    valid = 1; addr = 32'h1500; ready = 0; // Assertion passes

    // 3. Handshake Complete (High Bin)
    @(posedge clk);
    valid = 1; addr = 32'hF500; ready = 1;

    // 4. Invalid Address Test (Immediate Assertion Fails)
    @(posedge clk);
    valid = 1; addr = 32'h0; ready = 1;

    // 5. Handshake Violation (Concurrent Assertion Fails)
    @(posedge clk);
    valid = 1; addr = 32'h0500; ready = 0;
    @(posedge clk);
    valid = 0; addr = 32'h0500; ready = 0; // Violation!

    #20 $finish;
  end

endmodule
