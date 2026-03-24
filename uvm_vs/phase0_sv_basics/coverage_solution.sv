// Phase 0: SystemVerilog Functional Coverage Solution

class AXITransaction;
  rand bit [31:0] addr;
  rand bit        we; // Write Enable

  // Simple constraint to guide random values
  constraint c_addr { addr < 32'h0000_1000; }
endclass

class Monitor;
  AXITransaction tr;

  // --- COVERAGE SOLUTION ---
  // Define covergroup (No event specified, explicit sampling)
  covergroup cg_axi;
    cp_addr: coverpoint tr.addr {
      bins low_addr  = {[32'h0000_0000 : 32'h0000_0FFF]};
      bins mid_addr  = {[32'h0000_1000 : 32'h0000_FFFF]};
      // Other values go to auto-generated default bins
    }

    cp_we: coverpoint tr.we; // Auto-generated bins for 0 and 1

    cross_addr_we: cross cp_addr, cp_we;
  endgroup

  function new();
    // Instantiate covergroup
    cg_axi = new();
  endfunction

  // This function acts like a task that receives a completed transaction
  function void sample_transaction(AXITransaction _tr);
    tr = _tr;
    // Explicitly sample the covergroup
    cg_axi.sample();

    $display("Sampled - Addr: %0h, WE: %0b", tr.addr, tr.we);
  endfunction
endclass

module coverage_test;
  initial begin
    Monitor mon = new();
    AXITransaction txn;

    // Generate random transactions
    for (int i=0; i<10; i++) begin
      txn = new();
      if(txn.randomize()) begin
         mon.sample_transaction(txn);
      end
    end

    $display("Coverage Test Completed. Use a simulator tool with coverage enabled to view results.");
  end
endmodule
