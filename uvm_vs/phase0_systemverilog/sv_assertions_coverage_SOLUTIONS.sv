// SystemVerilog Assertions and Coverage Solutions

module sv_assertions_coverage_solutions(
    input logic clk,
    input logic rst_n,
    input logic req,
    input logic ack,
    input logic [31:0] addr
);

  // ==========================================
  // PART 1: ASSERTIONS
  // ==========================================

  // TODO 1: Immediate Assertion
  always_comb begin
    a_req_ack_mutex: assert (!(req && ack))
      else $error("Protocol Error: req and ack cannot be high simultaneously!");
  end

  // TODO 2: Define a property
  property p_ack_follows_req;
    @(posedge clk) disable iff (!rst_n)
    req |=> ##1 ack; // 'req' high implies ('|=>' = next cycle), wait 1 more cycle ('##1'), then 'ack'
                     // Equivalent to req |-> ##2 ack
  endproperty

  // TODO 3: Concurrent assertion instance
  a_req_ack_timing: assert property(p_ack_follows_req)
    else $error("Timing Error: Ack did not follow req by exactly 2 cycles.");

  // ==========================================
  // PART 2: COVERAGE
  // ==========================================

  class memory_coverage;
    logic [31:0] sample_addr;

    // TODO 4: Define a covergroup
    covergroup cg_mem_map;
      cp_addr: coverpoint sample_addr {
        bins rom        = {[32'h0000 : 32'h0FFF]};
        bins ram        = {[32'h1000 : 32'h3FFF]};
        bins peripheral = {[32'h4000 : 32'hFFFF]};
      }
    endgroup

    function new();
      // TODO 5: Instantiate the covergroup.
      cg_mem_map = new();
    endfunction

    function void sample(logic [31:0] addr);
      this.sample_addr = addr;
      // TODO 6: Call the covergroup's sample() method.
      cg_mem_map.sample();
    endfunction
  endclass

  // Simulation block for testing coverage
  initial begin
    memory_coverage cov = new();
    cov.sample(32'h0100); // Should hit rom bin
    cov.sample(32'h2000); // Should hit ram bin
  end

endmodule
