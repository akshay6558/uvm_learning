module sv_coverage_solution;
  logic clk;
  logic [3:0] addr;
  logic [7:0] data;

  // 1. Covergroups
  covergroup cg_basic @(posedge clk);
    coverpoint addr;
    coverpoint data;
  endgroup

  // 2. Coverpoints with Bins
  covergroup cg_detailed; // Manual sampling
    cp_addr: coverpoint addr {
      bins low = {[0:7]};
      bins high = {[8:15]};
    }
    cp_data: coverpoint data {
      bins zero = {0};
      bins max = {255};
      ignore_bins exclude = {128};
      bins others = default;
    }
  endgroup

  // 3. Cross Coverage
  covergroup cg_cross @(posedge clk);
    cp_a: coverpoint addr;
    cp_d: coverpoint data;
    cross cp_a, cp_d;
  endgroup

  initial begin
    // 4. Instantiation
    cg_basic cb;
    cg_detailed cd;
    cg_cross cx;

    cb = new();
    cd = new();
    cx = new();

    // Triggering manual sampling (for cg_detailed)
    addr = 4'hA;
    data = 8'hFF;
    cd.sample();
  end

endmodule