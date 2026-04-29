// SystemVerilog Coverage Solutions

module test_coverage;

  logic [3:0] addr;
  logic       wr_en;

  // SOLUTION 1: Define covergroup
  covergroup cg_bus;
    cp_addr: coverpoint addr {
      bins low = {[0:7]};
      bins high = {[8:15]};
    }
    cp_we: coverpoint wr_en;

    cr_addr_we: cross cp_addr, cp_we;
  endgroup

  // SOLUTION 2: Instance
  cg_bus cg_inst;

  initial begin
    // Create the covergroup instance
    cg_inst = new();

    // Simulate some stimulus
    repeat(20) begin
      addr = $urandom_range(0, 15);
      wr_en = $urandom_range(0, 1);

      // SOLUTION 3: Sample
      cg_inst.sample();

      #10;
    end

    // SOLUTION 4: Display coverage
    $display("Overall Coverage: %0f%%", cg_inst.get_coverage());
  end
endmodule
