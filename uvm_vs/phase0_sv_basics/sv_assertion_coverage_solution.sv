// Phase 0 Practice SOLUTION: SystemVerilog Assertions & Coverage

module sv_assertion_coverage_solution;

  // Clock and Reset
  logic clk = 0;
  logic rst_n;
  always #5 clk = ~clk;

  // Signals
  logic req;
  logic ack;
  logic [7:0] data_in;
  logic [1:0] op_code; // 0: NOP, 1: READ, 2: WRITE, 3: ERROR

  // ------------------------------------------------------------------------
  // PART 1: SystemVerilog Assertions (SVA)
  // ------------------------------------------------------------------------

  // TODO 1: Write an IMMEDIATE assertion to check that 'req' and 'ack'
  // are never high at the exact same time when 'rst_n' is high.
  // Place this inside an always_comb block.
  always_comb begin
    if (rst_n) begin
      assert(!(req && ack)) else $error("Immediate Assertion Failed: 'req' and 'ack' are high simultaneously!");
    end
  end

  // TODO 2: Write a CONCURRENT assertion property named 'p_req_ack_delay'
  // Rule: If 'req' goes high, 'ack' must go high exactly 2 clock cycles later.
  property p_req_ack_delay;
    @(posedge clk) disable iff (!rst_n)
      $rose(req) |-> ##2 $rose(ack);
  endproperty

  // TODO 3: Assert the property 'p_req_ack_delay'
  a_req_ack_delay: assert property (p_req_ack_delay)
    else $error("Concurrent Assertion Failed: 'ack' did not go high 2 cycles after 'req'!");


  // ------------------------------------------------------------------------
  // PART 2: Functional Coverage
  // ------------------------------------------------------------------------

  class ProtocolCoverage;
    logic [1:0] sample_op;
    logic [7:0] sample_data;

    // TODO 4: Define a covergroup named 'cg_protocol' sensitive to the positive edge of 'clk'
    covergroup cg_protocol @(posedge clk);

      // TODO 5: Add a coverpoint for 'sample_op'
      // - Create a bin named 'read_op' for value 1
      // - Create a bin named 'write_op' for value 2
      // - Create an illegal bin named 'error_op' for value 3
      cp_op: coverpoint sample_op {
        bins read_op = {1};
        bins write_op = {2};
        illegal_bins error_op = {3};
      }

      // TODO 6: Add a coverpoint for 'sample_data'
      // - Create 4 automatic bins
      cp_data: coverpoint sample_data {
        option.auto_bin_max = 4;
      }

      // TODO 7: Create a cross coverage between 'sample_op' and 'sample_data'
      cross_op_data: cross cp_op, cp_data;
    endgroup

    function new();
      cg_protocol = new();
    endfunction

    // Function to sample data from the monitor/interface
    function void sample(logic [1:0] op, logic [7:0] d);
      sample_op = op;
      sample_data = d;
      cg_protocol.sample();
    endfunction
  endclass


  // ------------------------------------------------------------------------
  // TEST BLOCK (Simulates some traffic)
  // ------------------------------------------------------------------------
  ProtocolCoverage cov;

  initial begin
    cov = new();

    // Initialize
    req = 0; ack = 0; op_code = 0; data_in = 0;
    rst_n = 0;
    #15 rst_n = 1;

    // Simulate traffic
    @(posedge clk);
    req = 1; op_code = 1; data_in = 8'hAA; cov.sample(op_code, data_in);

    @(posedge clk);
    req = 0;

    @(posedge clk);
    ack = 1; // Ack arrives exactly 2 cycles after req (Assertion should pass)

    @(posedge clk);
    ack = 0;

    @(posedge clk);
    req = 1; op_code = 2; data_in = 8'h55; cov.sample(op_code, data_in);

    @(posedge clk);
    req = 0;

    @(posedge clk);
    // Missing ack! (Assertion should fail)

    #20;
    $display("Simulation complete. Check assertion errors above.");
    $finish;
  end

endmodule
