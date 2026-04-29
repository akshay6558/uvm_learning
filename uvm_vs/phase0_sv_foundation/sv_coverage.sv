// SystemVerilog Coverage Practice

module test_coverage;

  logic [3:0] addr;
  logic       wr_en;

  // TODO 1: Define a covergroup named 'cg_bus'
  // - Trigger the covergroup on an explicit sampling event (don't use an @ block in the definition)
  // - Add a coverpoint for 'addr'
  // - Add a coverpoint for 'wr_en'
  // - Add a cross coverage between 'addr' and 'wr_en'



  initial begin
    // TODO 2: Instantiate and create the covergroup


    // Simulate some stimulus
    repeat(20) begin
      addr = $urandom_range(0, 15);
      wr_en = $urandom_range(0, 1);

      // TODO 3: Sample the covergroup here

      #10;
    end

    // TODO 4: Display the overall coverage of the covergroup

  end
endmodule
