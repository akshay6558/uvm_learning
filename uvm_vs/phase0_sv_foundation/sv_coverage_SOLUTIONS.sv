// SystemVerilog Coverage Practice File - SOLUTIONS

class transaction;
  rand bit [3:0] addr;
  rand bit [7:0] data;
  rand bit write_en;
endclass

module sv_coverage_SOLUTIONS;

  transaction tr;

  // ---------------------------------------------------------
  // Covergroup Definition
  // ---------------------------------------------------------
  // TODO 1: Define a covergroup named 'cg_trans' triggered by an event or function call (e.g., sample()).
  covergroup cg_trans;

    // TODO 2: Create a coverpoint for 'write_en'.
    cp_we: coverpoint tr.write_en;

    // TODO 3: Create a coverpoint for 'addr' with explicitly defined bins:
    cp_addr: coverpoint tr.addr {
      bins low_addr = {[0:3]};
      bins mid_addr = {[4:11]};
      bins high_addr = {[12:15]};
    }

    // TODO 4: Create a cross coverage between 'write_en' and 'addr'.
    cross_we_addr: cross cp_we, cp_addr;

  endgroup

  // Handle for covergroup
  cg_trans cg_inst;

  initial begin
    tr = new();

    // TODO 5: Instantiate the covergroup
    cg_inst = new();

    // Generate 50 random transactions and sample coverage
    repeat(50) begin
      if (!tr.randomize()) $error("Randomization failed");

      // TODO 6: Call the sample() method on the covergroup
      cg_inst.sample();

    end

    // TODO 7: Display the overall coverage percentage
    $display("Overall Coverage: %0f%%", cg_inst.get_coverage());
  end

endmodule
