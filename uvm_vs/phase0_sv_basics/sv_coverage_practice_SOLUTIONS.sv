// sv_coverage_practice_SOLUTIONS.sv

module sv_coverage_practice;

  class ALUPacket;
    rand bit [1:0] op_code; // 0=ADD, 1=SUB, 2=MUL, 3=DIV
    rand bit [7:0] operand_a;
    rand bit [7:0] operand_b;

    // ---------------------------------------------------------
    // Covergroup Definition
    // ---------------------------------------------------------
    // TODO 1: Define a covergroup named 'cg_alu'
    covergroup cg_alu;

      // TODO 2: Create a coverpoint for 'op_code' named 'cp_op'
      cp_op: coverpoint op_code {
        bins bin_add = {0};
        bins bin_sub = {1};
        bins bin_mul = {2};
        bins bin_div = {3};
      }

      // TODO 3: Create a coverpoint for 'operand_a' named 'cp_a'
      cp_a: coverpoint operand_a {
        bins small = {[0:15]};
        bins large = {[240:255]};
      }

      // TODO 4: Create a cross coverage between 'cp_op' and 'cp_a' named 'cx_op_a'
      cx_op_a: cross cp_op, cp_a;

    endgroup

    // ---------------------------------------------------------
    // Class Methods
    // ---------------------------------------------------------
    function new();
      // TODO 5: Instantiate the covergroup
      cg_alu = new();
    endfunction

    // This function is automatically called by SV after a successful randomize() call
    function void post_randomize();
      // TODO 6: Sample the covergroup
      cg_alu.sample();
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
    $display("Coverage generation complete.");
  end

endmodule
