// sv_assertions_cov_solution.sv

module sv_assertions_cov_solution;

  bit clk;
  bit req;
  bit ack;

  // Clock generator
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ==========================================
  // TODO 1: Concurrent Assertions
  // - Define a property 'prop_req_ack'
  // - The property should state: On the posedge of 'clk', if 'req' rises ($rose(req)),
  //   then 'ack' MUST rise 1 to 3 clock cycles later (##[1:3]).
  // - Write an assert property statement using 'prop_req_ack'.
  // ==========================================

  property prop_req_ack;
    @(posedge clk)
    $rose(req) |-> ##[1:3] $rose(ack);
  endproperty

  assert property(prop_req_ack)
    else $error("Assertion prop_req_ack Failed!");

  // ==========================================
  // TODO 2: Functional Coverage
  // - Define a covergroup named 'cg_transactions'
  // - Trigger it explicitly (no clock edge defined in the declaration)
  // - Create a coverpoint for 'cmd' (assume a 2-bit variable)
  // - Define bins:
  //   - bin 'read' for value 1
  //   - bin 'write' for value 2
  //   - illegal_bin 'nop' for value 0
  // ==========================================

  bit [1:0] cmd;

  covergroup cg_transactions;
    option.per_instance = 1; // Good practice to collect per instance

    cp_cmd: coverpoint cmd {
      bins read  = {1};
      bins write = {2};
      illegal_bins nop = {0};
    }
  endgroup

  cg_transactions cg = new(); // Instantiate covergroup

  initial begin
    // Stimulus for Assertions
    #10 req = 1; #10 req = 0;  // req pulse at time 10
    #10 ack = 1; #10 ack = 0;  // ack pulse at time 30 (2 cycles later, passes)

    #30 req = 1; #10 req = 0;  // req pulse at time 70
    #50 ack = 1; #10 ack = 0;  // ack pulse at time 130 (5 cycles later, fails at time 100)

    // Stimulus for Coverage
    // TODO 3: Generate random values for 'cmd' and sample the covergroup
    // - Use a repeat(10) loop
    // - Inside the loop, randomize 'cmd' between 1 and 2
    // - Call 'cg.sample()' to explicitly collect coverage data

    repeat(10) begin
      // Simple randomization (since standard std::randomize isn't always available in all basic simulators without classes)
      // We will just cycle through values 1 and 2 for simplicity in this example
      cmd = $urandom_range(1, 2);

      cg.sample(); // Explicitly trigger coverage collection
    end

    $display("Coverage: %0f%%", cg.get_coverage());
    $finish;
  end

endmodule