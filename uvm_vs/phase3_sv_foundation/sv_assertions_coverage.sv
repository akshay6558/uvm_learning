// sv_assertions_coverage.sv
// Practice file for SystemVerilog Assertions & Coverage

module tb;
  bit clk;
  bit req, ack, err;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ==========================================
  // Assertions
  // ==========================================
  // TODO 1: Write an immediate assertion inside an always_comb block
  // that checks if 'err' is never 1 when 'req' is 1. Print an error if it fails.
  always_comb begin
    // Your code here
  end

  // TODO 2: Write a property named 'req_ack_prop' that checks that
  // if 'req' is 1, then 'ack' must become 1 within 1 to 3 clock cycles.
  // Then assert the property.


  // ==========================================
  // Coverage
  // ==========================================
  class Instruction;
    rand bit [1:0] opcode;
    rand bit [2:0] reg_addr;

    // TODO 3: Create a covergroup named 'cg' inside the class
    // - Add a coverpoint for 'opcode'
    // - Add a coverpoint for 'reg_addr'
    // - Add a cross coverage between 'opcode' and 'reg_addr'


    function new();
      // TODO 4: Instantiate the covergroup

    endfunction

    function void sample();
      // TODO 5: Call the sample() method of the covergroup

    endfunction
  endclass

endmodule
