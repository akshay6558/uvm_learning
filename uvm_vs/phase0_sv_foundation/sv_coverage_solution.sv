// -------------------------------------------------------------------------
// Phase 0 Solution: SystemVerilog Functional Coverage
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
  covergroup cg_trans;

  // Inside the covergroup, define the following:

  // TODO 2: Coverpoint for 'is_write'
  // Let SystemVerilog automatically create the bins (it will make 2 bins for 0 and 1)
  cp_is_write: coverpoint is_write;

  // TODO 3: Coverpoint for 'burst_len'
  // Create 3 specific bins:
  // - 'short_burst' for lengths 1 to 3
  // - 'med_burst' for lengths 4 to 7
  // - 'long_burst' for lengths 8 to 15
  // Note: burst_len is 4 bits, so max is 15.
  cp_burst_len: coverpoint burst_len {
    bins short_burst = {[1:3]};
    bins med_burst   = {[4:7]};
    bins long_burst  = {[8:15]};
    // Let 0 go to a default/ignored bin if not handled
  }

  // TODO 4: Coverpoint for 'addr'
  // Create bins for:
  // - 'low_mem'   : 32'h0000_0000 to 32'h0FFF_FFFF
  // - 'high_mem'  : 32'hF000_0000 to 32'hFFFF_FFFF
  // - 'other_mem' : default bin for everything else
  cp_addr: coverpoint addr {
    bins low_mem   = {[32'h0000_0000:32'h0FFF_FFFF]};
    bins high_mem  = {[32'hF000_0000:32'hFFFF_FFFF]};
    bins other_mem = default;
  }

  // TODO 5: Define a cross coverage between 'is_write' and 'burst_len'
  cross cp_is_write, cp_burst_len;

  endgroup

  // ---------------------------------------------------------
  // 2. Instantiating the Covergroup
  // ---------------------------------------------------------
  function new();
    // TODO 6: Instantiate the covergroup using new()
    cg_trans = new();
  endfunction

  // ---------------------------------------------------------
  // 3. Sampling Coverage
  // ---------------------------------------------------------
  function void sample_coverage();
    // TODO 7: Call the sample() method on the covergroup instance
    cg_trans.sample();
  endfunction

endclass

// ---------------------------------------------------------
// Testbench execution
// ---------------------------------------------------------
module sv_coverage_solution;
  initial begin
    transaction tr;
    tr = new();

    $display("--- Starting Coverage Solution ---");

    // Generate 100 random transactions and sample coverage
    repeat (100) begin
      if (tr.randomize()) begin
        // TODO 8: Call the sample_coverage() method on the transaction object
        tr.sample_coverage();
      end
    end

    // Print the overall coverage percentage
    // (Note: To see this actual percentage, a real SV simulator with coverage enabled must be used)
    $display("Overall Coverage estimated... (Run in real simulator for exact percentage)");
    $display("Test complete. Check your covergroup logic against the solution.");
  end
endmodule
