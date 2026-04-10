// sv_assertions_coverage_SOLUTIONS.sv
// Solution file for SystemVerilog Assertions & Coverage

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
    if (req) begin
      assert (err == 0) else $error("Error signal raised during request!");
    end
  end

  // TODO 2: Write a property named 'req_ack_prop' that checks that
  // if 'req' is 1, then 'ack' must become 1 within 1 to 3 clock cycles.
  // Then assert the property.
  property req_ack_prop;
    @(posedge clk) req |-> ##[1:3] ack;
  endproperty

  assert property (req_ack_prop)
    else $error("Protocol Violation: ack did not follow req within 1-3 cycles.");


  // ==========================================
  // Coverage
  // ==========================================
  class Instruction;
    rand bit [1:0] opcode;
    rand bit [2:0] reg_addr;

    // TODO 3: Create a covergroup named 'cg' inside the class
    covergroup cg;
      cp_opcode: coverpoint opcode;
      cp_reg_addr: coverpoint reg_addr;

      cross_op_reg: cross cp_opcode, cp_reg_addr;
    endgroup

    function new();
      // TODO 4: Instantiate the covergroup
      cg = new();
    endfunction

    function void sample();
      // TODO 5: Call the sample() method of the covergroup
      cg.sample();
    endfunction
  endclass

endmodule
