// ============================================================================
// SystemVerilog Coverage Practice
// ============================================================================
// Objective: Define covergroups, coverpoints, and bins.
// ============================================================================

module sv_coverage_practice;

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
  // TODO 1: Declare a covergroup named 'cg_bus' triggered on the posedge of 'clk'.

    // TODO 2: Add a coverpoint for 'address' named 'cp_addr'.

      // TODO 3: Define bins for 'cp_addr':
      // 'low' for addresses 0 to 5
      // 'high' for addresses 10 to 15


    // TODO 4: Add a coverpoint for 'write_en' named 'cp_we'.

  // endgroup (Uncomment when implementing)

  // --------------------------------------------------------------------------
  // Instantiation & Sampling
  // --------------------------------------------------------------------------
  // TODO 5: Instantiate the covergroup 'cg_bus' as 'cg_inst'.


  // Test stimulus
  initial begin
    // TODO 6: Create the covergroup instance using 'new()'.


    // Generate some random stimulus
    repeat(20) begin
      @(posedge clk);
      address = $urandom_range(0, 15);
      write_en = $urandom_range(0, 1);
    end

    // Print coverage
    // Uncomment the line below after instantiation
    // $display("Total Coverage: %0f%%", cg_inst.get_coverage());

    $finish;
  end

endmodule
