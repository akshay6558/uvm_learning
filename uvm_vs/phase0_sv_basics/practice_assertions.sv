// Phase 0: Assertions and Coverage Practice

interface simple_bus_if(input logic clk);
  logic req;
  logic gnt;
  logic [31:0] addr;
  logic rst_n;

  // ==========================================
  // Exercise 1: Assertions
  // ==========================================

  // TODO 1: Write a concurrent property ensuring that if 'req' goes high,
  // 'gnt' must go high on the NEXT clock cycle.


  // TODO 2: Write an assertion directive to check the above property.
  // Include an error message if it fails.


  // TODO 3: Write an immediate assertion inside an always_comb block
  // ensuring 'req' and 'gnt' are never high at the exact same time.


endinterface

// ==========================================
// Exercise 2: Functional Coverage
// ==========================================

class transaction_cov;
  logic [31:0] addr;
  logic rw; // 1=write, 0=read

  // TODO 4: Create a covergroup named 'cg_bus_traffic' triggered by a custom sample event.
  // - Add a coverpoint for 'addr' with 3 bins: low (0-100), mid (101-200), high (201-300).
  // - Add a coverpoint for 'rw'.
  // - Add a cross coverage between 'addr' and 'rw'.



  function new();
    // TODO 5: Instantiate the covergroup.

  endfunction

  function void sample_data(logic [31:0] a, logic r);
    addr = a;
    rw = r;
    // TODO 6: Sample the covergroup.

  endfunction

endclass
