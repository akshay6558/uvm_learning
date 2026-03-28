// sv_assertions_cov.sv

module sv_assertions_cov;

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

  // property prop_req_ack;
  //   // your code here
  // endproperty

  // assert property(prop_req_ack)
  //   else $error("Assertion prop_req_ack Failed!");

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

  // covergroup cg_transactions;
  //   // your code here
  // endgroup

  // cg_transactions cg = new(); // Instantiate covergroup

  initial begin
    // Stimulus for Assertions
    #10 req = 1; #10 req = 0;  // req pulse
    #10 ack = 1; #10 ack = 0;  // ack pulse (2 cycles later, should pass)

    #30 req = 1; #10 req = 0;  // req pulse
    #50 ack = 1; #10 ack = 0;  // ack pulse (5 cycles later, should fail)

    // Stimulus for Coverage
    // TODO 3: Generate random values for 'cmd' and sample the covergroup
    // - Use a repeat(10) loop
    // - Inside the loop, randomize 'cmd' between 1 and 2
    // - Call 'cg.sample()' to explicitly collect coverage data

    // your code here

    // $display("Coverage: %0f%%", cg.get_coverage());
    $finish;
  end

endmodule
