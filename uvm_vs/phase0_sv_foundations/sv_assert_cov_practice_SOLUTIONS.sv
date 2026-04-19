// -------------------------------------------------------------------------
// Phase 0: SystemVerilog Assertions and Coverage Solutions
// -------------------------------------------------------------------------

module sv_assert_cov_practice_SOLUTIONS;

  bit clk;
  bit req;
  bit ack;
  bit [7:0] data;

  always #5 clk = ~clk;

  // -----------------------------------------------------------------------
  // TODO 1: Concurrent Assertion
  // -----------------------------------------------------------------------
  property req_ack_prop;
    @(posedge clk) req |-> ##2 ack;
    // Note: |-> means "same cycle". If we used |=> it means "next cycle",
    // so `req |=> ##1 ack` would also be correct.
  endproperty

  assert_req_ack: assert property(req_ack_prop)
    else $error("Assertion failed: ack did not follow req by 2 cycles!");

  // -----------------------------------------------------------------------
  // TODO 2: Covergroup
  // -----------------------------------------------------------------------
  covergroup cg_bus @(posedge clk);
    cp_req: coverpoint req; // Automatically creates bins for 0 and 1

    cp_data: coverpoint data {
      bins low  = {[0:85]};
      bins mid  = {[86:170]};
      bins high = {[171:255]};
    }
  endgroup

  // Instantiate the covergroup
  cg_bus cg_inst = new();

  initial begin
    clk = 0; req = 0; ack = 0; data = 0;

    // Cycle 1: clk posedge at time 5
    #10 req = 1; data = 50;  // req=1 at time 10. Eval at posedge time 15.

    // Cycle 2: clk posedge at time 15
    #10 req = 0;             // req=0 at time 20. Eval at posedge time 25.

    // Cycle 3: clk posedge at time 25 (This is 2 cycles after req=1 eval!)
    #10 ack = 1; data = 150; // ack=1 at time 30. Eval at posedge time 35.
                             // Assertion checks 'ack' at time 35.
                             // Wait, ##2 from eval at 15 is eval at 35. The assertion passes!

    #10 ack = 0; data = 200;
    #20 $finish;
  end

endmodule
