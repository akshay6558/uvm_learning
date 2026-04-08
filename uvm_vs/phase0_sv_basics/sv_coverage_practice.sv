// sv_coverage_practice.sv

module sv_coverage_practice;

  class ALUPacket;
    rand bit [1:0] op_code; // 0=ADD, 1=SUB, 2=MUL, 3=DIV
    rand bit [7:0] operand_a;
    rand bit [7:0] operand_b;

    // ---------------------------------------------------------
    // Covergroup Definition
    // ---------------------------------------------------------
    // TODO 1: Define a covergroup named 'cg_alu'
    // covergroup ...

      // TODO 2: Create a coverpoint for 'op_code' named 'cp_op'
      // Inside, define bins for each operation:
      // bin_add (0), bin_sub (1), bin_mul (2), bin_div (3)


      // TODO 3: Create a coverpoint for 'operand_a' named 'cp_a'
      // Create a bin for small values: 'small' (0 to 15)
      // Create a bin for large values: 'large' (240 to 255)


      // TODO 4: Create a cross coverage between 'cp_op' and 'cp_a' named 'cx_op_a'


    // endgroup

    // ---------------------------------------------------------
    // Class Methods
    // ---------------------------------------------------------
    function new();
      // TODO 5: Instantiate the covergroup
      // cg_alu = new();
    endfunction

    // This function is automatically called by SV after a successful randomize() call
    function void post_randomize();
      // TODO 6: Sample the covergroup
      // cg_alu.sample();
    endfunction

  endclass

  // ---------------------------------------------------------
  // Test Block
  // ---------------------------------------------------------
  initial begin
    ALUPacket pkt = new();

    // Generate 50 random packets
    for(int i=0; i<50; i++) begin
      if(!pkt.randomize()) begin
        $error("Randomization failed!");
      end
    end

    // Note: In a real simulator, you would view the coverage report here.
    $display("Coverage generation complete. Please review the TODOs.");
  end

endmodule
