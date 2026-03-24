// Phase 0: SystemVerilog Functional Coverage Practice

class AXITransaction;
  rand bit [31:0] addr;
  rand bit        we; // Write Enable

  // Simple constraint to guide random values
  constraint c_addr { addr < 32'h0000_1000; }
endclass

class Monitor;
  AXITransaction tr;

  // --- COVERAGE PRACTICE ---
  // TODO 1: Define a covergroup named `cg_axi`
  // - Define a coverpoint `cp_addr` for `tr.addr` with manually defined bins for:
  //   - low_addr: [0:0x0FFF]
  //   - mid_addr: [0x1000:0xFFFF]
  // - Define a coverpoint `cp_we` for `tr.we` (auto-bins are fine).
  // - Define a cross-coverage between `cp_addr` and `cp_we`.


  function new();
    // TODO 2: Instantiate the covergroup

  endfunction

  // This function acts like a task that receives a completed transaction
  function void sample_transaction(AXITransaction _tr);
    tr = _tr;
    // TODO 3: Explicitly sample the covergroup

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
