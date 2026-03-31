// Phase 0: SystemVerilog Fundamentals
// Topic: Functional Coverage Practice

module sv_coverage_practice;
  logic clk = 0;
  logic [3:0] addr;
  logic enable;

  // Simple clock generator
  always #5 clk = ~clk;

  // TODO 1: Define a covergroup named 'cg_bus_access'
  //         It should trigger at the positive edge of 'clk'

  // Inside the covergroup:
  // TODO 2: Create a coverpoint for 'enable'

  // TODO 3: Create a coverpoint for 'addr' with explicitly defined bins:
  //         - 'low_addr' covering values 0 to 3
  //         - 'mid_addr' covering values 4 to 11
  //         - 'high_addr' covering values 12 to 15

  // TODO 4: Instantiate the covergroup and name it 'cg_inst'

  initial begin
    // TODO 5: Create a loop that executes 50 times.
    //         In each iteration, assign random values to 'addr' and 'enable'.
    //         Wait for a clock cycle before repeating.
    //         After the loop, display the coverage percentage using 'cg_inst.get_coverage()'.
  end
endmodule
