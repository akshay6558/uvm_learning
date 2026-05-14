// Phase 0: Assertions and Coverage Practice SOLUTIONS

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
  property p_req_gnt;
    @(posedge clk) disable iff (!rst_n)
      req |=> gnt;
  endproperty

  // TODO 2: Write an assertion directive to check the above property.
  // Include an error message if it fails.
  assert property (p_req_gnt)
    else $error("Protocol Violation: req was not followed by gnt");

  // TODO 3: Write an immediate assertion inside an always_comb block
  // ensuring 'req' and 'gnt' are never high at the exact same time.
  always_comb begin
    if (rst_n) begin
      assert (!(req && gnt))
        else $error("Protocol Violation: req and gnt asserted simultaneously");
    end
  end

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
  covergroup cg_bus_traffic;
    cp_addr: coverpoint addr {
      bins low = {[0:100]};
      bins mid = {[101:200]};
      bins high = {[201:300]};
    }
    cp_rw: coverpoint rw;

    cr_addr_rw: cross cp_addr, cp_rw;
  endgroup

  function new();
    // TODO 5: Instantiate the covergroup.
    cg_bus_traffic = new();
  endfunction

  function void sample_data(logic [31:0] a, logic r);
    addr = a;
    rw = r;
    // TODO 6: Sample the covergroup.
    cg_bus_traffic.sample();
  endfunction

endclass
