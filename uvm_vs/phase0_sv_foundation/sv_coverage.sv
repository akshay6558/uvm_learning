// SystemVerilog Coverage Practice File
// Complete the TODOs to practice covergroups and coverpoints.

class transaction;
  rand bit [3:0] addr;
  rand bit [7:0] data;
  rand bit write_en;
endclass

module sv_coverage;

  transaction tr;

  // ---------------------------------------------------------
  // Covergroup Definition
  // ---------------------------------------------------------
  // TODO 1: Define a covergroup named 'cg_trans' triggered by an event or function call (e.g., sample()).
  // covergroup cg_trans;

    // TODO 2: Create a coverpoint for 'write_en'. (Since it's 1-bit, auto-bins are fine).

    // TODO 3: Create a coverpoint for 'addr' with explicitly defined bins:
    // - bin 'low_addr' for 0 to 3
    // - bin 'mid_addr' for 4 to 11
    // - bin 'high_addr' for 12 to 15

    // TODO 4: Create a cross coverage between 'write_en' and 'addr'.

  // endgroup

  initial begin
    tr = new();

    // TODO 5: Instantiate the covergroup

    // Generate 50 random transactions and sample coverage
    repeat(50) begin
      if (!tr.randomize()) $error("Randomization failed");

      // TODO 6: Call the sample() method on the covergroup

    end

    // TODO 7: Display the overall coverage percentage
    // $display("Overall Coverage: %0f%%", cg_trans_inst.get_coverage());
  end

endmodule
