// Phase 0: SystemVerilog Fundamentals
// Topic: Functional Coverage Solution

module sv_coverage_solution;
  logic clk = 0;
  logic [3:0] addr;
  logic enable;

  // Simple clock generator
  always #5 clk = ~clk;

  // TODO 1: Define a covergroup named 'cg_bus_access'
  //         It should trigger at the positive edge of 'clk'
  covergroup cg_bus_access @(posedge clk);

    // TODO 2: Create a coverpoint for 'enable'
    cp_enable: coverpoint enable;

    // TODO 3: Create a coverpoint for 'addr' with explicitly defined bins:
    //         - 'low_addr' covering values 0 to 3
    //         - 'mid_addr' covering values 4 to 11
    //         - 'high_addr' covering values 12 to 15
    cp_addr: coverpoint addr {
      bins low_addr  = {[0:3]};
      bins mid_addr  = {[4:11]};
      bins high_addr = {[12:15]};
    }
  endgroup

  // TODO 4: Instantiate the covergroup and name it 'cg_inst'
  cg_bus_access cg_inst = new();

  initial begin
    // TODO 5: Create a loop that executes 50 times.
    //         In each iteration, assign random values to 'addr' and 'enable'.
    //         Wait for a clock cycle before repeating.
    //         After the loop, display the coverage percentage using 'cg_inst.get_coverage()'.
    for (int i = 0; i < 50; i++) begin
      addr = $urandom_range(0, 15);
      enable = $random % 2;
      @(posedge clk);
    end

    $display("Coverage: %0.2f%%", cg_inst.get_coverage());
    $finish;
  end
endmodule
