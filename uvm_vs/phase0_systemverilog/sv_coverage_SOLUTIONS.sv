// ============================================================================
// SystemVerilog Coverage Solutions
// ============================================================================

module sv_coverage_solutions;

  bit clk;
  bit [3:0] address;
  bit write_en;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // --------------------------------------------------------------------------
  // Coverage Definition
  // --------------------------------------------------------------------------
  // SOLUTION 1
  covergroup cg_bus @(posedge clk);

    // SOLUTION 2 & 3
    cp_addr: coverpoint address {
      bins low = {[0:5]};
      bins high = {[10:15]};
      // Implicitly covers other values, but specifies buckets for low and high
    }

    // SOLUTION 4
    cp_we: coverpoint write_en;

  endgroup

  // --------------------------------------------------------------------------
  // Instantiation & Sampling
  // --------------------------------------------------------------------------
  // SOLUTION 5
  cg_bus cg_inst;

  // Test stimulus
  initial begin
    // SOLUTION 6
    cg_inst = new();

    // Generate some random stimulus
    repeat(20) begin
      @(posedge clk);
      address = $urandom_range(0, 15);
      write_en = $urandom_range(0, 1);
    end

    // Print coverage
    $display("Total Coverage: %0f%%", cg_inst.get_coverage());

    $finish;
  end

endmodule
