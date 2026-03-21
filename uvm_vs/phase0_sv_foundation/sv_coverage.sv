// -------------------------------------------------------------------------
// Phase 0 Practice: SystemVerilog Functional Coverage
// Topic: Covergroups, Coverpoints, Bins, Cross Coverage
// -------------------------------------------------------------------------

class transaction;
  rand bit [31:0] addr;
  rand bit [3:0]  burst_len;
  rand bit        is_write;

  // ---------------------------------------------------------
  // 1. Defining the Covergroup
  // ---------------------------------------------------------

  // TODO 1: Define a covergroup named 'cg_trans'
  // covergroup cg_trans;
  //   ...
  // endgroup

  // Inside the covergroup, define the following:

  // TODO 2: Coverpoint for 'is_write'
  // Let SystemVerilog automatically create the bins (it will make 2 bins for 0 and 1)
  // cp_is_write: coverpoint is_write;

  // TODO 3: Coverpoint for 'burst_len'
  // Create 3 specific bins:
  // - 'short_burst' for lengths 1 to 3
  // - 'med_burst' for lengths 4 to 7
  // - 'long_burst' for lengths 8 to 15
  // Note: burst_len is 4 bits, so max is 15.
  // cp_burst_len: coverpoint burst_len {
  //   ...
  // }

  // TODO 4: Coverpoint for 'addr'
  // Create bins for:
  // - 'low_mem'   : 32'h0000_0000 to 32'h0FFF_FFFF
  // - 'high_mem'  : 32'hF000_0000 to 32'hFFFF_FFFF
  // - 'other_mem' : default bin for everything else
  // cp_addr: coverpoint addr {
  //   ...
  // }

  // TODO 5: Define a cross coverage between 'is_write' and 'burst_len'
  // cross cp_is_write, cp_burst_len;

  // ---------------------------------------------------------
  // 2. Instantiating the Covergroup
  // ---------------------------------------------------------
  function new();
    // TODO 6: Instantiate the covergroup using new()
    // cg_trans = new();
  endfunction

  // ---------------------------------------------------------
  // 3. Sampling Coverage
  // ---------------------------------------------------------
  function void sample_coverage();
    // TODO 7: Call the sample() method on the covergroup instance
    // cg_trans.sample();
  endfunction

endclass

// ---------------------------------------------------------
// Testbench execution
// ---------------------------------------------------------
module sv_coverage_practice;
  initial begin
    transaction tr;
    tr = new();

    $display("--- Starting Coverage Practice ---");

    // Generate 100 random transactions and sample coverage
    repeat (100) begin
      if (tr.randomize()) begin
        // TODO 8: Call the sample_coverage() method on the transaction object
        // ...
      end
    end

    // Print the overall coverage percentage
    // $display("Overall Coverage: %0.2f %%", tr.cg_trans.get_coverage());
    $display("Test complete. Check your covergroup logic against the solution.");
  end
endmodule
