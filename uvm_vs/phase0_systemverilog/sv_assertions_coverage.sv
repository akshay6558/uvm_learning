// SystemVerilog Assertions and Coverage Practice

module sv_assertions_coverage_practice(
    input logic clk,
    input logic rst_n,
    input logic req,
    input logic ack,
    input logic [31:0] addr
);

  // ==========================================
  // PART 1: ASSERTIONS
  // ==========================================

  // TODO 1: Write an immediate assertion inside an always_comb block.
  // It should check that 'req' and 'ack' are never high at the same time.
  // Use $error to print a message if the assertion fails.


  // TODO 2: Define a property named 'p_ack_follows_req'.
  // The property should state that if 'req' is high, 'ack' must go high
  // exactly 2 clock cycles later.


  // TODO 3: Instantiate a concurrent assertion named 'a_req_ack_timing'
  // using the property defined in TODO 2. Add an else block with an error message.


  // ==========================================
  // PART 2: COVERAGE
  // ==========================================

  class memory_coverage;
    logic [31:0] sample_addr;

    // TODO 4: Define a covergroup named 'cg_mem_map'.
    // Create a coverpoint for 'sample_addr' with the following bins:
    // - bin 'rom' for addresses 0 to 32'h0FFF
    // - bin 'ram' for addresses 32'h1000 to 32'h3FFF
    // - bin 'peripheral' for addresses 32'h4000 to 32'hFFFF


    function new();
      // TODO 5: Instantiate the covergroup.

    endfunction

    function void sample(logic [31:0] addr);
      this.sample_addr = addr;
      // TODO 6: Call the covergroup's sample() method.

    endfunction
  endclass

  // Simulation block for testing coverage
  initial begin
    memory_coverage cov = new();
    cov.sample(32'h0100); // Should hit rom bin
    cov.sample(32'h2000); // Should hit ram bin
    // Peripheral bin is NOT hit, coverage will not be 100%
  end

endmodule
